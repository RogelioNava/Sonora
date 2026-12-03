//
//  VinylView.swift
//  Sonora
//

import SwiftUI

// Disco de vinilo.
struct VinylView: View {
    let vinyl: Vinyl
    var size: CGFloat = 96
    var isSpinning = false     // Animación para que gire mientras suena.
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        // TimelineView redibuja en cada cuadro solo mientras gira (una vuelta cada 4 s).

        TimelineView(.animation(paused: !isSpinning || reduceMotion)) { context in
            disc
                .rotationEffect(.degrees(context.date.timeIntervalSinceReferenceDate * 90))
        }
        .frame(width: size, height: size)
        .shadow(color: .black.opacity(0.2), radius: 6, y: 3)
        .accessibilityLabel("Vinilo \(vinyl.name)")
    }

    private var disc: some View {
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

            // Brillo para que se vea el movimiento.
            Capsule()
                .fill(.white.opacity(0.22))
                .frame(width: size * 0.06, height: size * 0.2)
                .offset(y: -size * 0.32)
        }
    }
}
