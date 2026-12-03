//
//  OpenverseResponse.swift
//  Sonora
//
//  Formato de la respuesta de Openverse. Solo se usa para decodificar y
//  convertir a Track, así el resto de la app no depende de la API.
//

import Foundation

struct OpenverseResponse: Decodable {
    let results: [OpenverseAudio]
}

struct OpenverseAudio: Decodable {
    
    let id: String
    let title: String?
    let creator: String?
    let duration: Int?       // Duración de la canción (milisegundos, a veces viene vacío).
    let url: String?
    let thumbnail: String?

    var track: Track? {
        
        // nil si el URL de la canción no es válida.
        guard let url, let audioURL = URL(string: url) else { return nil }
        
        return Track(
            id: id,
            title: title ?? "Sin título",
            artist: creator ?? "Artista desconocido",
            duration: (duration ?? 0) / 1000,
            audioURL: audioURL,
            coverURL: thumbnail.flatMap { URL(string: $0) }
        )
    }
}
