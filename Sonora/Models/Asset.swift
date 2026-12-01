//
//  Asset.swift
//  Sonora
//
//  Registro único de recursos. Los IDs coinciden con el inventario de
//  docs/Sonora-guia-de-assets-iOS.md. Las vistas piden el recurso por su ID y
//  no saben si es local o viene de una API.
//

import Foundation

enum AssetAPI: String {
    case jamendo
    case magnific
}

enum AssetSource: Hashable {
    /// Image Set o Color Set en Assets.xcassets (Marca/, Ilustraciones/, Colores/).
    case catalog
    /// Archivo en Resources/ (audio, fuentes, GIF). Xcode lo copia a la raíz de Sonora.app.
    case bundle(ext: String)
    /// Recurso servido por una API. La app guarda solo el ID del proveedor, nunca la clave.
    case remote(AssetAPI, id: String)
}

struct Asset: Hashable {
    let id: String
    let source: AssetSource

    /// URL del archivo empaquetado; nil si es de catálogo, remoto o aún no se entregó.
    var bundleURL: URL? {
        guard case .bundle(let ext) = source else { return nil }
        return Bundle.main.url(forResource: id, withExtension: ext)
    }
}

extension Asset {
    // Imágenes: Image(Asset.milo.id)
    static let milo = Asset(id: "marca_milo", source: .catalog)
    static let rinconLofi = Asset(id: "ilustracion_rincon_lofi", source: .catalog)

    // Capas ambientales, en el orden de la mezcla: Lluvia, Café, Bosque, Viento, Vinilo.
    static let ambientLayers = ["lluvia", "cafe", "bosque", "viento", "vinilo"]
        .map { Asset(id: "ambiente_\($0)", source: .bundle(ext: "m4a")) }

    static let chimes = Asset(id: "aviso_campanillas", source: .bundle(ext: "m4a"))

    // Música: local por ahora. Para Jamendo o Magnific se cambia aquí a .remote(...), sin tocar las vistas.
    static func music(for track: Track) -> Asset {
        Asset(id: String(format: "musica_%02d", track.id), source: .bundle(ext: "m4a"))
    }
}
