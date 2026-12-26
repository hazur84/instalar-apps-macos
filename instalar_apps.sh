#!/bin/bash
# Este script se dividió en dos. Aquí solo se dice cuál le toca a esta Mac.
F=ventura_intel.sh
[ "$(sysctl -n hw.optional.arm64 2>/dev/null)" = 1 ] && F=tahoe_silicon.sh
echo "Ahora hay un script por tipo de Mac. Para esta, corre:"
echo "  curl -fsSLO https://raw.githubusercontent.com/hazur84/instalar-apps-ventura/main/$F"
echo "  bash $F"
exit 1
