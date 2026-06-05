#!/bin/sh
# New machine setup. Run after cloning ~/Code/skills.

set -e

SKILLS_DIR="$HOME/Code/skills"

# Wire .agents/skills -> this repo
mkdir -p "$HOME/.agents"
cp "$SKILLS_DIR/.skill-lock.json" "$HOME/.agents/" 2>/dev/null || true
ln -sfn "$SKILLS_DIR" "$HOME/.agents/skills"

# Link each skill into ~/.claude/skills/
mkdir -p "$HOME/.claude/skills"
for skill in "$SKILLS_DIR"/*/; do
  [ -d "$skill" ] || continue
  name=$(basename "$skill")
  ln -sfn "$SKILLS_DIR/$name" "$HOME/.claude/skills/$name"
  echo "linked: $name"
done

echo "Done."
