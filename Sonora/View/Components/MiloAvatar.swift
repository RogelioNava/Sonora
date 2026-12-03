//
//  MiloAvatar.swift
//  Sonora
//

import SwiftUI

// Milo recortado en un círculo (Ajustes y Acerca de).
struct MiloAvatar: View {
    var size: CGFloat = 64

    var body: some View {
        Color.clear
            .frame(width: size, height: size)
            .overlay {
                Image(.marcaMilo).resizable().scaledToFill()
            }
            .background(Color.durazno.opacity(0.4))
            .clipShape(Circle())
    }
}
