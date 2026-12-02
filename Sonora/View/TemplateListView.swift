//
//  TemplateListView.swift
//  Sonora
//

import SwiftUI

/// Mis plantillas: buscador, filtros y cuadrícula de plantillas guardadas.
struct TemplateListView: View {
    @EnvironmentObject private var store: TemplateStore
    @StateObject private var viewModel = TemplateListViewModel()
    @EnvironmentObject private var player: PlayerViewModel
    @Binding var selectedTab: AppTab

    private let columns = [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)]

    var body: some View {
        let visible = viewModel.visibleTemplates(from: store.templates)

        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                searchField
                filters

                if let message = store.errorMessage {
                    Label(message, systemImage: "exclamationmark.triangle")
                        .font(.texto(13))
                        .foregroundStyle(Color.textoSecundario)
                }

                if store.templates.isEmpty {
                    EmptyStateView(title: "Aún no tienes plantillas",
                                   message: "Crea tu primer ambiente con el botón +.",
                                   systemImage: "square.grid.2x2")
                } else if visible.isEmpty {
                    EmptyStateView(title: "Sin resultados",
                                   message: viewModel.filter == .favorites
                                       ? "Marca una plantilla con el corazón para verla aquí."
                                       : "No hay plantillas con ese nombre.",
                                   systemImage: "magnifyingglass")
                } else {
                    LazyVGrid(columns: columns, spacing: 14) {
                        ForEach(visible) { template in
                            TemplateCard(
                                template: template,
                                isPlaying: player.isPlayingTemplate(template),
                                onPlay: {
                                    if player.isPlayingTemplate(template) {
                                        player.pause()
                                    } else {
                                        player.start(template, restart: false)
                                        selectedTab = .player
                                    }
                                },
                                onFavorite: { store.toggleFavorite(template) },
                                onDuplicate: { store.duplicate(template) },
                                onDelete: { viewModel.templateToDelete = template }
                            )
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 24)
        }
        .background(Color.fondo)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Mis plantillas")
                    .font(.titulo(22))
                    .foregroundStyle(Color.marca)
            }
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink {
                    TemplateEditorView()
                } label: {
                    Image(systemName: "plus")
                        .foregroundStyle(Color.cafeOscuro)
                        .frame(width: 36, height: 36)
                        .background(Color.salvia, in: Circle())
                }
                .accessibilityLabel("Nuevo ambiente")
            }
        }
        // Destino del botón "Editar" de cada tarjeta.
        .navigationDestination(for: Template.self) { template in
            TemplateEditorView(template: template)
        }
        .alert(
            "¿Eliminar “\(viewModel.templateToDelete?.name ?? "")”?",
            isPresented: Binding(
                get: { viewModel.templateToDelete != nil },
                set: { if !$0 { viewModel.templateToDelete = nil } }
            )
        ) {
            Button("Eliminar", role: .destructive) {
                if let template = viewModel.templateToDelete {
                    store.delete(template)
                }
            }
            Button("Cancelar", role: .cancel) {}
        } message: {
            Text("Esta plantilla se borrará y no se puede deshacer.")
        }
    }

    private var searchField: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Color.textoSecundario)
            TextField("Buscar un ambiente…", text: $viewModel.searchText)
                .font(.texto(14))
                .foregroundStyle(Color.textoPrincipal)
                .submitLabel(.search)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(Color.tarjeta, in: RoundedRectangle(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16).stroke(Color.arena.opacity(0.6), lineWidth: 1)
        }
    }

    private var filters: some View {
        HStack(spacing: 8) {
            ForEach(TemplateListViewModel.Filter.allCases, id: \.self) { filter in
                FilterChip(
                    title: filter.rawValue,
                    systemImage: filter == .favorites ? "heart" : nil,
                    isSelected: viewModel.filter == filter
                ) {
                    viewModel.filter = filter
                }
            }
        }
    }
}

#Preview {
    NavigationStack { TemplateListView(selectedTab: .constant(.templates)) }
        .environmentObject(TemplateStore())
        .environmentObject(PlayerViewModel())
}
