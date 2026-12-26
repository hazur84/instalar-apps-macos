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

# =============================================================================
#  Parte común a los dos scripts (partes/comun.sh)
# =============================================================================
# Con «curl ... | bash», bash lee el script de la entrada y las preguntas se
# comerían sus líneas: en ese caso pide bajarlo primero.
if [ ! -t 0 ]; then
  case "${0##*/}" in bash|-bash|sh|-sh)
    echo "Bájalo primero y luego córrelo:"
    echo "  curl -fsSLO https://raw.githubusercontent.com/hazur84/instalar-apps-macos/main/$ARCHIVO"
    echo "  bash $ARCHIVO"
    exit 1;;
  esac
fi

# ----------------------------- configuración ---------------------------------
APPS="${APPS_DIR:-/Applications}"
TEXBIN="${TEXBIN:-/Library/TeX/texbin}"
MACTEX_URL="${MACTEX_URL:-https://mirror.ctan.org/systems/mac/mactex/MacTeX.pkg}"
DESC="${DESC_DIR:-$HOME/Downloads/instalar-apps-descargas}"
FECHA=$(date +%Y%m%d-%H%M%S)
LOG="$HOME/Library/Logs/instalar-apps-$FECHA.log"
RESUMEN="$HOME/Desktop/Resultado-instalar-apps.txt"
CLT="${CLT_DIR:-/Library/Developer/CommandLineTools}"
MODO=instalar
case "${1:-}" in
  '') ;;
  lista|todo) MODO="$1" ;;
  *) echo "Uso: bash $ARCHIVO [lista|todo]"; exit 1 ;;
esac
# El chip real: dentro de Rosetta, uname -m diría x86_64 en una Apple Silicon.
CHIP=x86_64
[ "$(sysctl -n hw.optional.arm64 2>/dev/null)" = 1 ] && CHIP=arm64
nombre_arq() { if [ "$1" = arm64 ]; then echo "Apple Silicon"; else echo "Intel"; fi; }
MAJOR=$(sw_vers -productVersion | cut -d. -f1)
export HOMEBREW_NO_ANALYTICS=1 HOMEBREW_NO_ENV_HINTS=1

# Homebrew vive en /opt/homebrew (Apple Silicon) o en /usr/local (Intel).
# Con «arch» corre nativo aunque la Terminal esté abierta con Rosetta.
if [ "$ARQ" = arm64 ]; then BREW_BIN="${BREW_BIN:-/opt/homebrew/bin/brew}"
else BREW_BIN="${BREW_BIN:-/usr/local/bin/brew}"; fi
brew() { arch "-$ARQ" "$BREW_BIN" "$@"; }
# Carpetas de las herramientas de Terminal, aunque el PATH aún no las traiga.
PATH="$HOME/.local/bin:$HOME/.npm-global/bin:$HOME/.pixi/bin:${BREW_BIN%/*}:$PATH"

trim() { local s="$1"; s="${s#"${s%%[![:space:]]*}"}"; s="${s%"${s##*[![:space:]]}"}"; printf '%s' "$s"; }
existe() { [ -e "$APPS/$1.app" ] || [ -e "$APPS/$1" ]; }
reinstala() { case "${REINST:-}" in *"|$1|"*) return 0;; esac; return 1; }
anota() { printf '%s|%s|%s\n' "$1" "$2" "$3" >> "$RES"; }
version_de() { local v; v=$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$APPS/$1.app/Contents/Info.plist" 2>/dev/null); case "$v" in *x*) v="";; esac; printf '%s' "$v"; }

# ---------------------------- catálogo y menú --------------------------------
# Todas las apps en arreglos paralelos: nombre, tipo, datos, marcada, ya está.
A_NOM=(); A_TIPO=(); A_DATO=(); A_SEL=(); A_YA=()
entorno_pixi() { # nombre del entorno que crea pixi con esos argumentos
  case "$1" in "-e "*) set -- ${1#-e }; echo "$1";; *) echo "${1%%=*}";; esac
}
hay_herr() { # método|comando|paquete
  local m="${1%%|*}" c="${1#*|}"; local p="${c#*|}"; c="${c%%|*}"
  # /usr/bin/git existe siempre, aunque falten las Command Line Tools.
  [ "$m" = clt ] && { [ -e "$CLT/usr/bin/git" ]; return; }
  command -v "$c" >/dev/null 2>&1 && return 0
  [ "$m" = pixi ] && [ -d "$HOME/.pixi/envs/$(entorno_pixi "$p")" ]
}
agrega() { # nombre tipo datos opcional
  local i=${#A_NOM[@]} ya=""
  if [ "$2" = mactex ]; then [ -x "$TEXBIN/pdflatex" ] && ya=1
  elif [ "$2" = herr ]; then hay_herr "$3" && ya=1
  else existe "$1" && ya=1; fi
  A_NOM[$i]="$1"; A_TIPO[$i]="$2"; A_DATO[$i]="$3"; A_YA[$i]="$ya"
  if [ "$4" = opcional ]; then A_SEL[$i]=""; else A_SEL[$i]=1; fi
}
while IFS='|' read -r -u 3 c n o; do
  c=$(trim "$c"); case "$c" in ''|\#*) continue;; esac
  agrega "$(trim "$n")" brew "$c" "$(trim "$o")"
done 3<<< "$CASKS"
while IFS='|' read -r -u 3 n t u s; do
  n=$(trim "$n"); case "$n" in ''|\#*) continue;; esac
  agrega "$n" directa "$(trim "$t")|$(trim "$u")|$(trim "$s")" ""
done 3<<< "$DIRECTAS"
[ "$MACTEX" = 1 ] && agrega MacTeX mactex "" ""
while IFS='|' read -r -u 3 c n m p o; do
  c=$(trim "$c"); case "$c" in ''|\#*) continue;; esac
  agrega "$(trim "$n")" herr "$(trim "$m")|$c|$(trim "$p")" "$(trim "$o")"
done 3<<< "$HERRAMIENTAS"
while IFS='|' read -r -u 3 n id o; do
  n=$(trim "$n"); case "$n" in ''|\#*) continue;; esac
  agrega "$n" tienda "$(trim "$id")" "$(trim "$o")"
done 3<<< "$TIENDA"
while IFS='|' read -r -u 3 n u; do
  n=$(trim "$n"); case "$n" in ''|\#*) continue;; esac
  agrega "$n" manual "$(trim "$u")" ""
done 3<<< "$MANUALES"
TOTAL=${#A_NOM[@]}

titulo() {
  case "$1" in
    brew) echo "Apps";; directa) echo "Descarga directa";;
    herr) echo "Herramientas de Terminal";;
    mactex) echo "LaTeX (~7 GB de descarga)";; tienda) echo "App Store (con tu Apple ID)";;
    manual) echo "A mano (al final abro su página)";;
  esac
}
pinta_menu() { # dos columnas por sección
  local i=0 j k fin filas t m
  echo; echo "== Revisa tu selección =="
  while [ "$i" -lt "$TOTAL" ]; do
    t="${A_TIPO[$i]}"; fin=$i
    while [ "$fin" -lt "$TOTAL" ] && [ "${A_TIPO[$fin]}" = "$t" ]; do fin=$((fin+1)); done
    echo; echo "  $(titulo "$t")"
    filas=$(((fin-i+1)/2))
    for ((j=i; j<i+filas; j++)); do
      for k in "$j" $((j+filas)); do
        [ "$k" -lt "$fin" ] || continue
        if [ -n "${A_YA[$k]}" ] && [ -n "${A_SEL[$k]}" ]; then m="[r]"; elif [ -n "${A_YA[$k]}" ]; then m="[=]"; elif [ -n "${A_SEL[$k]}" ]; then m="[x]"; else m="[ ]"; fi
        printf '  %3d %s %-29s' $((k+1)) "$m" "${A_NOM[$k]}"
      done
      echo
    done
    i=$fin
  done
  echo
  echo "  [x] se instala   [ ] no   [=] ya está, se salta   [r] se reinstala"
  echo "  Números para cambiar algo (ejemplo: 1 4 7-10)"
  echo "  t = todas    n = ninguna    Enter = continuar    q = salir"
}
cambia() { # número de renglón
  local i=$(($1-1))
  if [ "$i" -lt 0 ] || [ "$i" -ge "$TOTAL" ]; then echo "  No hay número $1."; return; fi
  [ -n "${A_YA[$i]}" ] && [ "${A_TIPO[$i]}" = tienda ] && { echo "  ${A_NOM[$i]} ya está; se reinstala desde la App Store."; return; }
  if [ -n "${A_SEL[$i]}" ]; then A_SEL[$i]=""; else A_SEL[$i]=1; fi
}
una_por_una() { # pregunta desde hasta "" (lo que falta) o 1 (lo instalado)
  local i r
  for ((i=$2; i<$3; i++)); do
    [ "${A_YA[$i]}" = "$4" ] || continue
    while :; do
      read -r -p "    ¿$1${A_NOM[$i]}? [s/N] " r || exit 1
      case "$(trim "$r")" in
        s|S|si|Si|SI|sí|Sí) A_SEL[$i]=1; break ;;
        ''|n|N|no|No|NO) break ;;
        x|X) return ;;
        q|Q) echo "No instalé nada."; exit 0 ;;
        *) echo "    Escribe s o n." ;;
      esac
    done
  done
}
pregunta_apps() { # recorre las secciones y pregunta app por app
  local i=0 j fin t r faltan ya
  echo; echo "== Elige qué instalar =="
  echo "  Todavía no se instala nada: al final revisas tu selección y confirmas."
  echo "  Lo que ya tienes se salta, a menos que pidas reinstalarlo."
  [ -n "$NOTAS" ] && { echo; echo "$NOTAS"; }
  while [ "$i" -lt "$TOTAL" ]; do
    t="${A_TIPO[$i]}"; fin=$i; faltan=0; ya=0
    while [ "$fin" -lt "$TOTAL" ] && [ "${A_TIPO[$fin]}" = "$t" ]; do
      A_SEL[$fin]=""
      if [ -n "${A_YA[$fin]}" ]; then ya=$((ya+1)); else faltan=$((faltan+1)); fi
      fin=$((fin+1))
    done
    echo; echo "--- $(titulo "$t") ---"
    while [ "$faltan" -gt 0 ]; do
      read -r -p "  Hay $faltan por elegir. Enter = una por una, t = todas, n = ninguna: " r || exit 1
      case "$(trim "$r")" in
        '') echo "  s = sí, Enter = no, x = saltar el resto de la sección, q = salir"
            una_por_una "" "$i" "$fin" ""; break ;;
        t|T) for ((j=i; j<fin; j++)); do [ -n "${A_YA[$j]}" ] || A_SEL[$j]=1; done; break ;;
        n|N) break ;;
        q|Q) echo "No instalé nada."; exit 0 ;;
        *) echo "  Escribe t, n o solo Enter." ;;
      esac
    done
    if [ "$ya" -gt 0 ] && [ "$t" = tienda ]; then
      echo "  Ya tienes $ya de esta sección. Se reinstalan desde la App Store."
    elif [ "$ya" -gt 0 ]; then
      while :; do
        read -r -p "  Ya tienes $ya de esta sección. ¿Quieres reinstalar alguna? [s/N] " r || exit 1
        case "$(trim "$r")" in
          s|S|si|Si|SI|sí|Sí) una_por_una "Reinstalar " "$i" "$fin" 1; break ;;
          ''|n|N|no|No|NO) break ;;
          q|Q) echo "No instalé nada."; exit 0 ;;
          *) echo "  Escribe s o n." ;;
        esac
      done
    fi
    i=$fin
  done
}
menu() {
  local r x i a b
  pregunta_apps
  while :; do
    pinta_menu
    read -r -p "  > " r || exit 1
    r=$(trim "$r")
    case "$r" in
      '') return ;;
      q|Q) echo "No instalé nada."; exit 0 ;;
      t|T) for ((i=0; i<TOTAL; i++)); do [ -n "${A_YA[$i]}" ] || A_SEL[$i]=1; done; continue ;;
      n|N) for ((i=0; i<TOTAL; i++)); do A_SEL[$i]=""; done; continue ;;
    esac
    set -f
    for x in ${r//,/ }; do
      if [[ "$x" =~ ^[0-9]{1,3}$ ]]; then cambia $((10#$x))
      elif [[ "$x" =~ ^([0-9]{1,3})-([0-9]{1,3})$ ]]; then
        a=$((10#${BASH_REMATCH[1]})); b=$((10#${BASH_REMATCH[2]}))
        if [ "$a" -lt 1 ] || [ "$b" -gt "$TOTAL" ] || [ "$a" -gt "$b" ]; then echo "  Rango no válido: $x"
        else for ((i=a; i<=b; i++)); do cambia "$i"; done; fi
      else echo "  No entendí «$x»."; fi
    done
    set +f
  done
}
# ------------------------------- modo lista ----------------------------------
if [ "$MODO" = lista ]; then
  echo "macOS $(sw_vers -productVersion) ($(nombre_arq "$CHIP")) — qué hay en $APPS"
  ant=""
  for ((i=0; i<TOTAL; i++)); do
    [ "${A_TIPO[$i]}" = "$ant" ] || { ant="${A_TIPO[$i]}"; echo; echo "$(titulo "$ant")"; }
    if [ -n "${A_YA[$i]}" ]; then e="ya está"; elif [ -n "${A_SEL[$i]}" ]; then e="FALTA"; else e="opcional"; fi
    printf '  %s\t%s\n' "$e" "${A_NOM[$i]}"
  done
  [ -n "$NOTAS" ] && { echo; echo "$NOTAS"; }
  exit 0
fi

# ------------------------------- revisiones ----------------------------------
if [ "$(id -u)" = 0 ]; then
  echo "ALTO: córrelo SIN sudo (Homebrew no acepta root). El script te pide la contraseña."
  exit 1
fi
echo "$ARCHIVO: para macOS $MACOS_NOMBRE ($MACOS) en $(nombre_arq "$ARQ")"
echo "Esta Mac: macOS $(sw_vers -productVersion) en $(nombre_arq "$CHIP")"
if [ "$ARQ" != "$CHIP" ]; then
  if [ "$CHIP" = arm64 ]; then otro=tahoe_silicon.sh; else otro=ventura_intel.sh; fi
  echo "ALTO: este script no es para esta Mac. Usa $otro."; exit 1
fi
if [ "$MAJOR" -lt "$MACOS" ]; then
  echo "Aviso: tu macOS es anterior a $MACOS_NOMBRE; algunas apps no se van a poder instalar."
elif [ "$MAJOR" -gt "$MACOS" ]; then
  echo "Aviso: tu macOS es más nuevo que $MACOS_NOMBRE; sigo de todos modos."
fi
curl -sI --max-time 20 https://formulae.brew.sh >/dev/null 2>&1 || { echo "ALTO: no hay internet (no llego a formulae.brew.sh)."; exit 1; }
[ "$MODO" = todo ] || menu

# Las de npm necesitan Node.js y las de uv necesitan uv.
necesita() { # método comando
  local i pide=""
  command -v "$2" >/dev/null 2>&1 && return
  for ((i=0; i<TOTAL; i++)); do
    [ "${A_TIPO[$i]}" = herr ] && [ -n "${A_SEL[$i]}" ] && [ -z "${A_YA[$i]}" ] || continue
    case "${A_DATO[$i]}" in "$1|"*) pide=1;; esac
  done
  [ -n "$pide" ] || return
  for ((i=0; i<TOTAL; i++)); do
    case "${A_TIPO[$i]}:${A_DATO[$i]}" in herr:*"|$2|"*)
      [ -n "${A_SEL[$i]}" ] || echo "  Agrego ${A_NOM[$i]}: lo necesita algo de lo que elegiste."
      A_SEL[$i]=1; A_YA[$i]="";;
    esac
  done
}
necesita npm node
necesita uv uv

# De aquí en adelante las listas solo traen lo elegido.
CASKS=""; DIRECTAS_OK=""; TIENDA=""; MANUALES=""; HERRAMIENTAS=""; MACTEX=0; CUANTAS=0; NOMBRES=""; GB=0; REINST="|"
for ((i=0; i<TOTAL; i++)); do
  [ -n "${A_SEL[$i]}" ] || continue
  case "${A_TIPO[$i]}" in
    brew)    CASKS="$CASKS
${A_DATO[$i]}|${A_NOM[$i]}" ;;
    directa) DIRECTAS_OK="$DIRECTAS_OK
${A_NOM[$i]}|${A_DATO[$i]}" ;;
    tienda)  TIENDA="$TIENDA
${A_NOM[$i]}|${A_DATO[$i]}" ;;
    manual)  MANUALES="$MANUALES
${A_NOM[$i]}|${A_DATO[$i]}" ;;
    herr)    HERRAMIENTAS="$HERRAMIENTAS
${A_NOM[$i]}|${A_DATO[$i]}" ;;
    mactex)  MACTEX=1 ;;
  esac
  if [ -n "${A_YA[$i]}" ]; then
    [ "$MODO" = todo ] && continue
    REINST="$REINST${A_NOM[$i]}|"; NOMBRES="$NOMBRES, ${A_NOM[$i]} (reinstalar)"
  else NOMBRES="$NOMBRES, ${A_NOM[$i]}"; fi
  CUANTAS=$((CUANTAS+1))
  # Cálculo grueso en medios GB: 1.5 GB por app, 0.5 por herramienta,
  # 6 de KiCad y 14 de MacTeX.
  [ "${A_TIPO[$i]}" = herr ] && { GB=$((GB+1)); continue; }
  case "${A_NOM[$i]}" in MacTeX) GB=$((GB+28));; KiCad) GB=$((GB+12));; *) GB=$((GB+3));; esac
done
if [ "$CUANTAS" = 0 ]; then echo; echo "No hay nada que instalar."; exit 0; fi
if [ "$MODO" != todo ]; then
  echo; echo "Voy a instalar $CUANTAS: ${NOMBRES#, }"
  [ "$REINST" = "|" ] || echo "Cierra antes las apps que vas a reinstalar. La copia anterior queda en la Papelera cuando se puede."
  read -r -p "¿Sigo? [S/n] " r || exit 1
  case "$r" in n|N|no|NO|No) echo "No instalé nada."; exit 0;; esac
fi
MIN_GB="${MIN_GB:-$((GB/2+5))}"
LIBRE=$(df -g "$HOME" | awk 'NR==2{print $4}')
if [ "${LIBRE:-0}" -lt "$MIN_GB" ]; then
  printf 'Solo hay %s GB libres y se ocupan unos %s. ¿Sigo? [s/N] ' "$LIBRE" "$MIN_GB"
  read -r r; case "$r" in s|S) ;; *) exit 1;; esac
fi
mkdir -p "$DESC" "$HOME/Library/Logs" || exit 1
RES=$(mktemp -t instalar-apps) || exit 1
SALIDA=$(mktemp -t instalar-apps-salida) || exit 1
exec > >(tee -a "$LOG") 2>&1
trap 'echo; echo "Interrumpido. Vuelve a correrlo: sigue con lo que falte."; exit 130' INT TERM

echo "== Tu contraseña de esta Mac (no se ve al escribirla) =="
sudo -v || exit 1
( while kill -0 $$ 2>/dev/null; do sudo -n true 2>/dev/null; sleep 45; done ) &
caffeinate -dimsu -w $$ >/dev/null 2>&1 &

# ------------------------------- App Store -----------------------------------
faltan_tienda() {
  local f="" n id
  while IFS='|' read -r -u 3 n id; do
    n=$(trim "$n"); case "$n" in ''|\#*) continue;; esac
    existe "$n" || f="$f$n, "
  done 3<<< "$TIENDA"
  printf '%s' "${f%, }"
}
TIENDA_ANTES=$(faltan_tienda)
pedir_tienda() {
  local f; f=$(faltan_tienda)
  [ -n "$f" ] || return 0
  echo
  echo "== App Store: faltan $f =="
  open "macappstore://showPurchasesPage" 2>/dev/null || open -a "App Store"
  echo "  1. Si te lo pide, inicia sesión con tu Apple ID."
  echo "  2. Abajo a la izquierda, en tu nombre, salen tus apps compradas:"
  echo "     dale a la nube junto a: $f"
  echo "  3. Si dice que requiere un macOS más nuevo, acepta"
  echo "     «Descargar la última versión compatible»."
  echo "  Se bajan solas mientras sigo con lo demás."
  read -r -t "${ESPERA_TIENDA:-120}" -p "  Enter cuando las hayas pedido (si no, en 2 min sigo solo)... " _ || echo
}
pedir_tienda

# --------------------------- descargas directas ------------------------------
descargar() { # url archivo [opciones extra de curl]
  local u="$1" f="$2"; shift 2
  curl -fL -# --retry 3 --retry-delay 5 --connect-timeout 30 -C - "$@" -o "$f" "$u" || { rm -f "$f"; curl -fL -# --retry 3 --retry-delay 5 "$@" -o "$f" "$u"; }
}
copia() { # origen destino: lo anterior va a la Papelera, para no mezclar versiones
  local b="$HOME/.Trash/$(basename "$2" .app) $(date +%H%M%S)"
  if [ -e "$2" ]; then
    case "$2" in *.app) b="$b.app";; esac
    mkdir -p "$HOME/.Trash"
    mv "$2" "$b" 2>/dev/null || sudo mv "$2" "$b" || return 1
  fi
  ditto "$1" "$2" 2>/dev/null || sudo ditto "$1" "$2"
}
instalar_directa() { # nombre tipo url sha256
  local n="$1" t="$2" u="$3" s="$4" f m app tmp
  f="$DESC/$(basename "$u")"
  if ! echo "$s  $f" | shasum -a 256 -c - >/dev/null 2>&1; then
    descargar "$u" "$f" || { echo "No se pudo descargar $u"; return 1; }
    echo "$s  $f" | shasum -a 256 -c - >/dev/null 2>&1 || { echo "La huella SHA-256 de $f no coincide; lo borro."; rm -f "$f"; return 1; }
  fi
  tmp=$(mktemp -d -t instalar-apps-x) || return 1
  case "$t" in
    zip) ditto -x -k "$f" "$tmp" && app=$(find "$tmp" -maxdepth 2 -name "$n.app" -type d | head -1) ;;
    dmg) m="$tmp/mnt"; mkdir -p "$m"
         yes | hdiutil attach -nobrowse -readonly -noverify -mountpoint "$m" "$f" >/dev/null && app="$m/$n.app" ;;
  esac
  if [ -d "$app" ]; then
    copia "$app" "$APPS/$n.app"
    xattr -dr com.apple.quarantine "$APPS/$n.app" 2>/dev/null
  fi
  [ "$t" = dmg ] && hdiutil detach -quiet "$m" 2>/dev/null
  rm -rf "$tmp"
  [ -d "$APPS/$n.app" ] && rm -f "$f"
  [ -d "$APPS/$n.app" ]
}
while IFS='|' read -r -u 3 n t u s; do
  [ -z "$n" ] && continue
  if existe "$n" && ! reinstala "$n"; then anota "YA ESTABA" "$n" "$(version_de "$n")"; continue; fi
  echo; echo "== $n (descarga directa) =="
  if instalar_directa "$n" "$t" "$u" "$s"; then anota "LISTA" "$n" "$(version_de "$n")"
  else anota "ERROR" "$n" "ver la bitácora"; fi
done 3<<< "$DIRECTAS_OK"

# ------------------- catálogo de Homebrew, sin Homebrew (Intel) --------------
# Desde septiembre de 2026 Homebrew ya no se instala en Mac Intel, pero su
# catálogo público sigue dando la liga oficial y la huella para Ventura Intel.
# Imprime: url, sha256, tipo (app, suite, pkg, script o binary), qué instalar
# versión y cookies, uno por renglón.
LEE_CATALOGO='
ObjC.import("Foundation");
function run(a) {
  const c = JSON.parse(ObjC.unwrap($.NSString.stringWithContentsOfFileEncodingError(a[0], $.NSUTF8StringEncoding, null)));
  const d = Object.assign({}, c, (c.variations || {}).ventura || {});
  if (d.disabled) return "";
  for (const t of ["app", "suite", "pkg", "installer", "binary"]) {
    const x = (d.artifacts || []).find(o => o[t]);
    if (!x) continue;
    let q = x[t][0], tipo = t;
    if (t === "installer") {
      if (!q.script) continue;
      tipo = "script"; q = q.script.executable.split("/" + d.version + "/").pop() + "\t" + (q.script.args || []).join(" ");
    }
    const g = Object.entries((d.url_specs || {}).cookies || {}).map(p => p.join("=")).join("; ");
    return [d.url, d.sha256, tipo, q, d.version, g].join("\n");
  }
  return "";
}'
corre_en_intel() { # app: ¿trae versión Intel y sirve en este macOS?
  local x m
  x=$(/usr/libexec/PlistBuddy -c 'Print CFBundleExecutable' "$1/Contents/Info.plist" 2>/dev/null)
  if [ -n "$x" ] && file -b "$1/Contents/MacOS/$x" | grep -q 'arm64' && ! file -b "$1/Contents/MacOS/$x" | grep -q 'x86_64'; then
    echo "Esta versión es solo para Apple Silicon; no la instalo."; return 1
  fi
  m=$(/usr/libexec/PlistBuddy -c 'Print LSMinimumSystemVersion' "$1/Contents/Info.plist" 2>/dev/null)
  if [ -n "$m" ] && [ "$(printf '%s\n%s\n' "$m" "$(sw_vers -productVersion)" | sort -V | head -1)" != "$m" ]; then
    echo "Esta versión pide macOS $m; no la instalo."; return 1
  fi
}
instalar_catalogo() { # cask nombre
  local j d u s t q v g f k m tmp src ok=1
  tmp=$(mktemp -d -t instalar-apps-x) || return 1
  j="$tmp/c.json"
  curl -fsSL --retry 3 --max-time 60 -o "$j" "https://formulae.brew.sh/api/cask/$1.json" || { echo "No pude leer el catálogo de $1."; return 1; }
  d=$(osascript -l JavaScript -e "$LEE_CATALOGO" "$j") || return 1
  { read -r u; read -r s; read -r t; IFS= read -r q; read -r v; read -r g; } <<< "$d"
  [ -n "$u" ] && [ -n "$q" ] || { echo "El catálogo ya no trae $1 para Ventura."; return 1; }
  f="$DESC/$1-$(printf '%s' "$v" | tr -c 'A-Za-z0-9._-' '_')"
  if [ "$s" = no_check ] || ! echo "$s  $f" | shasum -a 256 -c - >/dev/null 2>&1; then
    if [ -n "$g" ]; then descargar "$u" "$f" -b "$g" -A "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)"
    else descargar "$u" "$f"; fi || { echo "No se pudo descargar $u"; rm -f "$f"; return 1; }
    if [ "$s" != no_check ] && ! echo "$s  $f" | shasum -a 256 -c - >/dev/null 2>&1; then
      echo "La huella SHA-256 no coincide; borro la descarga."; rm -f "$f"; return 1
    fi
  fi
  if [ "$t" = binary ]; then
    mkdir -p "$HOME/.local/bin" && cp "$f" "$HOME/.local/bin/$2" && chmod 755 "$HOME/.local/bin/$2" && rm -f "$f"
    return
  fi
  # El tipo de archivo se ve por su contenido: hay ligas sin extensión.
  k=$(head -c 4 "$f" | LC_ALL=C tr -cd 'A-Za-z!')
  case "$k" in
    PK*)  src="$tmp/zip"; mkdir "$src"; ditto -x -k "$f" "$src" || ok="" ;;
    xar!) src="$tmp"; q=descarga.pkg; ln "$f" "$tmp/$q" 2>/dev/null || cp "$f" "$tmp/$q" ;;
    *)    src="$tmp/mnt"; mkdir "$src"; m=1
          yes | hdiutil attach -nobrowse -readonly -noverify -mountpoint "$src" "$f" >/dev/null || { ok=""; m=""; } ;;
  esac
  if [ -n "$ok" ] && [ ! -e "$src/${q%%$'\t'*}" ]; then
    echo "No encontré «${q%%$'\t'*}» en la descarga."; ok=""
  fi
  if [ -n "$ok" ]; then
    case "$t" in
      app)   corre_en_intel "$src/$q" || ok=""
             # Sin huella en el catálogo: que al menos Apple reconozca la firma.
             if [ -n "$ok" ] && [ "$s" = no_check ] && ! spctl -a -t exec "$src/$q" 2>/dev/null; then
               echo "macOS no reconoce la firma de $2; no la instalo."; ok=""
             fi
             [ -n "$ok" ] && { copia "$src/$q" "$APPS/$2.app" || ok=""; } ;;
      suite) copia "$src/$q" "$APPS/$2" || ok="" ;;
      pkg)   if [ "$s" = no_check ] && ! pkgutil --check-signature "$src/$q" >/dev/null 2>&1; then
               echo "El instalador de $2 no está firmado; no lo instalo."; ok=""
             else sudo installer -pkg "$src/$q" -target / || ok=""; fi ;;
      script) sudo "$src/${q%%$'\t'*}" ${q#*$'\t'} || ok="" ;;
    esac
  fi
  [ -n "$m" ] && { hdiutil detach -quiet "$src" 2>/dev/null || hdiutil detach -quiet -force "$src" 2>/dev/null; }
  mount | grep -qF " on $src " || rm -rf "$tmp"
  [ -n "$ok" ] || return 1
  rm -f "$f"
  existe "$2"
}

# -------------------------------- Homebrew -----------------------------------
asegurar_brew() {
  if [ ! -x "$BREW_BIN" ]; then
    echo; echo "== Instalando Homebrew y las Command Line Tools de Apple (10 a 20 min) =="
    NONINTERACTIVE=1 arch "-$ARQ" /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" </dev/null
  fi
  [ -x "$BREW_BIN" ] || return 1
  eval "$(brew shellenv)"
  brew analytics off >/dev/null 2>&1
  if [ "$ARQ" = arm64 ] && ! grep -qs 'brew shellenv' "$HOME/.zprofile"; then
    echo "eval \"\$($BREW_BIN shellenv)\"" >> "$HOME/.zprofile"
  fi
  return 0
}
HAY_BREW=""
NEC_BREW="$CASKS"
case "$HERRAMIENTAS" in *"|brew|"*|*"|cask|"*) NEC_BREW=1;; esac
[ "$ARQ" = arm64 ] && [ -n "$NEC_BREW" ] && asegurar_brew && HAY_BREW=1

while IFS='|' read -r -u 3 c n; do
  c=$(trim "$c"); n=$(trim "$n")
  case "$c" in ''|\#*) continue;; esac
  if ! reinstala "$n" && [ -n "$HAY_BREW" ] && brew list --cask "$c" >/dev/null 2>&1; then anota "YA ESTABA" "$n" "$(brew list --cask --versions "$c" | awk '{print $2}')"; continue; fi
  if existe "$n" && ! reinstala "$n"; then anota "YA ESTABA" "$n" "$(version_de "$n")"; continue; fi
  if [ "$ARQ" = x86_64 ]; then
    echo; echo "== $n =="
    if instalar_catalogo "$c" "$n"; then anota "LISTA" "$n" "$(version_de "$n")"
    else anota "ERROR" "$n" "ver la bitácora"; fi
    continue
  fi
  if [ -z "$HAY_BREW" ]; then anota "ERROR" "$n" "no se pudo instalar Homebrew"; continue; fi
  echo; echo "== $n (Homebrew: $c) =="
  hecho=""
  for intento in 1 2; do
    if ! reinstala "$n"; then brew install --cask "$c" 2>&1 | tee "$SALIDA"
    elif brew list --cask "$c" >/dev/null 2>&1; then brew reinstall --cask "$c" 2>&1 | tee "$SALIDA"
    else brew install --cask --force "$c" 2>&1 | tee "$SALIDA"; fi
    if [ "${PIPESTATUS[0]}" = 0 ]; then hecho=1; break; fi
    grep -qi 'already an App at\|is already installed' "$SALIDA" && { hecho=ya; break; }
    grep -qi 'requires macOS\|has been disabled\|No Cask with this name' "$SALIDA" && break
    [ "$intento" = 1 ] && { echo "Reintento en 15 s..."; sleep 15; }
  done
  case "$hecho" in
    1)  anota "LISTA" "$n" "$(brew list --cask --versions "$c" | awk '{print $2}')" ;;
    ya) anota "YA ESTABA" "$n" "" ;;
    *)  anota "ERROR" "$n" "$(grep -i 'error' "$SALIDA" | tail -1 | sed 's/^Error: //' | cut -c1-70)" ;;
  esac
done 3<<< "$CASKS"

# ------------------------- herramientas de Terminal --------------------------
baja_tar() { # url sha256 comando carpeta: deja ahí el binario
  local f="$DESC/$(basename "$1")" t b
  descargar "$1" "$f" || { echo "No se pudo descargar $1"; return 1; }
  if ! echo "$2  $f" | shasum -a 256 -c - >/dev/null 2>&1; then
    echo "La huella SHA-256 de $f no coincide; lo borro."; rm -f "$f"; return 1
  fi
  t=$(mktemp -d -t instalar-apps-x) || return 1
  tar -xzf "$f" -C "$t" && b=$(find "$t" -type f -name "$3" | head -1)
  if [ -n "$b" ]; then mkdir -p "$4" && cp "$b" "$4/$3" && chmod 755 "$4/$3"; fi
  rm -rf "$t" "$f"
  [ -n "$b" ] && [ -x "$4/$3" ]
}
instalar_clt() { # la versión más nueva que Apple ofrece para este macOS
  local marca=/tmp/.com.apple.dt.CommandLineTools.installondemand.in-progress e
  echo "Buscando en Apple la última versión para macOS $(sw_vers -productVersion)..."
  touch "$marca"   # sin este archivo, softwareupdate no las muestra
  e=$(softwareupdate -l 2>/dev/null | sed -n 's/^.*Label: \(Command Line Tools.*\)$/\1/p' | sort -V | tail -1)
  if [ -n "$e" ]; then
    echo "Instalando $e..."
    sudo softwareupdate -i "$e" --verbose
    sudo xcode-select --switch "$CLT"
  else
    if [ -e "$CLT/usr/bin/git" ]; then echo "Apple no ofrece una más nueva: ya tienes la última."
    else echo "Apple no las ofreció por aquí. Instálalas con: xcode-select --install"; fi
  fi
  rm -f "$marca"
  [ -e "$CLT/usr/bin/git" ]
}
PIXI_MAL=""
instalar_herr() { # método comando paquete nombre
  local re="" ac=install
  reinstala "$4" && re=1
  case "$1" in
    clt)  instalar_clt; return ;;
    brew) [ -n "$HAY_BREW" ] || { echo "No se pudo instalar Homebrew."; return 1; }
          [ -n "$re" ] && brew list --formula "$3" >/dev/null 2>&1 && ac=reinstall
          brew "$ac" "$3" || return 1
          # Las versiones fijas (php@8.4) no quedan en el PATH si no se enlazan.
          command -v "$2" >/dev/null 2>&1 || brew link --force "$3" ;;
    cask) if [ "$ARQ" = x86_64 ]; then instalar_catalogo "$3" "$2"; hash -r; command -v "$2" >/dev/null 2>&1; return; fi
          [ -n "$HAY_BREW" ] || { echo "No se pudo instalar Homebrew."; return 1; }
          [ -n "$re" ] && brew list --cask "$3" >/dev/null 2>&1 && ac=reinstall
          brew "$ac" --cask ${re:+--force} "$3" ;;
    pixi) [ -z "$PIXI_MAL" ] || { echo "No se pudo instalar pixi."; return 1; }
          [ -x "$HOME/.pixi/bin/pixi" ] || baja_tar "$PIXI_URL" "$PIXI_SHA" pixi "$HOME/.pixi/bin" || { PIXI_MAL=1; return 1; }
          # Sin comillas: el paquete puede traer varios argumentos.
          "$HOME/.pixi/bin/pixi" global install ${re:+--force-reinstall} $3; return ;;
    npm)  command -v npm >/dev/null 2>&1 || { echo "Falta Node.js."; return 1; }
          grep -qs '^prefix' "$HOME/.npmrc" || npm config set prefix "$HOME/.npm-global"
          npm install -g "$3" ;;
    uv)   command -v uv >/dev/null 2>&1 || { echo "Falta uv."; return 1; }
          uv tool install ${re:+--reinstall} "$3" ;;
    bin)  baja_tar "${3% *}" "${3##* }" "$2" "$HOME/.local/bin" ;;
  esac || return 1
  hash -r
  command -v "$2" >/dev/null 2>&1
}
while IFS='|' read -r -u 3 n m c p; do
  [ -z "$n" ] && continue
  if hay_herr "$m|$c|$p" && ! reinstala "$n"; then anota "YA ESTABA" "$n" "$c"; continue; fi
  echo; echo "== $n ($m) =="
  if instalar_herr "$m" "$c" "$p" "$n" </dev/null; then anota "LISTA" "$n" "comando: $c"
  else anota "ERROR" "$n" "ver la bitácora"; fi
done 3<<< "$HERRAMIENTAS"
if [ -n "$HERRAMIENTAS" ] && ! grep -qs 'npm-global/bin.*pixi/bin' "$HOME/.zprofile"; then
  echo 'export PATH="$HOME/.local/bin:$HOME/.npm-global/bin:$HOME/.pixi/bin:$PATH"' >> "$HOME/.zprofile"
fi

# --------------------------------- MacTeX ------------------------------------
instalar_mactex() {
  local real base sha f
  real=$(curl -sIL -o /dev/null -w '%{url_effective}' --max-time 60 "$MACTEX_URL")
  [ -n "$real" ] || real="$MACTEX_URL"
  base="${real%/*}"
  sha=$(curl -fsL --max-time 60 "$base/MacTeX.pkg.sha512" | awk '{print $1}')
  [ -n "$sha" ] || { echo "No pude leer la huella de MacTeX."; return 1; }
  f="$DESC/MacTeX.pkg"
  if ! echo "$sha  $f" | shasum -a 512 -c - >/dev/null 2>&1; then
    echo "Descargando MacTeX de $base (unos 7 GB; se reanuda si se corta)..."
    descargar "$base/MacTeX.pkg" "$f"
    if ! echo "$sha  $f" | shasum -a 512 -c - >/dev/null 2>&1; then
      echo "La huella no coincide; lo bajo de nuevo desde cero."
      rm -f "$f"; descargar "$base/MacTeX.pkg" "$f"
      echo "$sha  $f" | shasum -a 512 -c - >/dev/null 2>&1 || { echo "La huella de MacTeX sigue sin coincidir."; return 1; }
    fi
  fi
  echo "Instalando MacTeX (unos 10 min)..."
  sudo installer -pkg "$f" -target / || return 1
  [ -x "$TEXBIN/pdflatex" ] && rm -f "$f"
  [ -x "$TEXBIN/pdflatex" ]
}
if [ "$MACTEX" = 1 ]; then
  if [ -x "$TEXBIN/pdflatex" ] && ! reinstala MacTeX; then anota "YA ESTABA" "MacTeX" ""
  else
    echo; echo "== MacTeX (CTAN) =="
    if instalar_mactex; then anota "LISTA" "MacTeX" "$("$TEXBIN/pdflatex" --version 2>/dev/null | sed -n '1s/.*(\(TeX Live [0-9]*\).*/\1/p')"
    else anota "ERROR" "MacTeX" "ver la bitácora"; fi
  fi
fi

# -------------------------- App Store (revisión) -----------------------------
F=$(faltan_tienda)
if [ -n "$F" ]; then
  echo; echo "Todavía no veo en Aplicaciones: $F"
  read -r -t "${ESPERA_TIENDA:-120}" -p "Si siguen bajando, espera y pulsa Enter (2 min y cierro)... " _ || echo
fi
while IFS='|' read -r -u 3 n id; do
  n=$(trim "$n"); case "$n" in ''|\#*) continue;; esac
  if existe "$n"; then
    case ", $TIENDA_ANTES," in *", $n,"*) anota "LISTA" "$n" "$(version_de "$n") (App Store)";; *) anota "YA ESTABA" "$n" "$(version_de "$n")";; esac
  else anota "PENDIENTE" "$n" "App Store: cuenta > Comprado > nube"; fi
done 3<<< "$TIENDA"

# ---------------------------------- a mano -----------------------------------
while IFS='|' read -r -u 3 n u; do
  [ -z "$n" ] && continue
  if existe "$n" && ! reinstala "$n"; then anota "YA ESTABA" "$n" "$(version_de "$n")"; continue; fi
  open "$u"; anota "PENDIENTE" "$n" "a mano: $u"
done 3<<< "$MANUALES"

# ------------------------------- limpieza ------------------------------------
[ -n "$HAY_BREW" ] && brew cleanup -s >/dev/null 2>&1
rmdir "$DESC" 2>/dev/null

# -------------------------------- resumen ------------------------------------
tiene() { grep -q "^LISTA|$1|" "$RES"; }
juntas() { # las de la lista que se instalaron, separadas por comas
  local x o=""; for x in "$@"; do tiene "$x" && o="$o, $x"; done; printf '%s' "${o#, }"
}
solo_intel() { # instaladas sin versión para Apple Silicon
  local e n d x a o=""
  while IFS='|' read -r e n d; do
    [ "$e" = LISTA ] || continue
    x=$(/usr/libexec/PlistBuddy -c 'Print CFBundleExecutable' "$APPS/$n.app/Contents/Info.plist" 2>/dev/null)
    [ -n "$x" ] || continue
    a=$(file -b "$APPS/$n.app/Contents/MacOS/$x" 2>/dev/null)
    case "$a" in *arm64*) ;; *x86_64*) o="$o, $n";; esac
  done < "$RES"
  printf '%s' "${o#, }"
}
PERMISOS=$(juntas "Rectangle" "iStat Menus")
LICENCIAS=$(juntas "iStat Menus" "OmniGraffle" "Sublime Text")
INTEL=""; [ "$CHIP" = arm64 ] && INTEL=$(solo_intel)
{
  echo "Resultado de $ARCHIVO — $(date '+%d-%m-%Y %H:%M') — macOS $(sw_vers -productVersion) — $(nombre_arq "$ARQ")"
  echo
  while IFS='|' read -r e n d; do printf '  %-10s %-24s %s\n' "$e" "$n" "$d"; done < "$RES"
  echo
  echo "Qué sigue:"
  tiene "Microsoft Word" && echo "  - Office: abre Word y entra con tu cuenta de Microsoft para activarlo."
  tiene "Microsoft Word" && [ "$MAJOR" -ge 14 ] && echo "  - Office 2021 de pago único: desde la 16.114.1 (oct-2026) puede quedar en solo lectura. Si te pasa, instala la 16.114 y apaga las actualizaciones automáticas."
  tiene "Adobe Creative Cloud" && echo "  - Adobe: abre Creative Cloud, inicia sesión e instala desde ahí Photoshop, Illustrator, InDesign, Premiere, Media Encoder y Dreamweaver."
  [ -n "$PERMISOS" ] && echo "  - Piden permiso la primera vez ($PERMISOS): Configuración del Sistema > Privacidad y seguridad > Accesibilidad."
  [ -n "$LICENCIAS" ] && echo "  - Registra tu licencia o quedan a prueba: $LICENCIAS."
  [ -n "$INTEL" ] && echo "  - Solo tienen versión Intel y usan Rosetta 2: $INTEL. Si falta, macOS ofrece instalarlo al abrirlas."
  tiene "MacTeX" && existe LyX && echo "  - LyX: ábrelo con MacTeX ya instalado; si lo abriste antes, Herramientas > Reconfigurar y reinicia LyX."
  tiene "MacTeX" && echo "  - Abre una Terminal nueva para que encuentre los comandos de TeX."
  grep -q '^ERROR' "$RES" && echo "  - Lo que dice ERROR: vuelve a correr el script; si sigue, revisa la bitácora."
  [ -n "$HERRAMIENTAS" ] && echo "  - Herramientas de Terminal: abre una Terminal nueva para que las encuentre."
  tiene "Python 3.12" && echo "  - Python: lo que usaba 3.11 se vuelve a crear con 3.12 (en la carpeta del proyecto: python3.12 -m venv .venv, y luego .venv/bin/pip install -r requirements.txt)."
  tiene "GitHub CLI" && echo "  - GitHub: inicia sesión con: gh auth login"
  tiene "MySQL" && [ "$ARQ" = arm64 ] && echo "  - MySQL no arranca solo: brew services start mysql"
  tiene "MySQL" && [ "$ARQ" = x86_64 ] && echo "  - MySQL queda sin base de datos creada: primero mysqld --initialize-insecure y luego mysqld."
  echo "  - Para instalar más apps, vuelve a correr el script."
  echo
  echo "Bitácora completa: $LOG"
} > "$RESUMEN"
echo; echo "================================================================"
cat "$RESUMEN"
echo "(Este resumen quedó en tu Escritorio: Resultado-instalar-apps.txt)"
rm -f "$RES" "$SALIDA"
sleep 1
