//
//  TemplateListView.swift
//  Sonora
//

import SwiftUI

/// Mis plantillas: buscador, filtros y tarjetas de las plantillas guardadas.
struct TemplateListView: View {
    var body: some View {
        List {
            Text("Aquí aparecerán tus plantillas guardadas.")
                .foregroundStyle(Color.textoSecundario)

            NavigationLink("Editar una plantilla") {
                TemplateEditorView(isEditing: true)
            }
        }
        .navigationTitle("Mis plantillas")
        .toolbar {
            NavigationLink {
                TemplateEditorView()
            } label: {
                Label("Nuevo ambiente", systemImage: "plus")
            }
        }
    }
}

#Preview {
    NavigationStack { TemplateListView() }
}
