//
//  Asset.swift
//  Sonora
//
//  Registro de recursos. Las vistas piden el recurso por su ID.
//

import Foundation

// Conexión con Jamendo desde Openverse.
enum AssetAPI: String {
    case jamendo
    case magnific
}

enum AssetSource: Hashable {
    case catalog // Catalogo de recursos.
    case bundle(ext: String)
    case remote(AssetAPI, id: String) // Recursos de la API.
}

struct Asset: Hashable {
    let id: String
    let source: AssetSource

    // URL del audio.
    var bundleURL: URL? {
        // Verifica si se recibió o no.
        guard case .bundle(let ext) = source else { return nil }
        return Bundle.main.url(forResource: id, withExtension: ext)
    }
}

extension Asset {
    // Imágenes.
    static let milo = Asset(id: "marca_milo", source: .catalog)
    static let rinconLofi = Asset(id: "ilustracion_rincon_lofi", source: .catalog)

    // Capas ambientales.
    static let ambientLayers = ["lluvia", "cafe", "bosque", "viento", "vinilo"]
        .map { Asset(id: "ambiente_\($0)", source: .bundle(ext: "m4a")) }
                                    // Alarma.
    static let chimes = Asset(id: "aviso_campanillas", source: .bundle(ext: "m4a"))
}
