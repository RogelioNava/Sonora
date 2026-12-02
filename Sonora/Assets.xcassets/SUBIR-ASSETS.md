# Cómo incorporar los assets de Sonora

Estas instrucciones son para subir el paquete `sonora-assets-subir.zip` a la rama `estructura-musica` del repo `RogelioNava/Sonora`. Primero se suben a una rama aparte y después se revisan con un Pull Request.

## Qué trae el paquete

| Contenido | Ruta en el repo |
| --- | --- |
| Paleta: 11 *Color Sets* con variante clara y nocturna | `Sonora/Assets.xcassets/Colores/` |
| Milo, la mascota, en PNG transparente de 450 px (@2x) y 675 px (@3x) | `Sonora/Assets.xcassets/Marca/marca_milo.imageset/` |
| Rincón Lo-Fi en JPEG de 1024 px (@2x) y 1536 px (@3x) | `Sonora/Assets.xcassets/Ilustraciones/ilustracion_rincon_lofi.imageset/` |
| Ícono de la app en 1024 × 1024 px, versión clara y nocturna | `Sonora/Assets.xcassets/AppIcon.appiconset/` |
| Fuentes Lora y DM Sans en pesos 400, 500, 600 y 700 (8 archivos) | `Sonora/Resources/Fuentes/` |
| Proyecto configurado para usar el ícono (`ASSETCATALOG_COMPILER_APPICON_NAME`) | `Sonora.xcodeproj/project.pbxproj` |
| Inventario actualizado con la fuente y las medidas de cada asset | `docs/Sonora-guia-de-assets-iOS.md` |

## Requisitos

- Una Mac con Xcode y el SDK de iOS 27.
- El repo clonado y tu nombre y correo de GitHub configurados en git. Compruébalos con `git config user.name` y `git config user.email`.
- Permiso de escritura en `RogelioNava/Sonora`. Si no lo tienes, pídele al dueño que te agregue en *Settings → Collaborators*.

## Pasos

### 1. Crea la rama

En la Terminal, entra en la carpeta que contiene `Sonora.xcodeproj`:

```bash
git fetch origin
git checkout estructura-musica
git pull
git checkout -b assets-paleta-fuentes
```

### 2. Copia los archivos

```bash
unzip -o ~/Downloads/sonora-assets-subir.zip -d .
git rm Sonora/Resources/Fuentes/.keep-fuentes
```

Si el zip se descargó en otra carpeta, cambia la ruta. El segundo comando borra el marcador vacío de la carpeta de fuentes, porque ya tiene archivos reales.

### 3. Registra las fuentes en Xcode

1. Abre `Sonora.xcodeproj`.
2. Selecciona el target **Sonora** y ve a la pestaña **Info**.
3. Agrega la clave **Fonts provided by application** con estos 8 elementos:
   - `Lora-Regular.ttf`
   - `Lora-Medium.ttf`
   - `Lora-SemiBold.ttf`
   - `Lora-Bold.ttf`
   - `DMSans-Regular.ttf`
   - `DMSans-Medium.ttf`
   - `DMSans-SemiBold.ttf`
   - `DMSans-Bold.ttf`

En el código, las fuentes se usan por su nombre PostScript, que es igual al nombre del archivo sin `.ttf`:

```swift
Text("Sonora").font(.custom("Lora-SemiBold", size: 34))
Text("Estudio tranquilo").font(.custom("DMSans-Regular", size: 15))
```

### 4. Verifica antes de subir

- [ ] Compila con ⌘B y que no haya errores.
- [ ] En `Assets.xcassets` aparecen `Colores`, `marca_milo`, `ilustracion_rincon_lofi` y `AppIcon` con sus imágenes.
- [ ] Al correr la app en el simulador, el ícono se ve en la pantalla de inicio de iOS.
- [ ] Las imágenes cargan desde el código:
  ```swift
  Image(.marcaMilo)
  Image(.ilustracionRinconLofi)
  Color("color_fondo_principal")
  ```
- [ ] Al cambiar el simulador a modo oscuro, los colores y el ícono cambian a su versión nocturna.

### 5. Haz el commit y súbelo

```bash
git add -A
git status        # revisa que la lista coincida con la tabla de arriba
git commit -m "Agrega paleta, fuentes, imágenes e ícono de la app"
git push -u origin assets-paleta-fuentes
```

### 6. Abre el Pull Request

En GitHub, abre un Pull Request de `assets-paleta-fuentes` hacia `estructura-musica`. Cuando alguien del equipo lo revise, se hace el merge.

## Notas

- **Milo:** el original del prototipo tenía fondo crema. Se recortó para que no aparezca un cuadro en modo nocturno.
- **Rincón Lo-Fi:** la imagen no está recortada. El encuadre de cada pantalla se hace en SwiftUI con `.scaledToFill()` y `.clipped()`.
- **Fuentes:** tienen licencia SIL Open Font License, que permite usarlas en la app. No modifiques los archivos de Lora, porque su licencia reserva el nombre «Lora».
- **Licencias:** según la guía, los textos de licencia se guardan fuera del repositorio, en la ubicación compartida de diseño.

## Pendiente

- **Audio:** faltan las 5 capas ambientales (Lluvia, Café, Bosque, Viento y Vinilo), las campanillas y las 5 pistas de música (`musica_01` a `musica_05`). Las rutas y los formatos están en `docs/ASSETS.md` y en la guía de assets.
