//
//  PlayerViewModel.swift
//  Sonora
//

import Foundation
import Combine

/// Lo que está sonando: plantilla activa, canción actual, mezcla y temporizador.
/// Es uno solo para toda la app (@EnvironmentObject): Inicio y Mis plantillas lo
/// ponen a sonar y el Reproductor lo muestra.
@MainActor
final class PlayerViewModel: ObservableObject {
    static let timerOptions = [15, 30, 45, 60]   // minutos

    @Published var template: Template? {
        didSet { applyMix() }                    // cada cambio de volumen llega al audio
    }
    @Published private(set) var currentIndex = 0
    @Published private(set) var isPlaying = false        // la sesión está en marcha
    /// La música se oye ahora. En el descanso es false aunque la sesión siga (botón de play).
    @Published private(set) var isMusicPlaying = false
    @Published var elapsed = 0.0                 // segundos de la canción actual
    @Published var isSeeking = false             // el usuario arrastra la barra de progreso
    @Published private(set) var timerElapsed = 0 // segundos de la sesión
    @Published private(set) var sessionFinished = false
    /// Aviso amable: archivo faltante, error de streaming, etc.
    @Published var notice: String?

    var masterVolume = 0.76 {
        didSet { applyMix() }
    }

    private let audio = AudioService()
    private var loadedTrackID: String?
    private var ticker: Timer?
    private var wasResting = false
    private var lastMissing: [String] = []

    init() {
        audio.onProgress = { [weak self] seconds in
            guard let self, !self.isSeeking else { return }
            self.elapsed = seconds
        }
        audio.onTrackEnd = { [weak self] in self?.trackEnded() }
        audio.onMusicError = { [weak self] in
            self?.notice = "No pudimos reproducir “\(self?.currentTrack?.title ?? "la canción")”. Revisa tu conexión. Los sonidos del ambiente siguen sonando."
        }
    }

    // MARK: - Datos para la vista

    var currentTrack: Track? {
        guard let playlist = template?.playlist, playlist.indices.contains(currentIndex) else { return nil }
        return playlist[currentIndex]
    }

    var hasPrevious: Bool { currentIndex > 0 }
    var hasNext: Bool { currentIndex + 1 < (template?.playlist.count ?? 0) }
    var activeSoundCount: Int { template?.activeSoundCount ?? 0 }

    private var musicVolume: Double { masterVolume * (currentTrack?.volume ?? 1) }

    /// true si esa plantilla es la que está sonando ahora (para mostrar pausa en vez de play).
    func isPlayingTemplate(_ other: Template) -> Bool {
        isPlaying && template?.id == other.id
    }

    /// Play/pausa de una tarjeta (Inicio y Mis plantillas): si suena, pausa; si no, la pone a sonar.
    func togglePlayback(of other: Template) {
        if isPlayingTemplate(other) {
            pause()
        } else {
            start(other, restart: false)
        }
    }

    /// Texto de la tarjeta del temporizador: "Quedan 24:13 · Enfoque 9:02", "¡Sesión completada!"…
    var timerStatus: String {
        if sessionFinished { return "¡Sesión completada! Pulsa play para otra." }
        var phaseText: String?
        if let phase {
            phaseText = "\(phase.isRest ? "Descanso" : "Enfoque") \(phase.secondsLeft.minutesAndSeconds)"
        }
        guard let remaining = timerRemaining else {
            return phaseText ?? "Sin límite de tiempo"
        }
        let text = "Quedan \(remaining.minutesAndSeconds)"
        return phaseText.map { "\(text) · \($0)" } ?? text
    }

    // MARK: - Mezcla en el Reproductor

    /// En el Reproductor cada slider muestra el volumen real: un sonido apagado se ve en 0 %.
    func shownAmbience(at index: Int) -> Ambience {
        guard let ambiences = template?.ambiences, ambiences.indices.contains(index) else {
            return Ambience(id: "", name: "", icon: "speaker")
        }
        var shown = ambiences[index]
        if !shown.isOn { shown.volume = 0 }
        return shown
    }

    /// Mover el slider cambia el volumen; subirlo desde 0 enciende el sonido y bajarlo a 0 lo apaga.
    func setMix(_ ambience: Ambience, at index: Int) {
        guard let count = template?.ambiences.count, index < count else { return }
        var changed = ambience
        changed.isOn = ambience.volume > 0
        template?.ambiences[index] = changed
    }

    /// Hay algo que reiniciar: la música o el temporizador ya avanzaron.
    var canRestart: Bool {
        template != nil && (timerElapsed > 0 || currentIndex > 0 || elapsed > 1 || sessionFinished)
    }

    /// "Reiniciar sesión": primera canción y temporizador en cero, y vuelve a sonar.
    func restartSession() {
        guard let template else { return }
        start(template, restart: true)
    }

    /// Segundos que faltan de la sesión; nil si no hay temporizador.
    var timerRemaining: Int? {
        guard let total = template?.timer.totalSeconds else { return nil }
        return max(total - timerElapsed, 0)
    }

    /// Fase del ciclo Pomodoro; nil si la plantilla no usa intervalos.
    var phase: (isRest: Bool, secondsLeft: Int)? {
        template?.timer.phase(at: timerElapsed)
    }

    // MARK: - Empezar

    /// Pone a sonar una plantilla. Con `restart: false` y la misma plantilla, solo reanuda.
    func start(_ newTemplate: Template, restart: Bool) {
        UserDefaults.standard.set(newTemplate.id.uuidString, forKey: StorageKeys.lastTemplateID)

        if !restart, newTemplate.id == template?.id {
            if !isPlaying { play() }
            return
        }
        load(newTemplate)
        template?.timer.date = Date()
        template?.timer.isCompleted = false
        play()
    }

    /// Deja lista una plantilla sin que suene (al abrir la app).
    func load(_ newTemplate: Template) {
        pause()
        audio.stopAll()
        loadedTrackID = nil
        currentIndex = 0
        elapsed = 0
        timerElapsed = 0
        sessionFinished = false
        notice = nil
        lastMissing = []
        template = newTemplate
    }

    // MARK: - Controles

    /// Botón del Reproductor: en el descanso, play trae la música de vuelta sin cortar el descanso.
    func togglePlay() {
        if isMusicPlaying {
            pause()
        } else if isPlaying {
            audio.fadeMusic(fadeIn: true, to: musicVolume)
            isMusicPlaying = true
        } else {
            play()
        }
    }

    func play() {
        guard template != nil else { return }
        if sessionFinished {               // empezar otra sesión con el mismo temporizador
            timerElapsed = 0
            sessionFinished = false
        }
        isPlaying = true
        wasResting = phase?.isRest ?? false
        loadCurrentTrackIfNeeded()
        isMusicPlaying = !wasResting
        applyMix()
        if isMusicPlaying {
            audio.playMusic()
        }
        startTicking()
    }

    func pause() {
        isPlaying = false
        isMusicPlaying = false
        audio.pauseMusic()
        applyMix()
        ticker?.invalidate()
        ticker = nil
    }

    func next() {
        guard hasNext else { return }
        changeTrack(to: currentIndex + 1)
    }

    func previous() {
        guard hasPrevious else { return }
        changeTrack(to: currentIndex - 1)
    }

    func seek(to seconds: Double) {
        audio.seek(to: seconds)
    }

    /// Cambia la duración desde los chips. Tocar el chip ya elegido apaga el temporizador.
    func setTimer(minutes: Int) {
        template?.timer.duration = template?.timer.duration == minutes ? 0 : minutes
        timerElapsed = 0
        sessionFinished = false
    }

    // MARK: - Sincronizar con el TemplateStore

    /// Si la plantilla activa se editó o se borró en otra pantalla, se actualiza aquí.
    func refresh(from templates: [Template]) {
        guard let current = template else { return }
        guard let stored = templates.first(where: { $0.id == current.id }) else {
            pause()
            audio.stopAll()
            loadedTrackID = nil
            template = nil
            return
        }
        guard stored != current else { return }
        template = stored
        if currentTrack == nil {
            currentIndex = 0                 // la playlist se hizo más corta
        }
        if isMusicPlaying {
            loadCurrentTrackIfNeeded()
            audio.playMusic()
        }
    }

    /// Guarda en el store lo que cambió aquí (volúmenes, temporizador, favorito, sesión).
    func save(to store: TemplateStore) {
        guard let template, store.template(withID: template.id.uuidString) != template else { return }
        store.update(template)
    }

    // MARK: - Privado

    private func changeTrack(to index: Int) {
        currentIndex = index
        elapsed = 0
        loadCurrentTrackIfNeeded()
        if isMusicPlaying { audio.playMusic() }
    }

    private func loadCurrentTrackIfNeeded() {
        guard let track = currentTrack else {
            audio.pauseMusic()
            return
        }
        guard track.id != loadedTrackID else { return }
        loadedTrackID = track.id
        elapsed = 0
        audio.loadTrack(track.audioURL)
    }

    /// Al terminar una canción pasa a la siguiente; después de la última vuelve a la primera.
    private func trackEnded() {
        changeTrack(to: hasNext ? currentIndex + 1 : 0)
    }

    /// Lleva volúmenes y capas al AudioService y avisa si falta algún archivo.
    private func applyMix() {
        guard let template else { return }
        if isMusicPlaying {             // durante un fundido o en pausa no se toca el volumen
            audio.setMusicVolume(musicVolume)
        }
        let missing = audio.updateLayers(template.ambiences, master: masterVolume, isPlaying: isPlaying)
        // Solo avisa cuando cambia la lista, para no repetir el aviso en cada movimiento del slider.
        if isPlaying, !missing.isEmpty, missing != lastMissing {
            notice = "Todavía no tenemos el sonido de \(missing.joined(separator: ", ")). Lo demás sigue sonando."
        }
        lastMissing = missing
    }

    // MARK: - Temporizador

    private func startTicking() {
        ticker?.invalidate()
        ticker = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in self?.tick() }
        }
    }

    /// Cada segundo mientras suena: avanza la sesión, cambia de fase y termina a tiempo.
    private func tick() {
        guard isPlaying else { return }
        timerElapsed += 1

        if let remaining = timerRemaining, remaining == 0 {
            finishSession()
            return
        }

        // Intervalos, sin encimar la música con las campanillas:
        // - al descanso: la música baja poco a poco y, al apagarse, suenan las campanillas;
        // - al enfoque: suenan las campanillas y, al terminar, la música sube poco a poco.
        if let phase, phase.isRest != wasResting {
            wasResting = phase.isRest
            if phase.isRest {
                if isMusicPlaying {
                    isMusicPlaying = false
                    audio.fadeMusic(fadeIn: false, to: 0) { [weak self] in self?.ringAlarm() }
                } else {
                    ringAlarm()
                }
            } else if !isMusicPlaying {
                let wait = ringAlarm() ?? 0
                Task { [weak self] in
                    try? await Task.sleep(for: .seconds(wait))
                    self?.resumeMusicAfterRest()
                }
            }
        }
    }

    /// Trae la música de vuelta al empezar el enfoque, si nada cambió mientras sonaban las campanillas.
    private func resumeMusicAfterRest() {
        guard isPlaying, !isMusicPlaying, !(phase?.isRest ?? false) else { return }
        isMusicPlaying = true
        audio.fadeMusic(fadeIn: true, to: musicVolume)
    }

    private func finishSession() {
        pause()
        sessionFinished = true
        template?.timer.isCompleted = true
        ringAlarm()
    }

    /// Suena si la plantilla tiene "Alarma suave" y el ajuste "Alarma al terminar" está activo.
    /// Devuelve cuánto duran las campanillas, o nil si no sonaron.
    @discardableResult
    private func ringAlarm() -> TimeInterval? {
        let alarmOn = UserDefaults.standard.object(forKey: StorageKeys.alarmOnFinish) as? Bool ?? true
        guard let timer = template?.timer, timer.hasAlarm, alarmOn else { return nil }
        guard let duration = audio.playChimes(volume: timer.alarmVolume * masterVolume) else {
            notice = "Aún no tenemos el sonido de las campanillas."
            return nil
        }
        return duration
    }
}
