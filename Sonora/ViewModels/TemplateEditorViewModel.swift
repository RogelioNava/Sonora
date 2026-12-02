//
//  TemplateEditorViewModel.swift
//  Sonora
//

import Foundation
import Combine

/// Formulario de Nuevo / Editar ambiente. Trabaja sobre una copia (`draft`)
/// y solo toca el TemplateStore al pulsar Guardar.
@MainActor
final class TemplateEditorViewModel: ObservableObject {
    static let durations = [0, 15, 30, 45, 60]   // minutos; 0 = sin temporizador

    @Published var draft: Template
    let isEditing: Bool
    private var didLoadCatalog = false

    /// `template == nil` significa Nuevo ambiente.
    init(template: Template?) {
        isEditing = template != nil
        draft = template ?? Template(
            name: "",
            purpose: .estudio,
            playlist: [],
            ambiences: [],                       // se llenan en loadCatalog
            timer: FocusTimer(duration: 30),
            vinyl: .placeholder
        )
    }

    /// En Nuevo ambiente, toma los sonidos y el primer vinilo del catálogo local.
    func loadCatalog(ambiences: [Ambience], vinyls: [Vinyl]) {
        guard !isEditing, !didLoadCatalog else { return }
        didLoadCatalog = true
        draft.ambiences = ambiences
        if let first = vinyls.first {
            draft.vinyl = first
        }
    }

    // MARK: - Nombre

    var trimmedName: String {
        draft.name.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var canSave: Bool { !trimmedName.isEmpty }

    /// Recorta el nombre si pasa del límite (por ejemplo, al pegar texto).
    func limitName() {
        if draft.name.count > TemplateStore.nameLimit {
            draft.name = String(draft.name.prefix(TemplateStore.nameLimit))
        }
    }

    // MARK: - Temporizador

    /// Switch "Intervalos de enfoque": ciclos Pomodoro de 25 min de enfoque y 5 de descanso.
    var usesIntervals: Bool {
        get { draft.timer.interval != nil }
        set { draft.timer.interval = newValue ? .pomodoro : nil }
    }

    // MARK: - Guardar

    func save(to store: TemplateStore) {
        guard canSave else { return }
        draft.name = trimmedName
        if isEditing {
            store.update(draft)
        } else {
            store.add(draft)
        }
    }
}
