# Assets de Sonora: formatos y uso

Guía práctica para agregar y usar imágenes, colores, audio, fuentes y GIF. El inventario completo, las licencias y la lista de verificación están en [Sonora-guia-de-assets-iOS.md](Sonora-guia-de-assets-iOS.md).

## Cómo funciona

Cada asset tiene un **ID** único que es, a la vez:

1. el nombre del archivo o del set en Xcode,
2. su entrada en `Sonora/Models/Asset.swift`, y
3. su fila en el inventario de la guía.

El registro indica dónde vive cada asset:

| Origen | Para qué | Ejemplo |
| --- | --- | --- |
| `.catalog` | Imágenes y colores en `Assets.xcassets` | `Asset.milo` |
| `.bundle(ext:)` | Archivos en `Resources/`: audio, fuentes, GIF | `Asset.chimes` |
| `.remote(api, id:)` | Recursos servidos por Jamendo o Magnific; solo se guarda el ID del proveedor | `.remote(.jamendo, id: "123456")` |

Para cambiar un asset de local a API, o al revés, basta con cambiar su línea en `Asset.swift`; las pantallas no se tocan.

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
Image(Asset.milo.id)
    .resizable()
    .scaledToFit()
    .accessibilityLabel("Milo, la mascota de Sonora")

// Color del catálogo
Color("color_fondo_principal")

// Fuente
Text("Sonora").font(.custom("Lora-SemiBold", size: 34)) // nombre PostScript: confírmalo en el Catálogo Tipográfico de la Mac

// Archivo empaquetado: devuelve nil si aún no se entregó
if let url = Asset.chimes.bundleURL { /* reproducir */ }

// Música: se reproduce por streaming desde track.audioURL (Openverse)

// Capas ambientales, en orden: Lluvia, Café, Bosque, Viento, Vinilo
for layer in Asset.ambientLayers { print(layer.id, layer.bundleURL != nil) }
```

**GIF:** `Image` de SwiftUI solo muestra el primer cuadro. Para animarlo hace falta un componente de reproducción, todavía no implementado. Mientras tanto, las animaciones del diseño (disco girando, lluvia, indicador de carga) se hacen con SwiftUI.

## Agregar un asset, paso a paso

1. **Licencia.** Confirma autoría y permiso de uso, y regístralos en la fila del inventario de la guía.
2. **Nombre.** Usa el ID del inventario. Si el asset es nuevo, agrega su fila a la guía.
3. **Archivo.** Colócalo en su carpeta según la tabla de formatos. En el catálogo, crea el set desde Xcode, con *Provides Namespace* desactivado en el grupo.
4. **Registro.** Si es nuevo, agrega una línea en `Models/Asset.swift`:
   ```swift
   static let lluviaAnimada = Asset(id: "animacion_lluvia", source: .bundle(ext: "gif"))
   ```
5. **Limpieza.** Borra el archivo `.keep-…` de la carpeta cuando llegue su primer asset real.
6. **Verificación.** Compila. Comprueba que la imagen aparece o que `bundleURL` no es `nil`, y revisa el modo nocturno.

## Assets de API (Jamendo, Magnific)

- La app guarda solo el ID del proveedor. La clave de acceso vive en un servidor propio o en el script de descarga, nunca en la app ni en el repositorio.
- **Jamendo:** solo streaming y solo para uso no comercial. No se puede guardar el contenido ni ofrecerlo sin conexión. Hay que acreditar al artista y a Jamendo, con enlace a cada pista.
- **Magnific:** se descarga durante el desarrollo y se empaqueta como archivo local, con su licencia guardada. Las licencias gratuitas exigen atribución.
- Todo crédito obligatorio aparece en la pantalla **Acerca de Sonora**.
