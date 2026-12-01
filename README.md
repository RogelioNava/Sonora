# Sonora

App para iOS de ambientes sonoros lo-fi: música tranquila mezclada con sonidos de fondo (lluvia, café, bosque, viento, vinilo) para estudiar, descansar o dormir. El diseño de referencia está en el [prototipo de Figma Make](https://www.figma.com/make/ZsRG4GXhX3ACK9r2wArWVV/Dise%C3%B1a-la-app-Sonora?t=20pT7ho8wILaZWs8-1) y en la [demo publicada](https://fir-author-95884995.figma.site/).

## Requisitos

- Mac con Xcode y el SDK de iOS 27.
- Destino mínimo: iOS 27.0. SwiftUI.

## Cómo ejecutarla

1. Clona el repositorio y cambia a la rama de trabajo: `git checkout estructura-musica`.
2. Abre `Sonora.xcodeproj`.
3. Elige un simulador de iPhone y pulsa **Run** (⌘R).

## Estado actual

- **Funciona:** pestaña **Música** con las 5 canciones del prototipo y buscador; pestaña **Favoritos**; detalle de cada canción con botón de favorito. Los favoritos se guardan en el teléfono.
- **Pendiente:** reproducción de audio, mezcla de capas ambientales, temporizador, plantillas, pantallas del diseño y assets reales.

## Estructura

```text
Sonora/
├── MyApp.swift, ContentView.swift   # Arranque y pestañas
├── Models/
│   ├── Track.swift                  # Canción y catálogo de 5 pistas
│   └── Asset.swift                  # Registro de assets: local o API
├── ViewModels/TrackListViewModel.swift
├── Stores/FavoriteStores.swift      # Favoritos en UserDefaults
├── View/                            # Pantallas y componentes
├── Assets.xcassets/                 # Imágenes y colores (Marca/, Ilustraciones/, Colores/)
└── Resources/                       # Audio, fuentes y GIF
docs/
├── ASSETS.md                        # Formatos de assets y cómo usarlos
└── Sonora-guia-de-assets-iOS.md     # Inventario, licencias y verificación
```

La carpeta `Sonora/` está sincronizada con el target: todo archivo que se coloque ahí entra en la app sin tocar el proyecto. Por eso la documentación vive fuera, en `docs/`.

## Assets

Cada imagen, audio o fuente tiene un ID único registrado en `Models/Asset.swift`. Las pantallas lo piden por ese ID, sin saber si el archivo es local o viene de una API (Jamendo o Magnific). Formatos, carpetas y pasos para agregar uno: [docs/ASSETS.md](docs/ASSETS.md).

## Reglas

- Ninguna clave de API va en el repositorio ni en la app.
- Ningún asset entra sin licencia registrada en la [guía de assets](docs/Sonora-guia-de-assets-iOS.md).
- Los cambios se hacen en una rama y se revisan antes de pasar a `main`.
