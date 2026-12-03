//
//  LocalDataService.swift
//  Sonora
//

import Foundation

// Lo que no viene de la API.
struct LocalCatalog: Codable {
    let ambiences: [Ambience]
    let vinyls: [Vinyl]
    let templates: [Template]
}

struct LocalDataService {
    enum LocalDataError: LocalizedError {
        case missingFile

        var errorDescription: String? {
            "No encontramos los datos de la app (sonora.json)."
        }
    }

    func loadCatalog() throws -> LocalCatalog {
        guard let url = Bundle.main.url(forResource: "sonora", withExtension: "json") else {
            throw LocalDataError.missingFile
        }
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(LocalCatalog.self, from: data)
    }
}
