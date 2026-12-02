//
//  TemplateListViewModel.swift
//  Sonora
//

import Foundation
import Combine

/// Estado de la pantalla Mis plantillas: búsqueda, filtro y plantilla por eliminar.
/// Las plantillas en sí viven en TemplateStore.
@MainActor
final class TemplateListViewModel: ObservableObject {
    enum Filter: String, CaseIterable {
        case all = "Todas"
        case favorites = "Favoritas"
    }

    @Published var searchText = ""
    @Published var filter: Filter = .all
    /// Plantilla que espera confirmación antes de eliminarse.
    @Published var templateToDelete: Template?

    func visibleTemplates(from templates: [Template]) -> [Template] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        return templates.filter { template in
            let passesFilter = filter == .all || template.isFavorite
            let passesSearch = query.isEmpty || template.name.localizedCaseInsensitiveContains(query)
            return passesFilter && passesSearch
        }
    }
}
