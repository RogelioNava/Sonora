//
//  TrackSearchView.swift
//  Sonora
//

import SwiftUI

// Se busca en Openverse y arma la playlist de la plantilla.
struct TrackSearchView: View {
    
    @Binding var playlist: [Track] // Todo lo que se agrega, quita o mueve aquí se ve en el formulario.
    @StateObject private var viewModel = TrackSearchViewModel()
    @EnvironmentObject private var player: PlayerViewModel

    var body: some View {
        List {
            Section {
                if playlist.isEmpty {
                    Text("Toca + en una canción para agregarla.")
                        .font(.texto(13))
                        .foregroundStyle(Color.textoSecundario)
                }
                ForEach(playlist) { track in
                    TrackRowView(track: track,
                                 isPreviewing: viewModel.previewingID == track.id,
                                 onPreview: { viewModel.togglePreview(of: track) })
                }
                .onDelete { playlist.remove(atOffsets: $0) }
                .onMove { playlist.move(fromOffsets: $0, toOffset: $1) }
            } header: {
                Text("Tu playlist (\(playlist.count))")
            }

            Section("Resultados") {
                if let message = viewModel.previewError {
                    Label(message, systemImage: "wifi.exclamationmark")
                        .font(.texto(12))
                        .foregroundStyle(Color.textoSecundario)
                }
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
            
            // Vuelve el catálogo lofi por defecto.
            if viewModel.searchText.isEmpty {
                Task { await viewModel.search() }
            }
        }
        .task {
            // AL volver se conservan los resultados.
            if case .loading = viewModel.state {
                await viewModel.search()
            }
        }
        .navigationTitle("Elige una melodía")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if !playlist.isEmpty {
                EditButton()   // Reordenar arrastrando.
            }
        }
        .toolbar(.hidden, for: .tabBar)
        .tint(.accion)
        // Al escuchar la muestra se pausa el ambiente activo si es que está sonando.
        .onChange(of: viewModel.previewingID) {
            if viewModel.previewingID != nil, player.isPlaying {
                player.pause()
            }
        }
        .onDisappear { viewModel.stopPreview() }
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
                let isAdded = viewModel.isAdded(track, to: playlist)
                // La portada reproduce una muestra pequeña.
                HStack {
                    TrackRowView(track: track,
                                 isPreviewing: viewModel.previewingID == track.id,
                                 onPreview: { viewModel.togglePreview(of: track) })
                    Spacer()
                    Image(systemName: isAdded ? "checkmark.circle.fill" : "plus.circle")
                        .font(.system(size: 22))
                        .foregroundStyle(Color.accion)
                }
                .contentShape(Rectangle())
                .onTapGesture { viewModel.toggle(track, in: &playlist) }
                .accessibilityAction(named: isAdded ? "Quitar de la playlist" : "Agregar a la playlist") {
                    viewModel.toggle(track, in: &playlist)
                }
            }
        }
    }
}

#Preview {
    NavigationStack { TrackSearchView(playlist: .constant([])) }
        .environmentObject(PlayerViewModel())
}
