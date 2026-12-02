//
//  TemplateEditorView.swift
//  Sonora
//

import SwiftUI

/// Nuevo ambiente / Editar ambiente: el mismo formulario en dos modos.
struct TemplateEditorView: View {
    // shortcut: solo cambia el título; en la Fase 3 recibirá la plantilla a editar.
    var isEditing = false

    var body: some View {
        List {
            Text("Aquí elegirás el vinilo, el nombre, la música, los sonidos y el temporizador.")
                .foregroundStyle(Color.textoSecundario)

            NavigationLink("Elige una melodía") {
                TrackSearchView()
            }
        }
        .navigationTitle(isEditing ? "Editar ambiente" : "Nuevo ambiente")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { TemplateEditorView() }
}
