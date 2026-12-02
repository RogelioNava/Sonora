//
//  VinylView.swift
//  Sonora
//

import SwiftUI

/// Disco de vinilo dibujado con círculos: no necesita imagen.
struct VinylView: View {
    let vinyl: Vinyl
    var size: CGFloat = 96

    var body: some View {
        ZStack {
            Circle().fill(Color(hex: vinyl.discHex))

            // Surcos del disco.
            ForEach([0.86, 0.72], id: \.self) { scale in
                Circle()
                    .stroke(.white.opacity(0.18), lineWidth: 1)
                    .frame(width: size * scale)
            }

            Circle()
                .fill(Color(hex: vinyl.labelHex))
                .frame(width: size * 0.42)
            Circle()
                .stroke(Color(hex: vinyl.discHex), lineWidth: 2)
                .frame(width: size * 0.26)
            Circle()
                .fill(Color(hex: vinyl.discHex))
                .frame(width: size * 0.08)
        }
        .frame(width: size, height: size)
        .shadow(color: .black.opacity(0.2), radius: 6, y: 3)
        .accessibilityLabel("Vinilo \(vinyl.name)")
    }
}
