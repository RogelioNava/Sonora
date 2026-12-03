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
| Splash | Logo de Sonora al abrir la app (continúa la pantalla de arranque de iOS) y la frase "Tu rincón para bajar el ritmo". |
| Bienvenida | Tres diapositivas que solo aparecen la primera vez (se pueden repetir desde Ajustes). |
| Inicio | Reproducir o pausar el ambiente favorito sin salir de Inicio (reanuda donde se quedó; su vinilo gira mientras suena). Las tarjetas la ponen a sonar y abren el Reproductor. Ver las plantillas guardadas y crear una nueva. |
| Reproductor | Música con anterior / play / siguiente y barra de progreso, reiniciar sesión (↺ junto al corazón, con confirmación), volumen de cada sonido, temporizador con cuenta atrás. Reiniciar vive aquí y no en Inicio porque solo aquí se ve cuánto avanzó la sesión. |
| Mis plantillas | Buscar, filtrar favoritas, reproducir, editar, duplicar y eliminar (con confirmación). |
| Nuevo / Editar ambiente | Vinilo, nombre (máx. 32 caracteres), propósito, playlist, mezcla de sonidos, temporizador, intervalos y alarma. |
| Elige una melodía | Busca canciones y arma la playlist: agregar, quitar y reordenar. Tocar la portada reproduce una muestra de 15 segundos. |
| Configuración y Acerca de | Volumen general, retomar la última sesión, apariencia nocturna, alarma y la historia de la app. |

### Ajustes posteriores de UX/UI

Después de las revisiones en equipo se hicieron estos ajustes para mejorar la experiencia y la interfaz:

- **Una sola regla en Inicio:** los botones actúan en la misma pantalla y las tarjetas llevan a otra. Play/pausa ya no cambia al Reproductor (ni en Inicio ni en Mis plantillas); tocar la tarjeta del ambiente favorito o las del carrusel pone el ambiente a sonar y abre el Reproductor (si ya sonaba, sigue donde iba).
- **Sin botones Reanudar y Reiniciar en Inicio:** reanudar ya lo hace play/pausa, y reiniciar se movió al Reproductor (↺ junto al corazón), donde se ve cuánto avanzó la sesión. Pide confirmación porque no se puede deshacer, y aparece atenuado cuando no hay nada que reiniciar.
- **Muestra de canciones:** en "Elige una melodía", tocar la portada de una canción reproduce 15 segundos para escucharla antes de agregarla (pausa el ambiente que estuviera sonando).
- **Vinilo animado:** el disco de "Mi ambiente favorito" gira mientras suena y se detiene al pausar (no gira si el iPhone tiene activado "Reducir movimiento").
- **Configuración más limpia:** Milo aparece en un círculo, se quitó la etiqueta "Tu cuenta" y el pie muestra el logo de Sonora, con versión nocturna.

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
│                    # SectionHeader, SectionLabel, SettingRow, VinylView, MiloAvatar,
│                    # ScreenTitle, LoadStateViews…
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

Los cinco sonidos ambientales están en `Sonora/Resources/Audio/Ambiente/` como bucles `.m4a` de 1:30 a 5:14 (unos 14 MB en total). La alarma (`aviso_campanillas.m4a`, en `Resources/Audio/Avisos/`) son campanas de viento sintetizadas por el equipo, sin licencias de terceros. Si falta algún archivo, la app muestra un aviso y no se detiene. Si un bucle `.m4a` deja un corte audible al repetirse, se puede usar `.wav` cambiando la extensión en `Ambience.swift` y `Asset.swift`.

Inventario y licencias de los assets: [docs/ASSETS.md](docs/ASSETS.md) y [docs/Sonora-guia-de-assets-iOS.md](docs/Sonora-guia-de-assets-iOS.md).

## Créditos

La música viene de Jamendo a través de Openverse, con licencias Creative Commons; cada canción pertenece a su artista. Fuentes: Lora y DM Sans (SIL Open Font License).

Sonidos ambientales (detalle y licencias en la [guía de assets](docs/Sonora-guia-de-assets-iOS.md)):

- Lluvia: [Rain_Loop.wav](https://freesound.org/people/Snoopy20111/sounds/399072/) por Snoopy20111 (Freesound), CC0.
- Café: [café/coffee shop ambience](https://pixabay.com/es/sound-effects/pel%C3%ADculas-y-efectos-especiales-caf%C3%A9coffee-shop-ambience-medium-to-small-swedish-caf%C3%A9-180801/) por aldermanswe (Pixabay), Licencia de contenido de Pixabay.
- Bosque: [The voices of birds in the forest](https://pixabay.com/es/sound-effects/naturaleza-the-voices-of-birds-in-the-forest-%D0%B3%D0%BE%D0%BB%D0%BE%D1%81%D0%B0-%D0%BF%D1%82%D0%B8%D1%86-%D0%B2-%D0%BB%D0%B5%D1%81%D1%83-7715/) por SSPsurvival (Pixabay), Licencia de contenido de Pixabay.
- Viento: [Wind in Pine Trees, Soft Rustle, Slaley Forest](https://freesound.org/people/Hear_it_use_it/sounds/849627/) por Hear_it_use_it (Freesound), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
- Vinilo: [Old Vinyl Record Film Optical White Background Noise](https://freesound.org/people/TheSurfboardingGiraffe/sounds/719879/) por TheSurfboardingGiraffe (Freesound), CC0.

Los audios se recortaron, se nivelaron y se unieron en bucle para la app.

## Nota sobre los commits

Algunos commits se realizaron bajo el nombre de iOS Lab UPMX por el equipo donde se desarrolló el proyecto pero fueron realizados por Nadia Villegas.

## Asistencia de IA

El desarrollo de este proyecto empleó asistencia de IA para ajustes en la programación y en la implementación y el diseño de la UI:

- **Claude Opus 5.5** de Anthropic, en Claude Code.
- **Figma Make**, la herramienta de IA de Figma con la que se hizo el [prototipo](https://fir-author-95884995.figma.site/).
