# Clase 9 · funciones compartidas por los scripts (no se ejecuta solo: los otros scripts lo cargan)

# En Git Bash (Windows) evita que las rutas que empiezan por / se conviertan en rutas de Windows
export MSYS_NO_PATHCONV=1

CLASE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CURSO="$(cd "$CLASE/../.." && pwd)"

ok()    { printf '  ✔ %s\n' "$1"; }
mal()   { printf '  ✘ %s\n' "$1"; }
duda()  { printf '  ? %s\n' "$1"; }
titulo(){ printf '\n== %s ==\n' "$1"; }

# codigo URL [opciones de curl]  → solo el código HTTP
codigo() { curl -s -o /dev/null -w '%{http_code}' --max-time 10 "$@"; }
