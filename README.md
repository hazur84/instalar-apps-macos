# instalar-apps-ventura

Script para dejar lista una Mac con **macOS Ventura (13)** recién instalado, sea **Intel o Apple Silicon**: te pregunta la arquitectura y qué apps quieres, y las instala de una sola corrida, sin compilar nada y con la última versión de cada una que todavía corre en Ventura.

## Uso

En la Terminal, con tu usuario (sin `sudo`) y con internet:

```bash
curl -fsSLO https://raw.githubusercontent.com/hazur84/instalar-apps-ventura/main/instalar_apps.sh
bash instalar_apps.sh
```

Primero pregunta dos cosas:

1. **Arquitectura:** Intel o Apple Silicon. Detecta la de tu Mac y la propone; con Enter la aceptas.
2. **Qué instalar:** un menú numerado con lo que falta ya marcado y las opcionales sin marcar. Escribe números o rangos para marcar o desmarcar (`1 4 7-10`), `t` para todas, `n` para ninguna, Enter para continuar o `q` para salir. Antes de empezar te enseña lo elegido y pide confirmación.

Otras formas de correrlo:

| Comando | Qué hace |
|---|---|
| `bash instalar_apps.sh lista` | Solo dice qué ya está y qué falta |
| `bash instalar_apps.sh todo` | Sin menú: instala todo menos las opcionales, para la arquitectura de la Mac |
| `bash instalar_apps.sh silicon` (o `intel`) | No pregunta la arquitectura; se combina con `todo` |

- Pide la contraseña de la Mac una vez; la Mac no se duerme mientras instala.
- Se puede volver a correr: salta lo instalado.
- Al final deja `Resultado-instalar-apps.txt` en el Escritorio, y el registro completo en `~/Library/Logs/instalar-apps-<fecha>.log`.
- Con todo marcado ocupa unos 45 GB libres; con menos apps, menos. La primera vez, Homebrew y las Command Line Tools tardan de 10 a 20 minutos.

No lo corras con `curl … | bash`: el script hace preguntas y necesita la Terminal.

## Intel o Apple Silicon

- Cada arquitectura usa su propio Homebrew (`/usr/local` en Intel, `/opt/homebrew` en Apple Silicon), que baja la versión que le toca.
- En una Mac Apple Silicon puedes elegir Intel: usa Rosetta 2 (si falta, lo instala y Apple te pide aceptar su licencia). Las apps universales abren en modo nativo de todos modos.
- En una Mac Intel no se puede elegir Apple Silicon.
- Las descargas directas y MacTeX son el mismo archivo para las dos. Si alguna app queda solo en versión Intel, el resumen final lo dice.

## Qué puede instalar

| Cómo | Apps |
|---|---|
| Homebrew (lo instala si falta) | Adobe Creative Cloud, Etcher, Brave, draw.io, Free Download Manager, FreeCAD, iStat Menus, Microsoft Edge, Word, Excel, PowerPoint, OmniGraffle, Proton Pass, Spotify, Sublime Text, Visual Studio Code, WhatsApp |
| Homebrew, opcionales | Google Chrome, Google Drive, Adobe Acrobat, Outlook, extFS |
| Descarga directa, con versión fija y SHA-256 | AppCleaner 3.6.8, Rectangle 1.100, LyX 2.5.2, OCAuxiliaryTools |
| CTAN, verificado con SHA-512 | MacTeX completo (~7 GB) |
| App Store, desde «Comprado» | Keynote, Pages, Numbers, iMovie, IP Scanner |

Por qué así:

- Homebrew ya no da soporte oficial a Ventura en Intel. Los casks siguen funcionando (con avisos), pero las fórmulas se compilarían; por eso el script solo usa casks.
- Homebrew escoge solo la variante para Ventura: Office queda en la 16.101, la última para macOS 13.
- AppCleaner 3.7 pide macOS 15 y Rectangle 2.0 pide macOS 14; en Ventura van versiones fijas. En un macOS más nuevo, el script usa sus casks.
- Homebrew retiró LyX y OCAuxiliaryTools no está en Homebrew.
- El cask de MacTeX arrastra Ghostscript, que en Ventura se compilaría por horas; por eso va directo de CTAN.
- Las versiones actuales de las apps de Apple piden macOS 26. El script abre la App Store en «Comprado»: das clic en la nube de cada una y aceptas «la última versión compatible». Solo funciona con apps que ya están en tu cuenta.

## Cambiar la lista

Las listas están al principio del script. Una app de Homebrew con `| opcional` al final sale sin marcar en el menú; con `#` al principio del renglón, no sale.

## Después de instalar

- Abre Word y entra con tu cuenta de Microsoft para activar Office; igual con Adobe Creative Cloud.
- Rectangle e iStat Menus piden permiso de Accesibilidad la primera vez.
- iStat Menus, OmniGraffle y Sublime Text piden su licencia.
- En LyX: Herramientas › Reconfigurar, para que encuentre MacTeX. Abre una Terminal nueva para usar los comandos de TeX.
