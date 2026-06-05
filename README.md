# Claude Skills

Source of truth for shared Claude Code skills. `~/Code/skills` always canonical.

## Skill locations

| Location | Purpose |
|---|---|
| `~/Code/skills/` | Git repo — shared/public skills only |
| `~/.agents/skills/` | All skills — shared + private (caveman, cavecrew, find-skills) |
| `~/.claude/skills/` | Symlinks to `~/.agents/skills/` entries |

Private skills (caveman, cavecrew, find-skills) live only in `~/.agents/skills/`, never committed.

## First-time setup (new machine)

1. Clone repo:
   ```sh
   git clone git@github.com:rhlowe/skills.git ~/Code/skills
   ```

2. Run install script:
   ```sh
   ~/Code/skills/install.sh
   ```

Links skills into `~/.claude/skills/`, points `~/.agents/skills` at repo.

## Migrating an existing machine

If `~/.agents/skills` is real dir (not symlink), run:

```sh
~/Code/skills/migrate.sh
```

Copies non-private skills into repo, replaces `~/.agents/skills` with symlink to `~/Code/skills`. Skip list skills (caveman, cavecrew, find-skills, etc.) never copied.

Commit and push:

```sh
git add .
git commit -m "migrate: add skills from this machine"
git push
```

## Adding a new skill

### Shared skill (goes in repo)

Drop skill folder in `~/Code/skills/`, then:

```sh
ln -sfn ~/Code/skills/<name> ~/.claude/skills/<name>
git add <name>
git commit -m "add skill: <name>"
git push
```

Other machines: `git pull` then re-run `install.sh` or add symlink manually.

### Private skill (local only)

Drop skill folder in `~/.agents/skills/`. Add to `SKIP_LIST` in `migrate.sh` to avoid accidental commit.

## How it works

- `~/.claude/skills/<name>` symlinks into `~/.agents/skills/<name>`
- After install/migrate, `~/.agents/skills` → `~/Code/skills` (shared skills resolve through)
- Private skills in `~/.agents/skills` accessible but not git-tracked
- `.skill-lock.json` tracks skills installed from external GitHub repos