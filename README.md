# instalar-apps-macos

Dos scripts para dejar lista una Mac recién instalada. Cada uno pregunta app por app qué quieres y lo instala de una sola corrida.

| Script | Para |
|---|---|
| `ventura_intel.sh` | Mac **Intel** con macOS **Ventura (13)** |
| `tahoe_silicon.sh` | Mac **Apple Silicon** (M1 o posterior) con macOS **Tahoe (26)** |

## Uso

En la Terminal, con tu usuario (sin `sudo`) y con internet.

Ventura con Intel:

```bash
curl -fsSLO https://raw.githubusercontent.com/hazur84/instalar-apps-macos/main/ventura_intel.sh
bash ventura_intel.sh
```

Tahoe con Apple Silicon:

```bash
curl -fsSLO https://raw.githubusercontent.com/hazur84/instalar-apps-macos/main/tahoe_silicon.sh
bash tahoe_silicon.sh
```

- Antes de instalar, elige qué quieres. Nada viene marcado:
  1. En cada sección, pulsa Enter para ir una por una, `t` para todas o `n` para ninguna.
  2. En cada app, escribe `s` para sí o solo Enter para no. Con `x` saltas el resto de la sección y con `q` sales.
  3. Al final revisas la lista completa, cambias lo que quieras con sus números (`1 4 7-10`) y confirmas.
- `bash <script> lista` solo dice qué ya está y qué falta. `bash <script> todo` instala sin menú todo menos las opcionales.
- Se puede volver a correr: salta lo instalado.
- Al final deja `Resultado-instalar-apps.txt` en el Escritorio y la bitácora en `~/Library/Logs/`.
- Si la Mac no es del tipo del script, se detiene y dice cuál usar.
- No los corras con `curl … | bash`: hacen preguntas y necesitan la Terminal.

## Límites de Ventura con Intel

| App | Qué pasa en Ventura |
|---|---|
| Word, Excel, PowerPoint, Outlook | Se quedan en la 16.101; las posteriores piden un macOS más nuevo |
| OmniGraffle | 7.25.3 |
| AppCleaner, Rectangle | Versiones fijas 3.6.8 y 1.100 |
| OneNote, Teams, OneDrive, ProtonVPN, Loopback, Muse | No se incluyen: piden macOS 14 o 15 |
| Keynote, Pages, Numbers, iMovie | La App Store ofrece «la última versión compatible» |

Homebrew ya no da soporte oficial a Ventura en Intel. Las apps se siguen instalando, con avisos, pero sus fórmulas se compilarían por horas. Por eso las herramientas de Terminal van en Ventura con [pixi](https://pixi.sh), que baja binarios para Intel de conda-forge, o con el binario oficial (cloudflared, llmfit y Basecamp CLI). En Tahoe van con Homebrew.

Diferencias de las herramientas en Ventura: PHP es 8.5 en lugar de 8.4, y qmd y OpenClaw no entran en el modo `todo`.

## Qué instala

- **Homebrew** (lo instala si falta): la mayoría de las apps, en la versión que corresponde a cada Mac.
- **Descarga directa**, con versión fija y SHA-256: LyX; en Ventura, además AppCleaner, Rectangle y OCAuxiliaryTools.
- **MacTeX** completo (~7 GB), de CTAN, verificado con SHA-512.
- **Herramientas de Terminal:** cloudflared, ExifTool, FFmpeg, GitHub CLI, ImageMagick, llmfit, MySQL, Node.js, Pandoc, PHP, pipx, Poppler, Python 3.11 y 3.12, qpdf, 7-Zip, Tesseract, uv, wget, whisper.cpp, yt-dlp, Claude Code, Basecamp CLI, clasp, Gemini CLI, qmd, OpenClaw y osxphotos.
- **App Store:** el script la abre en «Comprado» y das clic en la nube de cada app. Solo funciona con las que ya están en tu cuenta.
- **A mano:** FileZilla, onefacture, el escáner de Canon y, en Tahoe, Muse no se pueden automatizar; el script abre su página al final.
- **Desde Creative Cloud:** Photoshop, Illustrator, InDesign, Premiere, Media Encoder y Dreamweaver.

## Office 2021 en Tahoe

El script instala la versión más reciente. Con licencia de pago único, las versiones 16.114.1 y 16.114.2 (octubre de 2026) dejaron Office en solo lectura, y no está comprobado que las posteriores lo corrijan. Si te pasa, instala la 16.114 y apaga las actualizaciones automáticas.

## Cambiar las listas

Las listas están en `partes/ventura-intel.sh` y `partes/tahoe-silicon.sh`; lo demás, en `partes/comun.sh`. Después de cambiar algo, corre `bash armar.sh` para volver a generar los dos scripts. `| opcional` al final del renglón la deja fuera del modo `todo`; `#` al principio la quita del menú.
