#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)

SKILL_SOURCE="$SCRIPT_DIR/skill"
STEERING_SOURCE="$SCRIPT_DIR/kiro/steering/developer-focus.md"

KIRO_SKILLS_DIR="$HOME/.kiro/skills"
KIRO_STEERING_DIR="$HOME/.kiro/steering"
AGENTS_SKILLS_DIR="$HOME/.agents/skills"

SKILL_TARGET="$KIRO_SKILLS_DIR/developer-focus"
STEERING_TARGET="$KIRO_STEERING_DIR/developer-focus.md"
AGENTS_SKILL_TARGET="$AGENTS_SKILLS_DIR/developer-focus"

timestamp() {
  date +"%Y%m%d-%H%M%S"
}

backup_path() {
  target=$1
  printf "%s.backup.%s" "$target" "$(timestamp)"
}

install_symlink() {
  source=$1
  target=$2
  label=$3

  if [ ! -e "$source" ]; then
    echo "Missing source for $label: $source" >&2
    exit 1
  fi

  if [ -L "$target" ]; then
    current=$(readlink "$target")
    if [ "$current" = "$source" ]; then
      echo "$label already installed"
      return
    fi

    backup=$(backup_path "$target")
    mv "$target" "$backup"
    echo "$label existing symlink backed up: $backup"
  elif [ -e "$target" ]; then
    backup=$(backup_path "$target")
    mv "$target" "$backup"
    echo "$label existing file/directory backed up: $backup"
  fi

  ln -s "$source" "$target"
  echo "$label installed: $target -> $source"
}

mkdir -p "$KIRO_SKILLS_DIR" "$KIRO_STEERING_DIR" "$AGENTS_SKILLS_DIR"

install_symlink "$SKILL_SOURCE" "$SKILL_TARGET" "Kiro skill"
install_symlink "$STEERING_SOURCE" "$STEERING_TARGET" "Kiro steering"
install_symlink "$SKILL_SOURCE" "$AGENTS_SKILL_TARGET" "Copilot skill"

echo
echo "Installed Developer Focus:"
echo "- Kiro skill: $SKILL_TARGET"
echo "- Kiro steering: $STEERING_TARGET"
echo "- Copilot skill: $AGENTS_SKILL_TARGET"
