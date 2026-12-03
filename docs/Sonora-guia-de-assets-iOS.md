# Sonora · Guía de assets para la demo iOS

**Versión 2 · 1 de diciembre de 2026** · Sustituye a la versión del 30 de noviembre de 2026.

Proyecto `Sonora.xcodeproj` · target `Sonora` · SwiftUI · iOS 26.2 mínimo.

1. Abre el catálogo existente en Xcode y usa las rutas de esta guía.
2. Define el origen de cada recurso con la sección 2 y completa el inventario con los originales o las exportaciones aprobadas. La [demo publicada](https://fir-author-95884995.figma.site/) sirve para comparar composición, nombres y recortes. El [prototipo de Figma Make](https://www.figma.com/make/ZsRG4GXhX3ACK9r2wArWVV/Dise%C3%B1a-la-app-Sonora?t=20pT7ho8wILaZWs8-1) es la referencia de contenido: de él salen las pistas, la paleta, las tipografías y las plantillas de ejemplo.
3. Importa los archivos aprobados y comprueba el catálogo y el paquete. La coincidencia con la demo se confirma con las exportaciones aprobadas y su revisión registrada.

## 1. Estructura en Xcode

Rutas desde la carpeta que contiene `Sonora.xcodeproj`. Conserva `AccentColor.colorset` en el catálogo existente y crea cada grupo o carpeta al incorporar su primer recurso. En los grupos del catálogo, deja desactivado **Provides Namespace** para que SwiftUI encuentre los assets por su ID.

```text
Sonora/
├── Assets.xcassets/
│   ├── AccentColor.colorset/        # Existente
│   ├── AppIcon.appiconset/          # Falta en el proyecto
│   ├── Marca/
│   ├── Ilustraciones/
│   └── Colores/
└── Resources/
    ├── Audio/
    │   ├── Musica/                  # Solo si la música se empaqueta
    │   ├── Ambiente/
    │   └── Avisos/
    ├── Fuentes/
    └── Animaciones/                 # GIF
```

La carpeta `Sonora/` está sincronizada con el target. Copia las entregas a las rutas indicadas y comprueba que aparezcan en Xcode. Conserva los editables, maestros de audio y licencias en la ubicación compartida de diseño y audio. En el repositorio guarda solo las entregas que utiliza la app. Nunca guardes claves de API en el repositorio ni en la app.

**No requieren asset.** Se dibujan o animan en SwiftUI, como en el prototipo: los cuatro discos de vinilo (Medianoche, Salvia, Durazno, Cielo), los cuatro tintes del cuarto (Atardecer, Lluvia, Noche, Mañana), la lluvia animada sobre la escena, el giro del disco, el indicador de carga, las notas musicales y las hojas decorativas. Los iconos de controles usan SF Symbols. Los GIF van en `Resources/Animaciones/` con el formato de [ASSETS.md](ASSETS.md).

## 2. Origen de los assets

| Fuente | Qué ofrece | Condiciones que afectan a Sonora | Uso en Sonora |
| --- | --- | --- | --- |
| [RuneLite · `AmbientSoundEffect`](https://static.runelite.net/runelite-api/apidocs/net/runelite/api/AmbientSoundEffect.html) | Interfaz Java del cliente RuneLite. Solo expone IDs internos de efectos y el plano del mapa. | No entrega archivos de audio. | **Descartada.** No sirve como fuente. |
| [Jamendo API v3.0](https://developer.jamendo.com/v3.0) | Catálogo de música con licencia Creative Commons por pista. | [Términos](https://devportal.jamendo.com/api_terms_of_use): gratis solo para uso no comercial. Anuncios o cualquier ingreso cuentan como uso comercial, que requiere cotizar con licensing@jamendo.com. La app no puede estar diseñada para guardar contenido ni ofrecerlo sin conexión. Hay que acreditar al artista y a Jamendo, con enlace a la página de cada pista, y respetar la licencia CC de cada una. | Música **solo en streaming** y solo si la demo es no comercial. No se empaqueta. |
| [Magnific API](https://docs.magnific.com/api-reference/music/search-music) | Música (`GET /v1/music`, con `file_url` y `download_url`) y efectos de sonido (`GET /v1/sound-effects` y `/download`, con categoría de ambiente). También imágenes, iconos y video. | Cada descarga trae una licencia según el plan. Uso comercial permitido; las licencias gratuitas exigen atribución. No se puede usar para logos ni identidad de marca. En apps, un recurso no puede ser un elemento independiente con el que el usuario interactúa directamente; debe ser parte de una composición mayor. El acceso por API requiere plan de pago. | Candidata para **capas ambientales, campanillas y música empaquetada**. Antes de empaquetar, confirma por escrito con Magnific que las capas que el usuario mezcla y activa están cubiertas. |
| Arte propio del prototipo | Milo y Rincón Lo-Fi (`sonora-frog.png`, `sonora-room.png`). | Son identidad de la app: no pueden sustituirse por imágenes de Magnific, que prohíbe su uso como marca. | Confirmar autoría y permiso de uso comercial de ambas imágenes. |

**Reglas para las descargas por API**

- Descarga en desarrollo con un script local que lea la clave de una variable de entorno. Para música en streaming, la app consulta un servidor propio que guarda la clave; nunca la incluyas en el paquete.
- Guarda junto al maestro la licencia o certificado de cada archivo descargado y enlázalo en su fila del inventario.
- Cada recurso con atribución obligatoria aparece en **Acerca de Sonora**, con autor, fuente y enlace.

## 3. Inventario de entrega

Los IDs de esta tabla son los que usa la app. Los IDs de música son neutros para que cambiar la pista no obligue a cambiar el código: el título y el artista viven en los datos de la app. Al aprobar cada entrega, sustituye **Pendiente** por el enlace al original o a la exportación aprobada, la revisión, la autoría, la fuente (sección 2) y el permiso de uso. Completa en la misma fila las medidas, el recorte o la duración real y el formato final. Las duraciones del prototipo sirven como referencia.

| Recurso y uso | Destino desde `Sonora/` | Especificación de entrega | Fuente, revisión y permiso |
| --- | --- | --- | --- |
| Ícono de la app | `Assets.xcassets/AppIcon.appiconset` | PNG de 1024 × 1024 px sin transparencia, versión clara y nocturna. Corchea formada por una planta: cabeza y bandera son hojas, la plica es el tallo. Configurado en el target con `ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon`. | Arte propio dibujado en SVG el 1 dic 2026 con la paleta de Sonora. Editables: `icono-sonora-claro.svg` e `icono-sonora-nocturno.svg`, en la ubicación compartida de diseño. |
| Milo · Bienvenida, Inicio, Ajustes, Acerca de, Mi cuenta y biblioteca vacía | `Assets.xcassets/Marca/marca_milo.imageset` | El original del prototipo mide 1024 × 1024 px y tiene fondo crema opaco, que se verá como un cuadro en modo nocturno. Entregar PNG con transparencia. Mayor uso: 225 pt en Inicio, que equivale a 675 px a 3×; el original alcanza. Las pantallas recortan con esquinas distintas: el recorte va en SwiftUI, no en el archivo. | Fuente: `public/sonora-frog.png` del prototipo de Figma Make, extraído el 1 dic 2026. Fondo crema recortado automáticamente (GrabCut y limpieza de borde) y entregado como PNG RGBA sRGB: 450 px a 2× y 675 px a 3×, cuadrado completo. **Autoría y permiso de uso comercial: pendiente de confirmar.** |
| Rincón Lo-Fi · Reproductor y selector de cuarto | `Assets.xcassets/Ilustraciones/ilustracion_rincon_lofi.imageset` | JPEG sRGB. El original mide 1536 × 1024 px en PNG de 3.5 MB; convertir a JPEG. Mayor uso: ancho completo × 315 pt, unos 1320 × 945 px a 3×; el original alcanza. Los cuatro cuartos son esta misma imagen con tinte. | Fuente: `public/sonora-room.png` del prototipo de Figma Make, extraído el 1 dic 2026. JPEG sRGB con calidad 85, sin recorte: 1024 × 683 px a 2× (232 KB) y 1536 × 1024 px a 3× (486 KB). El recorte se hace en SwiftUI. **Autoría y permiso de uso comercial: pendiente de confirmar.** |
| Pista 1 · Lo-fi Beats (3:18) | `Resources/Audio/Musica/musica_01.m4a` | M4A/AAC si se empaqueta. Si viene de Jamendo, es streaming y no lleva archivo: registrar el ID de la pista en Jamendo. Confirmar el comportamiento al terminar. | Pendiente |
| Pista 2 · Dreaming (3:12) | `Resources/Audio/Musica/musica_02.m4a` | Igual que la pista 1. | Pendiente |
| Pista 3 · After Hours (3:44) | `Resources/Audio/Musica/musica_03.m4a` | Igual que la pista 1. | Pendiente |
| Pista 4 · Willow & Rain (3:58) | `Resources/Audio/Musica/musica_04.m4a` | Igual que la pista 1. | Pendiente |
| Pista 5 · Sunday Letters (4:12) | `Resources/Audio/Musica/musica_05.m4a` | Igual que la pista 1. | Pendiente |
| Lluvia · Capa ambiental | `Resources/Audio/Ambiente/ambiente_lluvia.m4a` | Bucle de 5:14, AAC 128 kbps estéreo. Nivelado a −19 dB RMS con limitador suave (la música de Jamendo ronda −17 dB) y unión con fundido de 2 s. | [Rain_Loop.wav](https://freesound.org/people/Snoopy20111/sounds/399072/) por Snoopy20111, Freesound. **CC0**: sin crédito obligatorio. Recortado y convertido el 2 dic 2026. |
| Café · Capa ambiental | `Resources/Audio/Ambiente/ambiente_cafe.m4a` | Bucle de 3:00 (tramo desde 4:11 del original), AAC 128 kbps estéreo. Nivelado a −20 dB RMS con limitador suave (la música de Jamendo ronda −17 dB), unión con fundido de 2 s. | [café/coffee shop ambience](https://pixabay.com/es/sound-effects/pel%C3%ADculas-y-efectos-especiales-caf%C3%A9coffee-shop-ambience-medium-to-small-swedish-caf%C3%A9-180801/) por aldermanswe, Pixabay. **Licencia de contenido de Pixabay**: uso gratuito sin crédito obligatorio; no se distribuye como archivo suelto. |
| Bosque · Capa ambiental | `Resources/Audio/Ambiente/ambiente_bosque.m4a` | Bucle de 2:09, AAC 128 kbps estéreo. Solo pájaros. Nivelado a −21 dB RMS con limitador suave (la música de Jamendo ronda −17 dB), unión con fundido de 2 s. | [The voices of birds in the forest](https://pixabay.com/es/sound-effects/naturaleza-the-voices-of-birds-in-the-forest-%D0%B3%D0%BE%D0%BB%D0%BE%D1%81%D0%B0-%D0%BF%D1%82%D0%B8%D1%86-%D0%B2-%D0%BB%D0%B5%D1%81%D1%83-7715/) por SSPsurvival, Pixabay. **Licencia de contenido de Pixabay**: uso gratuito sin crédito obligatorio; no se distribuye como archivo suelto. |
| Viento · Capa ambiental | `Resources/Audio/Ambiente/ambiente_viento.m4a` | Bucle de 3:00 (tramo desde 11:09 del original), AAC 128 kbps estéreo. Nivelado a −20 dB RMS con limitador suave (la música de Jamendo ronda −17 dB), unión con fundido de 3 s. | [Wind in Pine Trees, Soft Rustle, Slaley Forest](https://freesound.org/people/Hear_it_use_it/sounds/849627/) por Hear_it_use_it, Freesound. **CC BY 4.0: requiere crédito**, que aparece en Acerca de Sonora y en el README. |
| Vinilo · Capa ambiental | `Resources/Audio/Ambiente/ambiente_vinilo.m4a` | Bucle de 1:30 (tramo desde 0:39 del original), AAC 96 kbps mono. Nivelado a −26 dB RMS con limitador suave (la música de Jamendo ronda −17 dB), unión con fundido de 1 s. | [Old Vinyl Record Film Optical White Background Noise](https://freesound.org/people/TheSurfboardingGiraffe/sounds/719879/) por TheSurfboardingGiraffe, Freesound. **CC0**: sin crédito obligatorio. |
| Campanillas · Alarma suave | `Resources/Audio/Avisos/aviso_campanillas.m4a` | 6 s, AAC 128 kbps estéreo, pico −9 dB. Seis golpes suaves y cálidos de campana de viento (pentatónica de Mi mayor, registro medio) que se van espaciando. Suena al terminar la sesión y en cada cambio entre enfoque y descanso, si la alarma está activada. | **Arte propio**: sintetizado con un script de Swift (parciales de tubo metálico 1 : 2.76 : 5.40 : 8.93) el 2 dic 2026. Sin licencias de terceros. |
| Lora · Títulos | `Resources/Fuentes/Lora-{Regular,SemiBold}.ttf` (Medium y Bold se quitaron porque la app no los usa) | Pesos 400 a 700. Versión 3.021, archivos estáticos oficiales sin modificar. Nombres PostScript: `Lora-Regular`, `Lora-Medium`, `Lora-SemiBold`, `Lora-Bold`. | [cyrealtype/Lora-Cyrillic `fonts/ttf`](https://github.com/cyrealtype/Lora-Cyrillic/tree/2d53b449b60e185b39f671b44fded83e0910ad30/fonts/ttf) @ `2d53b44` · Cyreal · SIL OFL 1.1, uso comercial permitido; nombre reservado «Lora», no modificar los archivos. |
| DM Sans · Texto | `Resources/Fuentes/DMSans-{Regular,Medium,SemiBold}.ttf` (Bold se quitó porque la app no lo usa) | Pesos 400 a 700, tamaño óptico 14. Instancias estáticas generadas con fontTools desde la fuente variable. Nombres PostScript: `DMSans-Regular`, `DMSans-Medium`, `DMSans-SemiBold`, `DMSans-Bold`. | [google/fonts `ofl/dmsans`](https://github.com/google/fonts/tree/38f49ace70adb7c6cfa5953562eba3fd59a01cb7/ofl/dmsans) @ `38f49ac` · Colophon Foundry · SIL OFL 1.1, uso comercial permitido; sin nombre reservado. |

Las cinco pistas son las que usan las plantillas de ejemplo y las playlists listas del prototipo («Noche estrellada», por ejemplo, usa Dreaming y After Hours). Si la demo se queda con menos pistas, ajusta esos datos en la app.

«Mañana tranquila» menciona Pájaros y las pantallas de mezcla ofrecen cinco capas. Confirma si esa referencia corresponde a Bosque. Si se aprueba una capa independiente, añade su fila.

**Paleta** (un *Color Set* por función, con variantes *Any/Dark*, tomada del prototipo):

| Color Set | Claro | Nocturno | Uso |
| --- | --- | --- | --- |
| `color_fondo_principal` | `#FCE9D8` | `#292D28` | Fondo de pantallas |
| `color_tarjeta` | `#FFF7EE` al 62 % | `#373B35` | Tarjetas, filas de sonido, grupos de ajustes |
| `color_texto_principal` | `#5F4337` | `#F7EFDF` | Texto |
| `color_texto_secundario` | `#89796E` | `#BFB5A5` | Subtítulos y ayudas |
| `color_marca` | `#684536` | `#B7CDB0` | Logo y títulos |
| `color_accion` | `#849576` | `#849576` | Botones principales, interruptores y selección |
| `color_salvia` | `#B7CDB0` | `#B7CDB0` | Propósito Estudio |
| `color_durazno` | `#F2CCA6` | `#F2CCA6` | Propósito Descanso |
| `color_cielo` | `#B8D8E5` | `#B8D8E5` | Propósito Sueño |
| `color_amarillo` | `#F1F4A5` | `#F1F4A5` | Temporizador y crear ambiente |
| `color_arena` | `#D5D0B7` | `#D5D0B7` | Fondos de controles |

Los 11 *Color Sets* ya están en `Assets.xcassets/Colores/` con estos valores en sRGB.

Ajustes controla un tema nocturno propio: conecta esa selección al tema de la app. Con las variantes *Any/Dark*, aplícala con `.preferredColorScheme`.

## 4. Exportar e importar

- **Imágenes.** Exporta el nodo autorizado de Figma Design o usa el original aprobado. Parte del mayor tamaño de uso en puntos. Por ejemplo, 200 pt de ancho corresponden a 400 px a 2× y 600 px a 3×. Revisa los bordes de Milo y el punto focal de la escena. Mantén textos, botones e indicadores como vistas SwiftUI. Crea un *Image Set* por ID y coloca cada raster en su escala. El proyecto genera símbolos de assets: después de importar Milo, usa `Image(.marcaMilo)` o `Image("marca_milo")`. [Exportación de Figma](https://help.figma.com/hc/en-us/articles/13402894554519-Export-formats-and-settings-for-static-designs) · [Imágenes en Xcode](https://developer.apple.com/documentation/xcode/adding-images-to-your-xcode-project)
- **Color, texto e iconos.** Usa los *Color Sets* de la paleta. Mantén los títulos como texto adaptable y usa SF Symbols para los controles. Registra en `UIAppFonts` la ruta de cada archivo de fuente en el paquete y usa su nombre PostScript en SwiftUI. Algunos estilos del prototipo piden Fraunces, que nunca se carga y se ve con otra fuente; usa Lora en su lugar. [SF Symbols](https://developer.apple.com/design/human-interface-guidelines/sf-symbols) · [Fuentes en SwiftUI](https://developer.apple.com/documentation/swiftui/applying-custom-fonts-to-text)
- **Audio.** Conserva los maestros WAV. Entrega los bucles en M4A/AAC y escucha cada unión. Si un bucle presenta un corte en AAC, prueba el WAV aprobado, cambia la extensión en su fila y conserva el ID. Las tres carpetas de audio del árbol colocaron sus archivos de prueba en la raíz de `Sonora.app`. Carga por ID y extensión registrada, por ejemplo `Bundle.main.url(forResource: "ambiente_lluvia", withExtension: "m4a")`. Usa nombres únicos en las tres carpetas. [Localización de recursos en el paquete](https://developer.apple.com/documentation/foundation/bundle/url(forresource:withextension:subdirectory:))

## 5. Verificar la entrega

**Al incorporar assets**

- [ ] Todas las filas de la entrega tienen fuente accesible, revisión, permiso de uso y especificación completa. Las exportaciones corresponden a esas revisiones.
- [ ] Cada archivo descargado por API tiene su licencia guardada, y cada recurso con atribución obligatoria figura en Acerca de Sonora.
- [ ] Ninguna clave de API aparece en el repositorio ni en `Sonora.app`.
- [ ] Compila el target `Sonora`. Comprueba los IDs de los *Image Sets* y *Color Sets* y abre el paquete `Sonora.app` desde el producto compilado para comprobar que cada audio empaquetado está en la raíz con el nombre y la extensión del inventario.
- [ ] Abre las imágenes y escucha los archivos entregados. Compara los recortes con la referencia aprobada y revisa duración, niveles y continuidad de los bucles.

**Al implementar el reproductor y las pantallas de Sonora**

La app actual abre Explorar y Favoritos. Estas comprobaciones requieren las pantallas de Sonora y el reproductor.

- [ ] En un iPhone compacto y uno grande, revisa recorte, nitidez, modo nocturno y VoiceOver. Describe las imágenes informativas y oculta los adornos redundantes al lector de pantalla.
- [ ] Prueba sin conexión varias vueltas de cada bucle, volúmenes, mezcla sin saturación, temporizador y un solo aviso si la alarma está activada. Si falta una capa, las demás siguen disponibles y la interfaz indica cuál falta. Si la música va en streaming, comprueba que sin conexión la app lo indique y que las capas ambientales sigan sonando.
