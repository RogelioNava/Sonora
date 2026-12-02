//
//  SettingRow.swift
//  Sonora
//

import SwiftUI

/// Fila de ajuste: ícono en un cuadro de color, título, subtítulo y un control a la derecha
/// (switch, menú, flecha…). Se usa en Configuración y en Temporizador y alarma.
struct SettingRow<Trailing: View>: View {
    let icon: String
    let color: Color
    let title: String
    var subtitle: String?
    @ViewBuilder var trailing: Trailing

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(Color.cafeOscuro)
                .frame(width: 36, height: 36)
                .background(color, in: RoundedRectangle(cornerRadius: 10))
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.texto(14, .semiBold))
                    .foregroundStyle(Color.textoPrincipal)
                if let subtitle {
                    Text(subtitle)
                        .font(.texto(11))
                        .foregroundStyle(Color.textoSecundario)
                }
            }

            Spacer(minLength: 8)
            trailing
        }
        .padding(12)
        .contentShape(Rectangle())   // toda la fila responde al toque, no solo el texto
        .tint(.accion)
    }
}
