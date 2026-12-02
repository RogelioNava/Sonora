//
//  LoadStateViews.swift
//  Sonora
//
//  Vistas reutilizables para los estados de carga, lista vacía y error.
//

import SwiftUI

struct LoadingView: View {
    var message = "Cargando…"

    var body: some View {
        VStack(spacing: 12) {
            ProgressView()
            Text(message)
                .font(.texto(14))
                .foregroundStyle(Color.textoSecundario)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct EmptyStateView: View {
    let title: String
    let message: String
    var systemImage = "music.note"

    var body: some View {
        ContentUnavailableView(title, systemImage: systemImage, description: Text(message))
    }
}

struct ErrorView: View {
    let message: String
    let retry: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label("Algo salió mal", systemImage: "wifi.exclamationmark")
        } description: {
            Text(message)
        } actions: {
            Button("Reintentar", action: retry)
                .buttonStyle(.borderedProminent)
                .tint(.accion)
        }
    }
}

#Preview {
    ErrorView(message: "Parece que no hay conexión a internet.") {}
}
