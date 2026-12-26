#!/bin/bash
# Arma los dos scripts: la lista de cada uno + la parte común.
cd "$(dirname "$0")" || exit 1
cat partes/ventura-intel.sh partes/comun.sh > ventura_intel.sh
cat partes/tahoe-silicon.sh partes/comun.sh > tahoe_silicon.sh
chmod +x ventura_intel.sh tahoe_silicon.sh
bash -n ventura_intel.sh && bash -n tahoe_silicon.sh && echo "Listos: ventura_intel.sh y tahoe_silicon.sh"
