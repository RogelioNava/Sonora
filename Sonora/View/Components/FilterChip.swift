//
//  FilterChip.swift
//  Sonora
//

import SwiftUI

/// Chip seleccionable: filtros de Mis plantillas y, más adelante, duraciones del temporizador.
struct FilterChip: View {
    let title: String
    var systemImage: String?
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 5) {
                if let systemImage {
                    Image(systemName: systemImage)
                }
                Text(title)
            }
            .font(.texto(12, .medium))
            .foregroundStyle(Color.textoPrincipal)
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(isSelected ? Color.salvia : Color.clear, in: Capsule())
            .overlay {
                Capsule().stroke(isSelected ? Color.clear : Color.arena, lineWidth: 1)
            }
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
