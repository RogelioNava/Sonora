//
//  TemplateListView.swift
//  Sonora
//

import SwiftUI

/// Mis plantillas: buscador, filtros y tarjetas de las plantillas guardadas.
// shortcut: lista simple para probar el guardado; en la Fase 3 se vuelve la cuadrícula del prototipo.
struct TemplateListView: View {
    @EnvironmentObject private var store: TemplateStore

    var body: some View {
        List {
            if let message = store.errorMessage {
                Label(message, systemImage: "exclamationmark.triangle")
                    .foregroundStyle(Color.textoSecundario)
            }

            ForEach(store.templates) { template in
                NavigationLink {
                    TemplateEditorView(isEditing: true)
                } label: {
                    HStack {
                        VStack(alignment: .leading) {
                            Text(template.name)
                            Text("\(template.purpose.rawValue) · \(template.timer.duration) min")
                                .font(.caption)
                                .foregroundStyle(Color.textoSecundario)
                        }
                        Spacer()
                        if template.isFavorite {
                            Image(systemName: "heart.fill")
                                .foregroundStyle(Color.accion)
                        }
                    }
                }
                .contextMenu {
                    Button("Favorita", systemImage: "heart") { store.toggleFavorite(template) }
                    Button("Duplicar", systemImage: "plus.square.on.square") { store.duplicate(template) }
                }
                .swipeActions {
                    Button("Eliminar", systemImage: "trash", role: .destructive) { store.delete(template) }
                }
            }
        }
        .overlay {
            if store.templates.isEmpty {
                EmptyStateView(title: "Aún no tienes plantillas",
                               message: "Crea tu primer ambiente con el botón +.",
                               systemImage: "square.grid.2x2")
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
        .environmentObject(TemplateStore())
}
