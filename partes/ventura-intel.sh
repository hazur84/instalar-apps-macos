#!/bin/bash
# =============================================================================
#  ventura_intel.sh — instala las apps que elijas en una Mac Intel con
#  macOS Ventura (13). Corre con el bash 3.2 de macOS.
#
#  Córrelo en Terminal con TU usuario (NO con sudo) y conectado a internet:
#     bash ventura_intel.sh          menú para elegir qué instalar
#     bash ventura_intel.sh lista    solo dice qué ya está y qué falta
#     bash ventura_intel.sh todo     sin menú: todo menos las opcionales
#
#  Archivo generado con armar.sh: los cambios se hacen en partes/.
# =============================================================================
ARCHIVO=ventura_intel.sh
ARQ=x86_64
MACOS=13
MACOS_NOMBRE="Ventura"

# Límites de Ventura: salen en el menú y con «lista».
NOTAS='Límites de Ventura:
  - Word, Excel, PowerPoint y Outlook se quedan en la 16.101, no en la última.
  - OmniGraffle 7.25.3, AppCleaner 3.6.8 y Rectangle 1.100: las últimas que corren.
  - No salen porque piden macOS 14 o 15: OneNote, Teams, OneDrive, ProtonVPN,
    Loopback y Muse.
  - Las apps de Apple se bajan en su última versión compatible.'

# 1) Homebrew:   cask | nombre en Aplicaciones | opcional
#    Homebrew escoge la última versión para Ventura (Office queda en 16.101).
#    Las opcionales salen sin marcar; con # al principio, no salen.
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

