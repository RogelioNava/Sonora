//
//  OpenverseService.swift
//  Sonora
//
//  Busca música en Openverse (https://api.openverse.org), que indexa las
//  canciones de Jamendo con licencia Creative Commons. No necesita clave:
//  el uso anónimo permite 100 peticiones por minuto y 1000 al día.
//

import Foundation

struct OpenverseService {
    static let baseURL = "https://api.openverse.org/v1/audio/"
    static let defaultQuery = "lofi"
    static let pageSize = 20

    enum OpenverseError: LocalizedError {
        case badStatus(Int)
        case rateLimited

        var errorDescription: String? {
            switch self {
            case .badStatus(let code):
                return "El servicio de música respondió con un error (\(code))."
            case .rateLimited:
                return "Hicimos demasiadas búsquedas. Espera un minuto e inténtalo de nuevo."
            }
        }
    }

    /// Busca canciones completas de Jamendo. Con el texto vacío trae el catálogo lo-fi inicial.
    func searchTracks(_ text: String) async throws -> [Track] {
        let query = text.trimmingCharacters(in: .whitespacesAndNewlines)

        var components = URLComponents(string: Self.baseURL)
        components?.queryItems = [
            URLQueryItem(name: "q", value: query.isEmpty ? Self.defaultQuery : query),
            URLQueryItem(name: "source", value: "jamendo"),   // solo canciones completas, no efectos de Freesound
            URLQueryItem(name: "category", value: "music"),
            URLQueryItem(name: "page_size", value: String(Self.pageSize)),
        ]
        guard let url = components?.url else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        if let http = response as? HTTPURLResponse, http.statusCode != 200 {
            throw http.statusCode == 429 ? OpenverseError.rateLimited : OpenverseError.badStatus(http.statusCode)
        }

        let decoded = try JSONDecoder().decode(OpenverseResponse.self, from: data)
        return decoded.results.compactMap(\.track)
    }
}
