# Assets de Sonora: formatos y uso

Guía práctica para agregar y usar imágenes, colores, audio, fuentes y GIF. El inventario completo, las licencias y la lista de verificación están en [Sonora-guia-de-assets-iOS.md](Sonora-guia-de-assets-iOS.md).

## Cómo funciona

Cada asset tiene un **ID** único que es, a la vez:

1. el nombre del archivo o del set en Xcode, y
2. su fila en el inventario de la guía.

Cómo se usa cada tipo en el código:

| Tipo | Dónde vive | Cómo se usa |
| --- | --- | --- |
| Imágenes y colores | `Assets.xcassets` | Directo, con los símbolos que genera Xcode: `Image(.marcaMilo)`, `Color(.colorSalvia)` (o los nombres cortos de `Theme.swift`, como `Color.salvia`) |
| Audio empaquetado | `Resources/Audio/` | Con `Asset` (`Models/Asset.swift`): `Asset.chimes.bundleURL`. Las capas ambientales arman su `Asset` desde su `id` en `sonora.json` |
| Música | Openverse (catálogo de Jamendo) | Por streaming desde `track.audioURL`; no hay archivo en el repositorio |

## Reglas de nombres

- Minúsculas, palabras separadas por guion bajo, sin acentos ni espacios: `ambiente_cafe`, no `Ambiente Café`.
- Prefijo por tipo: `marca_`, `ilustracion_`, `color_`, `musica_`, `ambiente_`, `aviso_`, `animacion_`.
- Los archivos de `Resources/` deben tener nombres únicos en todas sus carpetas: Xcode los copia juntos a la raíz de la app.

## Formatos por tipo

| Tipo | Carpeta | Formato | Especificación |
| --- | --- | --- | --- |
| Marca (Milo) | `Assets.xcassets/Marca/<id>.imageset` | PNG con transparencia | Versiones @2x y @3x. Medir el mayor tamaño de uso en puntos y multiplicar: 225 pt → 450 px @2x y 675 px @3x. |
| Ilustración | `Assets.xcassets/Ilustraciones/<id>.imageset` | JPEG sRGB | Igual que Marca. JPEG porque no necesita transparencia y pesa menos que PNG. |
| Arte vectorial | `Assets.xcassets/<grupo>/<id>.imageset` | PDF de una página | *Single Scale*; activar *Preserve Vector Data* si se escala. |
| Color | `Assets.xcassets/Colores/<id>.colorset` | Color Set | Variantes *Any* (claro) y *Dark* (nocturno). Valores en la paleta de la guía. |
| Ícono de app | `Assets.xcassets/AppIcon.appiconset` | PNG | 1024 × 1024 px, sin transparencia. Aún no configurado en el proyecto. |
| Música | — | Streaming | No va en el repositorio: viene de Openverse (catálogo de Jamendo) y se reproduce desde la URL de cada canción. |
| Capa ambiental | `Resources/Audio/Ambiente/` | M4A (AAC) | Bucle sin corte en la unión. Si AAC deja un hueco audible, usar WAV y cambiar la extensión en `Asset.swift`. |
| Aviso | `Resources/Audio/Avisos/` | M4A (AAC) | Sonido corto; suena una vez. |
| Fuente | `Resources/Fuentes/` | TTF u OTF | Lora (títulos) y DM Sans (texto). Registrar cada archivo en la pestaña **Info** del target, clave *Fonts provided by application*. |
| GIF | `Resources/Animaciones/` | GIF | `animacion_<nombre>.gif`. Ver la nota sobre GIF más abajo. |

Conservar los originales (editables, WAV maestros, licencias) en la ubicación compartida de diseño, no en el repositorio.

## Cómo usarlos en el código

```swift
// Imagen del catálogo
Image(.marcaMilo)
    .resizable()
    .scaledToFit()
    .accessibilityLabel("Milo, la mascota de Sonora")

// Color del catálogo
Color.fondo   // definido en Theme.swift a partir de Color(.colorFondoPrincipal)

// Fuente
Text("Sonora").font(.custom("Lora-SemiBold", size: 34)) // nombre PostScript: confírmalo en el Catálogo Tipográfico de la Mac

// Archivo empaquetado: devuelve nil si aún no se entregó
if let url = Asset.chimes.bundleURL { /* reproducir */ }

// Música: se reproduce por streaming desde track.audioURL (Openverse)

// Capa ambiental: su archivo se llama igual que su id en sonora.json
let lluvia = Asset(id: "ambiente_lluvia", ext: "m4a").bundleURL
```

**GIF:** `Image` de SwiftUI solo muestra el primer cuadro. Para animarlo hace falta un componente de reproducción, todavía no implementado. Mientras tanto, las animaciones del diseño (disco girando, lluvia, indicador de carga) se hacen con SwiftUI.

## Agregar un asset, paso a paso

1. **Licencia.** Confirma autoría y permiso de uso, y regístralos en la fila del inventario de la guía.
2. **Nombre.** Usa el ID del inventario. Si el asset es nuevo, agrega su fila a la guía.
3. **Archivo.** Colócalo en su carpeta según la tabla de formatos. En el catálogo, crea el set desde Xcode, con *Provides Namespace* desactivado en el grupo.
4. **Registro.** Las imágenes y los colores no necesitan registro. Un audio nuevo que se use desde el código lleva una línea en `Models/Asset.swift`:
   ```swift
   static let campanaNueva = Asset(id: "aviso_campana", ext: "m4a")
   ```
5. **Carpeta.** Si la carpeta de su tipo no existe (por ejemplo `Resources/Animaciones/`), créala dentro de `Sonora/`.
6. **Verificación.** Compila. Comprueba que la imagen aparece o que `bundleURL` no es `nil`, y revisa el modo nocturno.

## Música de la API (Openverse / Jamendo)

- La app guarda solo los datos de cada canción (título, artista, duración y URLs), nunca el audio. Openverse no necesita clave.
- **Jamendo:** solo streaming y solo para uso no comercial. No se puede guardar el contenido ni ofrecerlo sin conexión. Hay que acreditar al artista y a Jamendo.
- Todo crédito obligatorio aparece en la pantalla **Acerca de Sonora**.
