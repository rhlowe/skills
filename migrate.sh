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
cp -rn "$HOME/.agents/skills/." "$SKILLS_DIR/"

echo "Copying .skill-lock.json..."
cp -n "$HOME/.agents/.skill-lock.json" "$SKILLS_DIR/" 2>/dev/null || true

echo "Redirecting ~/.agents/skills -> $SKILLS_DIR"
rm -rf "$HOME/.agents/skills"
ln -s "$SKILLS_DIR" "$HOME/.agents/skills"

echo "Done. Commit and push ~/Code/skills to sync to other machines."
