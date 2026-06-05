#!/bin/sh
# Migrate existing ~/.agents/skills into this repo.
# Run once on a machine that already has skills installed.

set -e

SKILLS_DIR="$HOME/Code/skills"

if [ ! -d "$HOME/.agents/skills" ] || [ -L "$HOME/.agents/skills" ]; then
  echo "Nothing to migrate — ~/.agents/skills is already a symlink or missing."
  exit 0
fi

echo "Copying skills..."

# Skills that stay in ~/.agents/skills only — never copied into the git repo
SKIP_LIST="
  skills
  caveman
  caveman-commit
  caveman-compress
  caveman-help
  caveman-review
  caveman-stats
  cavecrew
  find-skills
"

in_skip_list() {
  case "$SKIP_LIST" in
    *"$1"*) return 0 ;;
    *) return 1 ;;
  esac
}

for item in "$HOME/.agents/skills/"* "$HOME/.agents/skills/".[!.]*; do
  [ -e "$item" ] || continue
  in_skip_list "$(basename "$item")" && continue
  cp -rn "$item" "$SKILLS_DIR/"
done

echo "Copying .skill-lock.json..."
cp -n "$HOME/.agents/.skill-lock.json" "$SKILLS_DIR/" 2>/dev/null || true

echo "Redirecting ~/.agents/skills -> $SKILLS_DIR"
rm -rf "$HOME/.agents/skills"
ln -s "$SKILLS_DIR" "$HOME/.agents/skills"

echo "Done. Commit and push ~/Code/skills to sync to other machines."
