#!/usr/bin/env bash
# Prépare le dossier www/ de l'application : le jeu et tout ce qu'il charge, pour jouer hors ligne.
set -euo pipefail
cd "$(dirname "$0")"
rm -rf www && mkdir -p www/lib www/fonts
cp ../index.html www/index.html
cp ../lib/*.js www/lib/
cp -r ../models www/models
# three.js en local
[ -f cache/three.min.js ] || { mkdir -p cache && curl -sSL -o cache/three.min.js https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js; }
cp cache/three.min.js www/lib/three.min.js
sed -i 's#https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js#lib/three.min.js#' www/index.html
# polices Google en local
FONT_URL='https://fonts.googleapis.com/css2?family=Lilita+One&family=Nunito:wght@600;800&display=swap'
if [ ! -f cache/fonts.css ]; then
  mkdir -p cache/fonts
  curl -sSL -A 'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 Chrome/124 Mobile Safari/537.36' "$FONT_URL" -o cache/fonts.css
  i=0; for u in $(grep -o 'https://fonts.gstatic.com/[^)]*' cache/fonts.css | sort -u); do i=$((i+1)); curl -sSL "$u" -o cache/fonts/f$i.woff2; sed -i "s#$u#fonts/f$i.woff2#g" cache/fonts.css; done
fi
cp cache/fonts.css www/fonts.css; cp cache/fonts/* www/fonts/
python3 - <<'PY'
import re
p='www/index.html'; s=open(p,encoding='utf-8').read()
s=re.sub(r'<link[^>]*fonts\.googleapis\.com/css2[^>]*>', '<link rel="stylesheet" href="fonts.css">', s)
s=re.sub(r'<link[^>]*rel="preconnect"[^>]*>', '', s)
open(p,'w',encoding='utf-8').write(s)
PY
grep -c 'https://' www/index.html | xargs echo "liens externes restants :"
