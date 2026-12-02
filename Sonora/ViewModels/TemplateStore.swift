//
//  TemplateStore.swift
//  Sonora
//

import Foundation
import Combine

/// Plantillas del usuario, compartidas por toda la app con @EnvironmentObject.
/// Se guardan en UserDefaults codificadas en JSON.
@MainActor
final class TemplateStore: ObservableObject {
    static let nameLimit = 32

    @Published private(set) var templates: [Template] = []
    /// Catálogos locales para el formulario de Nuevo/Editar ambiente.
    @Published private(set) var ambiences: [Ambience] = []
    @Published private(set) var vinyls: [Vinyl] = []
    /// Aviso para el usuario si algo no se pudo leer.
    @Published var errorMessage: String?

    private let defaults = UserDefaults.standard

    init() {
        load()
    }

    // MARK: - Acciones

    func add(_ template: Template) {
        templates.append(template)
        save()
    }

    func update(_ template: Template) {
        guard let index = templates.firstIndex(where: { $0.id == template.id }) else { return }
        templates[index] = template
        save()
    }

    func duplicate(_ template: Template) {
        var copy = template
        copy.id = UUID()
        copy.name = String((template.name + " copia").prefix(Self.nameLimit))
        copy.isFavorite = false
        // Como en el prototipo, la copia aparece junto a la original.
        let index = templates.firstIndex { $0.id == template.id } ?? templates.count - 1
        templates.insert(copy, at: index + 1)
        save()
    }

    func delete(_ template: Template) {
        templates.removeAll { $0.id == template.id }
        save()
    }

    func toggleFavorite(_ template: Template) {
        var changed = template
        changed.isFavorite.toggle()
        update(changed)
    }

    func template(withID id: String) -> Template? {
        templates.first { $0.id.uuidString == id }
    }

    /// "Mi ambiente favorito" de Inicio: la última usada; si no hay, la primera favorita o la primera.
    func featuredTemplate(lastID: String) -> Template? {
        template(withID: lastID) ?? templates.first { $0.isFavorite } ?? templates.first
    }

    // MARK: - Guardado

    private func load() {
        var catalog: LocalCatalog?
        do {
            catalog = try LocalDataService().loadCatalog()
        } catch {
            errorMessage = "No pudimos cargar los sonidos y las plantillas de ejemplo."
        }
        ambiences = catalog?.ambiences ?? []
        vinyls = catalog?.vinyls ?? []

        // Primera vez: aún no hay nada guardado, empezamos con las plantillas de ejemplo.
        guard let data = defaults.data(forKey: StorageKeys.templates) else {
            templates = catalog?.templates ?? []
            return
        }
        do {
            templates = try JSONDecoder().decode([Template].self, from: data)
        } catch {
            // No se sobrescribe lo guardado hasta que el usuario cambie algo.
            errorMessage = "No pudimos leer tus plantillas guardadas."
            templates = catalog?.templates ?? []
        }
    }

    private func save() {
        do {
            let data = try JSONEncoder().encode(templates)
            defaults.set(data, forKey: StorageKeys.templates)
        } catch {
            errorMessage = "No pudimos guardar tus plantillas."
        }
    }
}
