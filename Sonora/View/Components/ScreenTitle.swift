//
//  ScreenTitle.swift
//  Sonora
//

import SwiftUI

extension View {
    // Título centrado de la barra de navegación, en Lora y color de marca.
    func screenTitle(_ title: String, size: CGFloat = 22) -> some View {
        self
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(title)
                        .font(.titulo(size))
                        .foregroundStyle(Color.marca)
                }
            }
    }
}
