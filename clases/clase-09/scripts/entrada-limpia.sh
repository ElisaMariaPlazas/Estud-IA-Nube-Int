#!/usr/bin/env bash
# Clase 9 · Una entrada limpia: descarga el proyecto en una carpeta nueva, tal como lo vería
# alguien que nunca lo ha usado. Solo llega lo que está en Git: ni tu .env, ni tus imágenes
# construidas, ni los archivos que olvidaste subir.
#
# Uso:  bash scripts/entrada-limpia.sh                       → el repositorio del curso (lo que tienes en Git)
#       bash scripts/entrada-limpia.sh URL_DE_TU_FORK [RAMA_O_ETIQUETA]
# Para mirar solo una carpeta del repositorio:  SOLO=proyectos/mercado-raices bash scripts/entrada-limpia.sh URL
# Deja la copia en clases/clase-09/entrada-limpia/<nombre> (esa carpeta no se sube a Git).
set -euo pipefail
source "$(dirname "$0")/comun.sh"

ORIGEN="${1:-$CURSO}"
REF="${2:-}"
NOMBRE="$(basename "${ORIGEN%.git}")"
[ "$ORIGEN" = "$CURSO" ] && NOMBRE="curso"
DESTINO="$CLASE/entrada-limpia/$NOMBRE"

titulo "Entrada limpia de $ORIGEN"
rm -rf "$DESTINO"
mkdir -p "$CLASE/entrada-limpia"
if [ -n "$REF" ]; then
  git clone --quiet --depth 1 --branch "$REF" "$ORIGEN" "$DESTINO"
else
  # Un repositorio local se copia con --no-local para que no reuse nada de tu carpeta de trabajo
  if [ -d "$ORIGEN/.git" ]; then git clone --quiet --no-local "$ORIGEN" "$DESTINO"; else git clone --quiet --depth 1 "$ORIGEN" "$DESTINO"; fi
fi

cd "$DESTINO"
echo "  Carpeta:  $DESTINO"
echo "  Versión:  $(git log -1 --format='%h · %ad · %s' --date=format:'%Y-%m-%d %H:%M')"
echo "  Rama:     $(git rev-parse --abbrev-ref HEAD)"
etiqueta="$(git describe --tags --exact-match 2>/dev/null || true)"
echo "  Etiqueta: ${etiqueta:-(ninguna: anota el commit de arriba como la versión revisada)}"
echo "  Revisado: $(date -u '+%Y-%m-%d %H:%M UTC')"

titulo "Lo que NO llegó (porque no está en Git)"
faltan=0
while IFS= read -r compose; do
  d="$(dirname "$compose")"
  # env_file: .env   (forma corta de Compose)
  for f in $(sed -nE 's/^[[:space:]]*env_file:[[:space:]]*([^[:space:]#]+).*/\1/p' "$compose"); do
    if [ ! -e "$d/$f" ]; then
      printf '  ✘ %s pide %s y no existe en la copia limpia\n' "${compose#./}" "$f"
      faltan=$((faltan+1))
    fi
  done
done < <(find "${SOLO:-.}" -name 'compose*.y*ml' -not -path '*/.git/*' 2>/dev/null)
[ "$faltan" -eq 0 ] && echo "  (ningún archivo de Compose pide un .env que falte)"
echo
echo "Ahora sigue el README de la copia limpia AL PIE DE LA LETRA, sin usar lo que sabes."
echo "Anota en tu acta (plantillas/acta-de-auditoria.md) cada paso: lo que decía, lo que hiciste y lo que pasó."
