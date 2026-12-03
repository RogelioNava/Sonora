//
//  SoundRow.swift
//  Sonora
//

import SwiftUI

// Fila de un sonido ambiental: ícono, nombre, slider de volumen y, si se pide, switch.
struct SoundRow: View {
    
    // Recibe el sonido con @Binding para que los cambios se vean directo a la plantilla.
    @Binding var ambience: Ambience
    var showsToggle = true

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: ambience.icon)
                .font(.system(size: 15))
                .foregroundStyle(Color.cafeOscuro)
                .frame(width: 36, height: 36)
                .background(Color.cielo, in: RoundedRectangle(cornerRadius: 10))

            Text(ambience.name)
                .font(.texto(13, .semiBold))
                .foregroundStyle(Color.textoPrincipal)
                .frame(width: 56, alignment: .leading)

            Slider(value: $ambience.volume, in: 0...1)
                .disabled(showsToggle && !ambience.isOn)
                .accessibilityLabel("Volumen de \(ambience.name)")

            if showsToggle {
                Toggle(ambience.name, isOn: $ambience.isOn)
                    .labelsHidden()
            } else {
                Text("\(Int(ambience.volume * 100))%")
                    .font(.texto(11))
                    .foregroundStyle(Color.textoSecundario)
                    .frame(width: 34, alignment: .trailing)
            }
        }
        .tint(.accion)
        .padding(10)
        .background(Color.tarjeta, in: RoundedRectangle(cornerRadius: 16))
    }
}
