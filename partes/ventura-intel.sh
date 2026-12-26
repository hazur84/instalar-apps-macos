#!/bin/bash
# =============================================================================
#  ventura_intel.sh — instala las apps que elijas en una Mac Intel con
#  macOS Ventura (13). Corre con el bash 3.2 de macOS.
#
#  Córrelo en Terminal con TU usuario (NO con sudo) y conectado a internet:
#     bash ventura_intel.sh          pregunta app por app qué instalar
#     bash ventura_intel.sh lista    solo dice qué ya está y qué falta
#     bash ventura_intel.sh todo     sin menú: todo menos las opcionales
#
#  Archivo generado con armar.sh: los cambios se hacen en partes/.
# =============================================================================
ARCHIVO=ventura_intel.sh
ARQ=x86_64
MACOS=13
MACOS_NOMBRE="Ventura"

# Límites de Ventura: salen al elegir y con «lista».
NOTAS='Límites de Ventura:
  - Word, Excel, PowerPoint y Outlook se quedan en la 16.101, no en la última.
  - OmniGraffle 7.25.3, AppCleaner 3.6.8 y Rectangle 1.100: las últimas que corren.
  - No salen porque piden macOS 14 o 15: OneNote, Teams, OneDrive, ProtonVPN,
    Loopback y Muse.
  - Las apps de Apple se bajan en su última versión compatible.
  - PHP es 8.5 en lugar de 8.4.'

# 1) Apps:   nombre en el catálogo de Homebrew | nombre en Aplicaciones | opcional
#    Homebrew ya no se instala en Mac Intel (sept-2026), así que no se usa: el
#    script lee su catálogo público (formulae.brew.sh), que da la versión para
#    Ventura Intel (Office 16.101), y la descarga del sitio de cada fabricante.
#    Las opcionales no entran en el modo «todo»; con # al principio, no salen.
#    No van aquí, porque piden macOS 14 o 15: Loopback, OneNote, Teams,
#    OneDrive, ProtonVPN y Muse.
CASKS='
adobe-acrobat-pro     | Adobe Acrobat DC
adobe-creative-cloud  | Adobe Creative Cloud
basecamp              | Basecamp
brave-browser         | Brave Browser
claude                | Claude
drawio                | draw.io
es-de                 | ES-DE
etcher                | Etcher
firefox               | Firefox
free-download-manager | Free Download Manager
freecad               | FreeCAD
gimp                  | GIMP
google-drive          | Google Drive
inkscape              | Inkscape
istat-menus           | iStat Menus
kicad                 | KiCad
libreoffice           | LibreOffice
microsoft-edge        | Microsoft Edge
microsoft-excel       | Microsoft Excel
microsoft-outlook     | Microsoft Outlook
microsoft-powerpoint  | Microsoft PowerPoint
microsoft-word        | Microsoft Word
obsidian              | Obsidian
omnigraffle           | OmniGraffle
proton-pass           | Proton Pass
retroarch-metal       | RetroArch
spotify               | Spotify
sublime-text          | Sublime Text
telegram              | Telegram
the-unarchiver        | The Unarchiver
visual-studio-code    | Visual Studio Code
vlc                   | VLC
whatsapp              | WhatsApp
zoom                  | zoom.us
google-chrome         | Google Chrome | opcional
paragon-extfs         | extFS for Mac | opcional
'

# 2) Descarga directa con versión fija:   nombre | tipo | url | sha256
#    AppCleaner 3.7 pide macOS 15 y Rectangle 2.0 pide macOS 14; aquí van las
#    últimas para Ventura. Homebrew deshabilitó LyX y nunca tuvo OCAT.
DIRECTAS='
AppCleaner       | zip | https://freemacsoft.net/downloads/AppCleaner_3.6.8.zip | e012f729442473c20e7cce334b00182521e4b6672ea681b34931b180feb3d6be
Rectangle        | dmg | https://github.com/rxhanson/Rectangle/releases/download/v1.100/Rectangle1.100.dmg | 5cfbe9b68a558458302c5305cb7060491f68029338e2a4561c54a2981eb8622f
LyX              | dmg | https://ftp.lip6.fr/pub/lyx/bin/2.5.2/LyX-2.5.2+qt6-x86_64-arm64-cocoa.dmg | 329a4f45a04f2585eac7b44722f068fe24722481dcc8521dc284c02161fb2855
OCAuxiliaryTools | dmg | https://github.com/ic005k/OCAuxiliaryTools/releases/download/20250001/OCAT_Mac.dmg | 81526bda56348a25de119ce3cacf763e15bd8abc58c2ed5fb625ca698fd092fb
'

# 3) MacTeX completo, directo de CTAN (1 = ofrecerlo). El cask de Homebrew
#    obligaría a compilar Ghostscript en Ventura (horas).
MACTEX=1

# 4) App Store, desde «Comprado»:   nombre | id | opcional
TIENDA='
Keynote                       | 409183694
Pages                         | 409201541
Numbers                       | 409203825
iMovie                        | 408981434
IP Scanner                    | 6443819966
File Viewer                   | 495987613
Proton Pass for Safari        | 6502835663
Rosetta Stone Learn Languages | 1476088902
Shazam                        | 897118787
Sider                         | 6447783111
Speedtest                     | 1153157709
'

# 5) A mano (no se pueden automatizar): el script abre su página al final.
#    nombre en Aplicaciones | página
MANUALES='
FileZilla       | https://filezilla-project.org/download.php?type=client
onefacture cfdi | https://onefacture.com/
Canon Utilities | https://ij.start.canon/
'

# 6) Herramientas de Terminal:   comando | nombre | método | paquete | opcional
#    Métodos: cask (catálogo), pixi (conda-forge), npm, uv, y bin
#    (binario oficial: «url sha256»). clt pide a Apple la última
#    versión de las Command Line Tools para este macOS. Las de npm piden Node.js y osxphotos
#    pide uv: si faltan, el script los agrega solo.
#    Homebrew ya no tiene fórmulas compiladas para Ventura (tardarían horas);
#    por eso aquí van por pixi, que baja binarios para Intel de conda-forge.
PIXI_URL=https://github.com/prefix-dev/pixi/releases/download/v0.87.0/pixi-x86_64-apple-darwin.tar.gz
PIXI_SHA=e1c337222f6f89d53a49ac68c06588c399e83480369689393cf5209f857b1672
HERRAMIENTAS='
git         | Command Line Tools | clt | la-ultima-para-este-macOS
exiftool    | ExifTool         | pixi | exiftool
ffmpeg      | FFmpeg           | pixi | ffmpeg
gh          | GitHub CLI       | pixi | gh
magick      | ImageMagick      | pixi | imagemagick
mysql       | MySQL            | pixi | -e mysql mysql-server mysql-client
node        | Node.js          | pixi | nodejs
pandoc      | Pandoc           | pixi | pandoc
php         | PHP 8.5          | pixi | php=8.5
pipx        | pipx             | pixi | pipx
pdftotext   | Poppler          | pixi | poppler
python3.12  | Python 3.12      | pixi | -e python312 --expose python3.12=python3.12 python=3.12
qpdf        | qpdf             | pixi | qpdf
7zz         | 7-Zip            | pixi | 7zip
tesseract   | Tesseract OCR    | pixi | tesseract
uv          | uv               | pixi | uv
wget        | wget             | pixi | wget
whisper-cli | whisper.cpp      | pixi | whisper.cpp
yt-dlp      | yt-dlp           | pixi | yt-dlp
claude      | Claude Code      | cask | claude-code
cloudflared | cloudflared      | bin  | https://github.com/cloudflare/cloudflared/releases/download/2026.12.2/cloudflared-darwin-amd64.tgz f64432dc7b116f78f70853900cc2bb2fd8bc2d9b38acd704b23dcdce2cacfa97
llmfit      | llmfit           | bin  | https://github.com/AlexsJones/llmfit/releases/download/v1.1.27/llmfit-v1.1.27-x86_64-apple-darwin.tar.gz 255ad7941916dee194f43a6f8fbc286d131a8073725c5dc700d784057d0abe17
basecamp    | Basecamp CLI     | bin  | https://github.com/basecamp/basecamp-cli/releases/download/v0.35.0/basecamp_0.35.0_darwin_amd64.tar.gz ddaf06960aa1c60b8217967c22349614ef409490f2864901d6ce5481343ab0f2
clasp       | clasp            | npm  | @google/clasp
gemini      | Gemini CLI       | npm  | @google/gemini-cli
qmd         | qmd              | npm  | @tobilu/qmd | opcional
openclaw    | OpenClaw CLI     | npm  | openclaw | opcional
osxphotos   | osxphotos        | uv   | osxphotos
'

