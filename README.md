# Sonora

App para iOS hecha en SwiftUI para crear, guardar y reproducir ambientes lo-fi: música tranquila mezclada con sonidos de fondo (lluvia, café, bosque, viento, vinilo) y un temporizador con intervalos de enfoque y descanso (Pomodoro). Su punto fuerte son las **plantillas**: cada ambiente se guarda y se vuelve a usar sin armarlo de nuevo.

Diseño de referencia: [prototipo de Figma Make](https://www.figma.com/make/ZsRG4GXhX3ACK9r2wArWVV/Dise%C3%B1a-la-app-Sonora) · [demo publicada](https://fir-author-95884995.figma.site/).

## Equipo

| Integrante | GitHub | Rol |
| --- | --- | --- |
| Rogelio Nava | [RogelioNava](https://github.com/RogelioNava) | Creación del proyecto en Xcode |
| Máximo Samar Sánchez Antonio | [MaXito](https://github.com/MaXito) | Diseño UI y creación de assets |
| Nadia Villegas Flores | [nadville](https://github.com/nadville) | Programación e implementación UI |

## Cómo ejecutarla

1. Clona el repositorio y abre `Sonora.xcodeproj` en Xcode.
2. Elige un simulador de iPhone con iOS 26.2 o posterior (probado en el iPhone 16e) y pulsa **Run** (⌘R).

No hace falta configurar nada: la música viene de una API pública sin clave. Para buscar y reproducir canciones se necesita internet; sin conexión, el resto de la app sigue funcionando.

## Qué hace

| Pantalla | Qué permite |
| --- | --- |
| Bienvenida | Tres diapositivas que solo aparecen la primera vez (se pueden repetir desde Ajustes). |
| Inicio | Reanudar o reiniciar el ambiente favorito, ver las plantillas guardadas y crear una nueva. |
| Reproductor | Música con anterior / play / siguiente y barra de progreso, volumen de cada sonido, temporizador con cuenta atrás. |
| Mis plantillas | Buscar, filtrar favoritas, reproducir, editar, duplicar y eliminar (con confirmación). |
| Nuevo / Editar ambiente | Vinilo, nombre (máx. 32 caracteres), propósito, playlist, mezcla de sonidos, temporizador, intervalos y alarma. |
| Elige una melodía | Busca canciones y arma la playlist: agregar, quitar y reordenar. |
| Configuración y Acerca de | Volumen general, retomar la última sesión, apariencia nocturna, alarma y la historia de la app. |

## Arquitectura

MVVM básico con SwiftUI. Las vistas solo dibujan; la lógica vive en los ViewModels y el acceso a datos y audio en los servicios.

```text
Sonora/
├── MyApp.swift, ContentView.swift  # Arranque, objetos compartidos y TabView de 4 pestañas
├── Models/          # struct y enum propios: Track, Template (Purpose), Ambience, Vinyl,
│                    # FocusTimer (Interval), Asset y OpenverseResponse (formato de la API)
├── ViewModels/      # ObservableObject con @Published
│   ├── TemplateStore.swift          # Plantillas del usuario guardadas en UserDefaults
│   ├── PlayerViewModel.swift        # Lo que suena: música, mezcla y temporizador
│   ├── TemplateEditorViewModel.swift, TemplateListViewModel.swift, TrackSearchViewModel.swift
├── Services/
│   ├── OpenverseService.swift       # API real con URLSession y async/await
│   ├── LocalDataService.swift       # JSON local (Resources/Data/sonora.json)
│   ├── AudioService.swift           # AVPlayer (streaming) + AVAudioPlayer (capas en loop)
│   └── StorageKeys.swift            # Claves de UserDefaults
├── View/            # Una vista por pantalla
│   └── Components/  # Reutilizables: TemplateCard, SoundRow, FilterChip, PrimaryButton,
│                    # SectionHeader, SettingRow, VinylView, LoadStateViews…
├── Theme/Theme.swift                # Colores (Color Sets claro/nocturno) y fuentes (Lora, DM Sans)
└── Resources/       # Fuentes, JSON local y audio
```

- **Navegación:** `TabView` con un `NavigationStack` por pestaña. Dentro de cada pestaña se navega con `NavigationLink` (Inicio → Mis plantillas / Nuevo ambiente, tarjeta → Editar, Reproductor → Editar, Editar → Elige una melodía, Configuración → Acerca de).
- **Estado:** `@State` dentro de las vistas, `@Binding` en los componentes que editan datos (fila de sonido, playlist, pestaña elegida), `@StateObject` / `@EnvironmentObject` para los ViewModels y `@AppStorage` para los ajustes.
- **Datos:**
  - API real: [Openverse](https://api.openverse.org) (`/v1/audio/?source=jamendo`), que indexa la música de Jamendo con licencias Creative Commons. Se reproduce por streaming; solo se guardan los datos de cada canción, nunca el audio.
  - JSON local: sonidos ambientales, vinilos y las plantillas de ejemplo.
  - UserDefaults: plantillas del usuario (codificadas en JSON) y ajustes.
- **Carga y errores:** la búsqueda de música tiene estados de carga, lista vacía y error con "Reintentar". Si falta un archivo de audio o falla el streaming, el Reproductor muestra un aviso y lo demás sigue sonando.

## Audio local

Los sonidos ambientales y la alarma son archivos `.m4a` en `Sonora/Resources/Audio/` (`ambiente_lluvia`, `ambiente_cafe`, `ambiente_bosque`, `ambiente_viento`, `ambiente_vinilo` y `aviso_campanillas`). Basta con copiarlos a su carpeta; mientras falten, la app avisa y no se detiene. Si un bucle `.m4a` deja un corte audible al repetirse, se puede usar `.wav` cambiando la extensión en `Ambience.swift` y `Asset.swift`.

Inventario y licencias de los assets: [docs/ASSETS.md](docs/ASSETS.md) y [docs/Sonora-guia-de-assets-iOS.md](docs/Sonora-guia-de-assets-iOS.md).

## Créditos

La música viene de Jamendo a través de Openverse, con licencias Creative Commons; cada canción pertenece a su artista. Fuentes: Lora y DM Sans (SIL Open Font License).

## Nota sobre los commits

Algunos commits se realizaron bajo el nombre de iOS Lab UPMX por el equipo donde se desarrolló el proyecto pero fueron realizados por Nadia Villegas.
