//
//  AudioService.swift
//  Sonora
//
//  Dos tipos de reproductor:
//  - AVPlayer para la música por streaming (URL de Openverse/Jamendo).
//  - Un AVAudioPlayer por capa ambiental local, en loop infinito, sonando a la vez.
//  Si falta un archivo o falla el streaming, avisa con un callback; nunca crashea.
//

import AVFoundation

final class AudioService {
    private let musicPlayer = AVPlayer()
    private var layers: [String: AVAudioPlayer] = [:]   // id del sonido → reproductor
    private var chimesPlayer: AVAudioPlayer?
    private var statusObservation: NSKeyValueObservation?
    private var fadeTimer: Timer?
    private var fadeID = 0   // cambia con cada fundido nuevo o cancelado

    /// Segundos reproducidos de la canción actual (cada medio segundo).
    var onProgress: ((Double) -> Void)?
    /// La canción terminó.
    var onTrackEnd: (() -> Void)?
    /// La canción no se pudo reproducir (sin internet, URL caída…).
    var onMusicError: (() -> Void)?

    init() {
        do {
            // .playback: suena aunque el iPhone esté en silencio y con la pantalla bloqueada.
            try AVAudioSession.sharedInstance().setCategory(.playback)
        } catch {
            print("No se pudo configurar la sesión de audio: \(error)")
        }

        // Los callbacks de AVFoundation llegan en la cola principal; Task los pasa al MainActor.
        musicPlayer.addPeriodicTimeObserver(forInterval: CMTime(seconds: 0.5, preferredTimescale: 600),
                                            queue: .main) { [weak self] time in
            Task { @MainActor [weak self] in self?.onProgress?(time.seconds) }
        }
        NotificationCenter.default.addObserver(forName: AVPlayerItem.didPlayToEndTimeNotification,
                                               object: nil, queue: .main) { [weak self] _ in
            Task { @MainActor [weak self] in self?.onTrackEnd?() }
        }
        NotificationCenter.default.addObserver(forName: AVPlayerItem.failedToPlayToEndTimeNotification,
                                               object: nil, queue: .main) { [weak self] _ in
            Task { @MainActor [weak self] in self?.onMusicError?() }
        }
    }

    // MARK: - Música

    func loadTrack(_ url: URL) {
        let item = AVPlayerItem(url: url)
        statusObservation = item.observe(\.status) { [weak self] item, _ in
            if item.status == .failed {
                Task { @MainActor [weak self] in self?.onMusicError?() }
            }
        }
        musicPlayer.replaceCurrentItem(with: item)
    }

    func playMusic() {
        cancelFade()
        musicPlayer.play()
    }

    func pauseMusic() {
        cancelFade()
        musicPlayer.pause()
    }

    /// Sube (fadeIn) o baja la música poco a poco; AVPlayer no trae fundido propio.
    /// Al terminar de bajar, pausa la música. `completion` se llama al acabar el fundido
    /// (no se llama si otro fundido, play o pausa lo interrumpe).
    func fadeMusic(fadeIn: Bool, to volume: Double, seconds: Double = 3, completion: (() -> Void)? = nil) {
        cancelFade()
        if fadeIn && musicPlayer.timeControlStatus != .playing {
            musicPlayer.volume = 0
            musicPlayer.play()
        }
        let from = Double(musicPlayer.volume)
        let target = fadeIn ? volume : 0
        let startDate = Date()
        let id = fadeID

        fadeTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in
                guard let self, id == self.fadeID else { return }   // ignora fundidos viejos
                let progress = min(Date().timeIntervalSince(startDate) / seconds, 1)
                self.musicPlayer.volume = Float(from + (target - from) * progress)
                if progress >= 1 {
                    self.cancelFade()
                    if !fadeIn { self.musicPlayer.pause() }
                    completion?()
                }
            }
        }
    }

    private func cancelFade() {
        fadeTimer?.invalidate()
        fadeID += 1
    }

    func seek(to seconds: Double) {
        musicPlayer.seek(to: CMTime(seconds: seconds, preferredTimescale: 600))
    }

    func setMusicVolume(_ volume: Double) {
        musicPlayer.volume = Float(volume)
    }

    // MARK: - Capas ambientales

    /// Ajusta las capas a la mezcla: crea las que hacen falta, cambia volúmenes y
    /// quita las apagadas. Devuelve los nombres de los sonidos cuyo archivo no existe.
    func updateLayers(_ ambiences: [Ambience], master: Double, isPlaying: Bool) -> [String] {
        var missing: [String] = []

        for ambience in ambiences {
            let volume = ambience.isOn ? ambience.volume * master : 0

            guard volume > 0 else {
                layers[ambience.id]?.stop()
                layers[ambience.id] = nil
                continue
            }

            if layers[ambience.id] == nil {
                guard let url = ambience.sound.bundleURL,
                      let player = try? AVAudioPlayer(contentsOf: url) else {
                    missing.append(ambience.name)
                    continue
                }
                player.numberOfLoops = -1     // se repite sin fin
                player.prepareToPlay()
                layers[ambience.id] = player
            }

            if let player = layers[ambience.id] {
                player.volume = Float(volume)
                if isPlaying && !player.isPlaying {
                    player.play()
                } else if !isPlaying {
                    player.pause()
                }
            }
        }

        // Capas que ya no están en la mezcla.
        let ids = Set(ambiences.map(\.id))
        for id in layers.keys where !ids.contains(id) {
            layers[id]?.stop()
            layers[id] = nil
        }
        return missing
    }

    // MARK: - Todo

    func stopAll() {
        musicPlayer.pause()
        musicPlayer.replaceCurrentItem(with: nil)
        layers.values.forEach { $0.stop() }
        layers = [:]
    }

    /// Campanillas de la alarma. Devuelve cuánto duran, o nil si falta el archivo.
    @discardableResult
    func playChimes(volume: Double) -> TimeInterval? {
        guard let url = Asset.chimes.bundleURL,
              let player = try? AVAudioPlayer(contentsOf: url) else {
            return nil
        }
        player.volume = Float(volume)
        player.play()
        chimesPlayer = player      // se guarda para que no se libere mientras suena
        return player.duration
    }
}
