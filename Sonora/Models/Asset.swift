//
//  Asset.swift
//  Sonora
//
//  Archivo de audio empaquetado en Resources/ (capas ambientales y alarma).
//  Las imágenes y los colores se usan directo del catálogo: Image(.marcaMilo).
//

import Foundation

struct Asset: Hashable {
    let id: String     // nombre del archivo, sin extensión
    let ext: String    // extensión: "m4a"

    // URL del archivo dentro de la app; nil si todavía no se agregó.
    var bundleURL: URL? {
        Bundle.main.url(forResource: id, withExtension: ext)
    }
}

extension Asset {
    // Alarma.
    static let chimes = Asset(id: "aviso_campanillas", ext: "m4a")
}
