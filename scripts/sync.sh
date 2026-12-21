#!/usr/bin/env bash
# Sincroniza cada carpeta copiada con su origen upstream.
#
# Garantías de seguridad:
#  - Cada origen se clona primero a un directorio temporal.
#  - Solo si el clon termina bien y trae archivos se copian los ficheros a la carpeta.
#  - Si el origen no está disponible, la carpeta NO se toca.
#  - Nunca se borran archivos locales (no hay --delete): solo se añaden o actualizan.
#  - Si existe overlays/<carpeta>.md, su contenido se añade al final del README.md
#    de la copia tras cada sincronización (así las notas propias sobreviven al cp).
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCES="$ROOT/sources.txt"
status=0

while IFS='|' read -r folder upstream; do
  # Ignora líneas vacías y comentarios
  [[ -z "${folder// }" || "$folder" == \#* ]] && continue

  tmp="$(mktemp -d)"
  if ! GIT_LFS_SKIP_SMUDGE=1 git clone --depth 1 --quiet "$upstream" "$tmp/src" 2>/dev/null; then
    echo "::warning::Origen no disponible: $upstream. La carpeta '$folder' queda intacta."
    rm -rf "$tmp"
    status=1
    continue
  fi

  if [[ -z "$(find "$tmp/src" -path '*/.git' -prune -o -type f -print -quit)" ]]; then
    echo "::warning::El origen $upstream está vacío. La carpeta '$folder' queda intacta."
    rm -rf "$tmp"
    status=1
    continue
  fi

  rm -rf "$tmp/src/.git"
  mkdir -p "$ROOT/$folder"
  cp -a "$tmp/src/." "$ROOT/$folder/"
  overlay="$ROOT/overlays/$folder.md"
  if [[ -f "$overlay" ]]; then
    # El cp acaba de refrescar README.md desde el origen, así que añadir aquí no duplica nada.
    cat "$overlay" >> "$ROOT/$folder/README.md"
  fi
  echo "Sincronizado: $folder <- $upstream"
  rm -rf "$tmp"
done < "$SOURCES"

exit "$status"
