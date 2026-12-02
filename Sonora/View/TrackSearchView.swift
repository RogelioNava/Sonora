//
//  TrackSearchView.swift
//  Sonora
//

import SwiftUI

/// "Elige una melodía": busca en Openverse y arma la playlist de la plantilla.
/// La playlist llega con @Binding: lo que se agrega, quita o mueve aquí se ve en el formulario.
struct TrackSearchView: View {
    @Binding var playlist: [Track]
    @StateObject private var viewModel = TrackSearchViewModel()

    var body: some View {
        List {
            Section {
                if playlist.isEmpty {
                    Text("Toca + en una canción para agregarla.")
                        .font(.texto(13))
                        .foregroundStyle(Color.textoSecundario)
                }
                ForEach(playlist) { track in
                    TrackRowView(track: track)
                }
                .onDelete { playlist.remove(atOffsets: $0) }
                .onMove { playlist.move(fromOffsets: $0, toOffset: $1) }
            } header: {
                Text("Tu playlist (\(playlist.count))")
            }

            Section("Resultados") {
                results
            }
        }
        .scrollContentBackground(.hidden)
        .background(Color.fondo)
        .searchable(text: $viewModel.searchText, prompt: "Buscar canciones")
        .onSubmit(of: .search) {
            Task { await viewModel.search() }
        }
        .onChange(of: viewModel.searchText) {
            // Al borrar la búsqueda (o pulsar Cancelar) vuelve el catálogo lo-fi.
            if viewModel.searchText.isEmpty {
                Task { await viewModel.search() }
            }
        }
        .task {
            // Solo la primera vez; al volver a esta pantalla se conservan los resultados.
            if case .loading = viewModel.state {
                await viewModel.search()
            }
        }
        .navigationTitle("Elige una melodía")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if !playlist.isEmpty {
                EditButton()   // permite reordenar arrastrando
            }
        }
        .toolbar(.hidden, for: .tabBar)
        .tint(.accion)
    }

    @ViewBuilder
    private var results: some View {
        switch viewModel.state {
        case .loading:
            LoadingView(message: "Buscando canciones…")
                .padding(.vertical, 24)
        case .empty:
            EmptyStateView(title: "Sin resultados",
                           message: "Prueba con otra palabra, como piano o chill.")
        case .error(let message):
            ErrorView(message: message) {
                Task { await viewModel.search() }
            }
        case .loaded(let tracks):
            ForEach(tracks) { track in
                let isAdded = playlist.contains { $0.id == track.id }
                Button {
                    toggle(track)
                } label: {
                    HStack {
                        TrackRowView(track: track)
                        Spacer()
                        Image(systemName: isAdded ? "checkmark.circle.fill" : "plus.circle")
                            .font(.system(size: 22))
                            .foregroundStyle(Color.accion)
                    }
                }
                .accessibilityHint(isAdded ? "Quitar de la playlist" : "Agregar a la playlist")
            }
        }
    }

    private func toggle(_ track: Track) {
        if let index = playlist.firstIndex(where: { $0.id == track.id }) {
            playlist.remove(at: index)
        } else {
            playlist.append(track)
        }
    }
}

#Preview {
    NavigationStack { TrackSearchView(playlist: .constant([])) }
}
