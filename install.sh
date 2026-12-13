#!/usr/bin/env bash
# Instala la skill OptiClaude para Claude Code (macOS / Linux).
#   ./install.sh            -> enlaza la skill y crea tu perfil local
#   ./install.sh --global   -> además agrega una línea a ~/.claude/CLAUDE.md
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"
claude="$HOME/.claude"
destino="$claude/skills/opticlaude"
local_dir="$claude/opticlaude-local"

mkdir -p "$claude/skills"
if [ -L "$destino" ]; then
  echo "Ya existe el enlace: $destino"
elif [ -e "$destino" ]; then
  echo "Ya existe una carpeta real en $destino. Muévela o bórrala y vuelve a correr el instalador." >&2
  exit 1
else
  ln -s "$repo/skill" "$destino"
  echo "Skill enlazada: $destino"
fi

mkdir -p "$local_dir/proyectos"
if [ -e "$local_dir/perfil.md" ]; then
  echo "Tu perfil local ya existe: $local_dir/perfil.md"
else
  cp "$repo/plantillas/perfil.md" "$local_dir/perfil.md"
  echo "Perfil local creado: $local_dir/perfil.md"
fi

if [ "${1:-}" = "--global" ]; then
  md="$claude/CLAUDE.md"
  if [ -f "$md" ] && grep -qF '<!-- opticlaude -->' "$md"; then
    echo "~/.claude/CLAUDE.md ya menciona opticlaude; no se cambió."
  else
    cat >> "$md" <<'EOF'

<!-- opticlaude -->
Al programar, depurar, probar o antes de hacer commit en cualquier proyecto, carga primero la skill `opticlaude`
y sigue su arranque (perfil en ~/.claude/opticlaude-local/perfil.md + memoria del proyecto). Al terminar cada
tarea, haz su retro y guarda lo aprendido como indica reference/aprender.md.
EOF
    echo "Agregado a $md"
  fi
fi

echo "Listo. Abre una sesión nueva de Claude Code para que la detecte."
