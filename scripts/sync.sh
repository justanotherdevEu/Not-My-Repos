#!/usr/bin/env bash
# Sincroniza cada carpeta con el HISTORIAL COMPLETO de su origen upstream.
#
# Cómo funciona (git subtree merge, sin copias planas):
#  - Primera vez: el historial completo del origen se importa bajo la carpeta.
#    El commit lleva la marca "Subtree-Import: <carpeta>". Las copias planas
#    anteriores se quitan (su historial sigue en git).
#  - Cada ejecución: fetch del origen completo + "merge -X subtree=<carpeta>".
#    Cada commit del origen entra con su autor, fecha y mensaje originales.
#  - Archivos que el origen borró: se RESTAURAN en la carpeta con su última
#    versión (commit "Conservar archivos eliminados en el origen"), y además
#    siguen en el historial. Así la copia conserva todo lo que tuvo.
#
# Garantías de seguridad:
#  - Si el origen no está disponible o está vacío, la carpeta NO se toca.
#  - Si el merge choca con algo que no sea el README con nota propia, se aborta
#    (git merge --abort) y se avisa. Nunca se reescribe el historial propio.
#  - Si existe overlays/<carpeta>.md, su contenido se añade al final del README.md
#    de la carpeta, una sola vez, como commit propio.
#
# Variables opcionales (para pruebas):
#  - SOURCES_FILE: fichero de orígenes alternativo (por defecto sources.txt).
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCES="${SOURCES_FILE:-$ROOT/sources.txt}"
status=0
TMPDIR_SYNC="$(mktemp -d)"
trap 'rm -rf "$TMPDIR_SYNC"' EXIT

# Identidad para los commits de merge, importación y restauración (Actions la define igual).
: "${GIT_AUTHOR_NAME:=github-actions[bot]}"
: "${GIT_AUTHOR_EMAIL:=41898282+github-actions[bot]@users.noreply.github.com}"
: "${GIT_COMMITTER_NAME:=$GIT_AUTHOR_NAME}"
: "${GIT_COMMITTER_EMAIL:=$GIT_AUTHOR_EMAIL}"
export GIT_AUTHOR_NAME GIT_AUTHOR_EMAIL GIT_COMMITTER_NAME GIT_COMMITTER_EMAIL

git_in() { git -C "$ROOT" "$@"; }

warn() { echo "::warning::$1"; status=1; }

# Commit con un asunto y una lista de rutas en el cuerpo. Usa -F: con miles de rutas,
# -m superaría el límite de argumentos del sistema.
commit_list() {  # $1 asunto, $2 fichero con una ruta por línea
  local msg="$TMPDIR_SYNC/msg"
  { printf '%s\n\n' "$1"; cat "$2"; } > "$msg"
  git_in commit -q -F "$msg"
}

# Restaura en <carpeta> las rutas que el origen borró en <rango> (última versión antes
# del borrado), solo si ya NO existen en el origen (<up>).
# <rango>: "<up>" (todo el historial) o "<base>..<up>" (solo lo nuevo).
restore_upstream_deletions() {
  local folder="$1" up="$2" range="$3"
  local -A del_of=()
  local cur="" line p del
  local list="$TMPDIR_SYNC/restored" paths="$TMPDIR_SYNC/restored-paths"

  # Una sola pasada por el historial: la primera vez que aparece una ruta borrada es su último borrado.
  while IFS= read -r line; do
    if [[ "$line" == @@* ]]; then cur="${line#@@}"; continue; fi
    [[ -z "$line" ]] && continue
    [[ -n "${del_of[$line]+x}" ]] || del_of["$line"]="$cur"
  done < <(git_in log --format='@@%H' --name-only --no-renames --diff-filter=D $range)

  : > "$list"; : > "$paths"
  for p in "${!del_of[@]}"; do
    git_in cat-file -e "$up:$p" 2>/dev/null && continue          # sigue existiendo en el origen
    del="${del_of[$p]}"
    git_in cat-file -e "$del^:$p" 2>/dev/null || continue         # sin versión anterior que recuperar
    mkdir -p "$ROOT/$folder/$(dirname "$p")"
    git_in cat-file blob "$del^:$p" > "$ROOT/$folder/$p"
    printf '%s\0' "$folder/$p" >> "$paths"
    printf '%s\n' "$p" >> "$list"
  done

  [[ -s "$paths" ]] || return 0
  # -f: el .gitignore del propio origen puede ignorar rutas que sí tuvo.
  git_in add -f --pathspec-from-file="$paths" --pathspec-file-nul
  commit_list "Conservar archivos eliminados en el origen ($folder)" "$list"
}

# Restaura en <carpeta> los archivos locales que el árbol nuevo no trae (p. ej. copias
# planas antiguas), tomándolos de <base>. Su historial ya estaba en git.
keep_local_extras() {
  local folder="$1" base="$2"
  local paths="$TMPDIR_SYNC/extras-nul" list="$TMPDIR_SYNC/extras"

  git_in diff -z --name-only --no-renames --diff-filter=D "$base" HEAD -- "$folder" > "$paths"
  [[ -s "$paths" ]] || return 0
  git_in checkout -q "$base" --pathspec-from-file="$paths" --pathspec-file-nul || return 1
  tr '\0' '\n' < "$paths" > "$list"
  commit_list "Conservar archivos locales de $folder que el origen no tiene" "$list"
}

# Importa por primera vez el historial completo del origen bajo <carpeta>.
import_folder() {
  local folder="$1" up="$2" upstream="$3"
  local base; base="$(git_in rev-parse HEAD)"

  # Quita la copia plana anterior (su historial ya está en git).
  if [[ -n "$(git_in ls-files -- "$folder")" ]]; then
    git_in rm -r -q -- "$folder" || return 1
    git_in commit -q -m "Quitar copia plana de $folder antes de importar su historial" || return 1
  fi

  # Patrón estándar de "git subtree add": unir historias sin conflicto y poner el árbol bajo la carpeta.
  git_in merge -s ours --no-commit --allow-unrelated-histories -q "$up" >/dev/null 2>&1 || return 1
  git_in read-tree --prefix="$folder/" -u "$up" || return 1
  git_in commit -q -m "Importar historial de $folder" -m "Origen: $upstream" -m "Subtree-Import: $folder" || return 1

  keep_local_extras "$folder" "$base" || return 1
  restore_upstream_deletions "$folder" "$up" "$up"
}

# Trae los commits nuevos del origen bajo <carpeta>.
merge_folder() {
  local folder="$1" up="$2" upstream="$3"
  local overlay="$ROOT/overlays/$(basename "$folder").md"
  local prev_up; prev_up="$(git_in merge-base HEAD "$up")"

  if ! git_in merge -X subtree="$folder" --no-edit -q -m "Sincronizar $folder desde $upstream" "$up" >/dev/null 2>&1; then
    # Conflicto. Solo se resuelve si el único archivo en conflicto es el README con nota propia.
    local conflicts
    conflicts="$(git_in diff --name-only --diff-filter=U)"
    if [[ -f "$overlay" && "$conflicts" == "$folder/README.md" ]]; then
      git_in checkout -q --theirs -- "$folder/README.md" || return 1
      git_in add -- "$folder/README.md" || return 1
      git_in commit -q --no-edit || return 1
    else
      git_in merge --abort
      warn "Conflicto al sincronizar '$folder' con $upstream. Se aborta el merge y la carpeta queda como estaba. Archivos en conflicto: ${conflicts:-desconocido}"
      return 1
    fi
  fi

  restore_upstream_deletions "$folder" "$up" "$prev_up..$up"
}

# Añade la nota propia al README de la carpeta si todavía no la tiene.
apply_overlay() {
  local folder="$1"
  local overlay="$ROOT/overlays/$(basename "$folder").md"
  local readme="$ROOT/$folder/README.md"
  [[ -f "$overlay" ]] || return 0

  local marker
  marker="$(grep -m1 '^## ' "$overlay")"
  if [[ -f "$readme" ]] && grep -qF "$marker" "$readme"; then
    return 0
  fi

  cat "$overlay" >> "$readme"
  git_in add -- "$folder/README.md"
  git_in commit -q -m "Añadir nota de copia a $folder/README.md"
}

while IFS='|' read -r folder upstream; do
  # Ignora líneas vacías y comentarios
  [[ -z "${folder// }" || "$folder" == \#* ]] && continue

  # Historial completo del origen (no depth 1: sin historia no hay merge).
  if ! GIT_LFS_SKIP_SMUDGE=1 git_in fetch -q --no-tags "$upstream" HEAD 2>/dev/null; then
    warn "Origen no disponible: $upstream. La carpeta '$folder' queda intacta."
    continue
  fi
  up="$(git_in rev-parse FETCH_HEAD)"

  if [[ -z "$(git_in ls-tree -r --name-only "$up" | head -n 1)" ]]; then
    warn "El origen $upstream está vacío. La carpeta '$folder' queda intacta."
    continue
  fi

  # Detección por ORIGEN (no por carpeta): así mover una carpeta no obliga a reimportar.
  if [[ -n "$(git_in log -n 1 --format=%H --fixed-strings --grep="Origen: $upstream" 2>/dev/null)" ]]; then
    merge_folder "$folder" "$up" "$upstream" || { warn "Fallo al sincronizar '$folder'."; continue; }
  else
    if ! import_folder "$folder" "$up" "$upstream"; then
      warn "No se pudo importar el historial de '$folder'. Revisa el repo local: puede haber un merge a medias."
      continue
    fi
  fi

  apply_overlay "$folder" || warn "No se pudo añadir la nota propia a '$folder'."
  echo "Sincronizado: $folder <- $upstream"
done < "$SOURCES"

exit "$status"
