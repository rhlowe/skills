# Claude Skills

Source of truth for shared Claude Code skills. `~/Code/skills` is always the canonical location.

## Skill locations

| Location | Purpose |
|---|---|
| `~/Code/skills/` | Git repo — shared/public skills only |
| `~/.agents/skills/` | All skills — shared + private (caveman, cavecrew, find-skills) |
| `~/.claude/skills/` | Symlinks to `~/.agents/skills/` entries |

Private skills (caveman, cavecrew, find-skills) live only in `~/.agents/skills/` and are never committed to this repo.

## First-time setup (new machine)

1. Clone the repo:
   ```sh
   git clone git@github.com:rhlowe/skills.git ~/Code/skills
   ```

2. Run the install script:
   ```sh
   ~/Code/skills/install.sh
   ```

This links skills into `~/.claude/skills/` and points `~/.agents/skills` at the repo.

## Migrating an existing machine

If `~/.agents/skills` is a real directory (not yet a symlink), run:

```sh
~/Code/skills/migrate.sh
```

This copies non-private skills into the repo, then replaces `~/.agents/skills` with a symlink to `~/Code/skills`. Skills on the skip list (caveman, cavecrew, find-skills, etc.) are never copied.

Commit and push what was migrated:

```sh
git add .
git commit -m "migrate: add skills from this machine"
git push
```

## Adding a new skill

### Shared skill (goes in the repo)

Drop the skill folder in `~/Code/skills/`, then:

```sh
ln -sfn ~/Code/skills/<name> ~/.claude/skills/<name>
git add <name>
git commit -m "add skill: <name>"
git push
```

On other machines: `git pull` then re-run `install.sh` or add the symlink manually.

### Private skill (local only)

Drop the skill folder directly in `~/.agents/skills/`. Add it to the `SKIP_LIST` in `migrate.sh` so it's never accidentally committed.

## How it works

- `~/.claude/skills/<name>` symlinks into `~/.agents/skills/<name>`
- After install/migrate, `~/.agents/skills` → `~/Code/skills` (shared skills resolve through)
- Private skills in `~/.agents/skills` are accessible but not tracked in git
- `.skill-lock.json` tracks skills installed from external GitHub repos
