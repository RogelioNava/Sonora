//
//  PrimaryButton.swift
//  Sonora
//

import SwiftUI

/// Botón principal: cápsula verde a todo lo ancho ("Guardar mi ambiente").
struct PrimaryButton: View {
    let title: String
    var systemImage: String?
    var isEnabled = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let systemImage {
                    Image(systemName: systemImage)
                }
                Text(title)
            }
            .font(.texto(16, .semiBold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(Color.accion.opacity(isEnabled ? 1 : 0.45), in: Capsule())
        }
        .disabled(!isEnabled)
    }
}
