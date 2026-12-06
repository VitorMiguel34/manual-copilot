#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
COPILOT_DIR="${COPILOT_HOME:-$HOME/.copilot}"
mkdir -p "$COPILOT_DIR"
COPILOT_DIR="$(cd "$COPILOT_DIR" && pwd -P)"
STAMP="$(date +%Y%m%d-%H%M%S)-$$"
BACKUP_DIR="$COPILOT_DIR/manual-copilot-backups/$STAMP"
CHANGED=0

backup_and_copy() {
  local source="$1" destination="$2" relative
  if [ -L "$destination" ] || { [ -e "$destination" ] && [ ! -f "$destination" ]; }; then
    printf 'Erro: destino não é um arquivo comum: %s\n' "$destination" >&2
    return 1
  fi
  if [ -f "$destination" ] && cmp -s "$source" "$destination"; then
    return
  fi
  if [ -f "$destination" ]; then
    relative="${destination#"$COPILOT_DIR"/}"
    mkdir -p "$BACKUP_DIR/$(dirname "$relative")"
    cp -p "$destination" "$BACKUP_DIR/$relative"
    printf 'Backup: %s\n' "$relative"
  fi
  mkdir -p "$(dirname "$destination")"
  cp "$source" "$destination"
  CHANGED=1
}

copy_tree() {
  local source_dir="$1" destination_dir="$2" file relative
  while IFS= read -r -d '' file; do
    relative="${file#"$source_dir"/}"
    backup_and_copy "$file" "$destination_dir/$relative"
  done < <(find "$source_dir" -type f -print0)
}

backup_and_copy "$ROOT/.github/copilot-instructions.md" "$COPILOT_DIR/copilot-instructions.md"
copy_tree "$ROOT/.github/skills" "$COPILOT_DIR/skills"
copy_tree "$ROOT/.github/agents" "$COPILOT_DIR/agents"
copy_tree "$ROOT/templates" "$COPILOT_DIR/manual-copilot/templates"

if [ "$CHANGED" -eq 1 ]; then
  printf '\nInstalação concluída. Backups (se houver): %s\n' "$BACKUP_DIR"
else
  printf '\nA configuração já estava atualizada; nenhum arquivo foi alterado.\n'
fi
printf 'Abra uma nova sessão do Copilot CLI e confira com /skills e copilot instruction list.\n'
printf 'A opção includeCoAuthoredBy não foi alterada; consulte README.md para configurá-la.\n'
