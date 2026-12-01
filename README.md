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

El alcance de la primera versión lo define el PRD del equipo (*PRD · Primera entrega continua*).

- **Listo:** modelos del PRD (Canción, Vinilo, Temporizador, Ambiente y Plantilla) y las cuatro pantallas como estructura: **Inicio** y **Habitación Lo-Fi** en pestañas; **Creación** se abre desde Inicio y **Configuración de plantilla** desde Habitación. Dentro de Creación, la lista de las 5 canciones del prototipo con buscador.
- **Pendiente:** reproducción de música y de capas ambientales, temporizador, guardado de plantillas, contenido de las pantallas, usuario y assets reales.

## Estructura

```text
Sonora/
├── MyApp.swift, ContentView.swift   # Arranque y pestañas Inicio / Habitación
├── Models/
│   ├── Track.swift                  # Canción y catálogo de 5 pistas
│   ├── Vinyl.swift                  # Vinilo: apariencia del disco
│   ├── FocusTimer.swift             # Temporizador e intervalos
│   ├── Ambience.swift               # Ambiente: capa de sonido y volumen
│   ├── Template.swift               # Plantilla y propósito
│   └── Asset.swift                  # Registro de assets: local o API
├── ViewModels/TrackListViewModel.swift
├── View/                            # Inicio, Habitación, Creación, Configuración y componentes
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
