#!/bin/bash
# =============================================================================
#  tahoe_silicon.sh — instala las apps que elijas en una Mac Apple Silicon
#  (M1 o posterior) con macOS Tahoe (26).
#
#  Córrelo en Terminal con TU usuario (NO con sudo) y conectado a internet:
#     bash tahoe_silicon.sh          menú para elegir qué instalar
#     bash tahoe_silicon.sh lista    solo dice qué ya está y qué falta
#     bash tahoe_silicon.sh todo     sin menú: todo menos las opcionales
#
#  Archivo generado con armar.sh: los cambios se hacen en partes/.
# =============================================================================
ARCHIVO=tahoe_silicon.sh
ARQ=arm64
MACOS=26
MACOS_NOMBRE="Tahoe"

NOTAS=""

# 1) Homebrew:   cask | nombre en Aplicaciones | opcional
#    Las opcionales salen sin marcar; con # al principio, no salen.
CASKS='
adobe-acrobat-pro     | Adobe Acrobat DC
adobe-creative-cloud  | Adobe Creative Cloud
appcleaner            | AppCleaner
basecamp              | Basecamp
brave-browser         | Brave Browser
claude                | Claude
drawio                | draw.io
es-de                 | ES-DE
firefox               | Firefox
free-download-manager | Free Download Manager
freecad               | FreeCAD
gimp                  | GIMP
google-drive          | Google Drive
inkscape              | Inkscape
istat-menus           | iStat Menus
kicad                 | KiCad
libreoffice           | LibreOffice
loopback              | Loopback
microsoft-edge        | Microsoft Edge
microsoft-excel       | Microsoft Excel
microsoft-onenote     | Microsoft OneNote
microsoft-outlook     | Microsoft Outlook
microsoft-powerpoint  | Microsoft PowerPoint
microsoft-teams       | Microsoft Teams
microsoft-word        | Microsoft Word
obsidian              | Obsidian
omnigraffle           | OmniGraffle
onedrive              | OneDrive
proton-pass           | Proton Pass
protonvpn             | ProtonVPN
rectangle             | Rectangle
retroarch-metal       | RetroArch
spotify               | Spotify
sublime-text          | Sublime Text
telegram              | Telegram
the-unarchiver        | The Unarchiver
vlc                   | VLC
whatsapp              | WhatsApp
zoom                  | zoom.us
etcher                | Etcher             | opcional
google-chrome         | Google Chrome      | opcional
visual-studio-code    | Visual Studio Code | opcional
'

# 2) Descarga directa con versión fija:   nombre | tipo | url | sha256
#    Homebrew deshabilitó LyX.
DIRECTAS='
LyX | dmg | https://ftp.lip6.fr/pub/lyx/bin/2.5.2/LyX-2.5.2+qt6-x86_64-arm64-cocoa.dmg | 329a4f45a04f2585eac7b44722f068fe24722481dcc8521dc284c02161fb2855
'

# 3) MacTeX completo, directo de CTAN (1 = ofrecerlo).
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
Keynote Creator Studio        | 361285480 | opcional
Pages Creator Studio          | 361309726 | opcional
'

# 5) A mano (no se pueden automatizar): el script abre su página al final.
#    nombre en Aplicaciones | página
MANUALES='
FileZilla       | https://filezilla-project.org/download.php?type=client
Muse            | https://muse.ai/
onefacture cfdi | https://onefacture.com/
Canon Utilities | https://ij.start.canon/
'

