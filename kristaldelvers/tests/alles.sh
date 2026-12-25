#!/bin/bash
# Draait alle speeltests in twee groepen naast elkaar. Eerst: npm install (in deze map).
cd "$(dirname "$0")"; mkdir -p uit
run(){ echo "== $*"; timeout 100 node "$@" 2>&1 | head -14; }
export -f run
printf '%s\n' "knoppen.js" "opslaan.js" "niveaus.js" "panelen.js" | xargs -P4 -I{} bash -c 'o=$(run {}); echo "$o"'
printf '%s\n' "missies.js a" "missies.js b" "bouwtijd.js" "voertuigen.js sim" "bouwmenu.js" | xargs -P4 -I{} bash -c 'o=$(run {}); echo "$o"'
