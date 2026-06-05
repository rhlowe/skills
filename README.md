# Claude Skills

Source of truth for Claude Code skills. `~/Code/skills` is always the canonical location.

## First-time setup (new machine)

1. Clone the repo:
   ```sh
   git clone git@github.com:rhlowe/skills.git ~/Code/skills
   ```

2. Run the install script:
   ```sh
   ~/Code/skills/install.sh
   ```

That's it. Skills will be linked into `~/.claude/skills/` and `~/.agents/skills/`.

## Migrating an existing machine

Copy skills and lock file from `~/.agents` into this repo, then redirect:

```sh
cp -r ~/.agents/skills/* ~/Code/skills/
cp ~/.agents/.skill-lock.json ~/Code/skills/
rm -rf ~/.agents/skills
ln -s ~/Code/skills ~/.agents/skills
```

Commit and push:

```sh
cd ~/Code/skills
git add .
git commit -m "initial: claude skills"
git push
```

## How it works

- `~/.claude/skills/<name>` → `~/.agents/skills/<name>` → `~/Code/skills/<name>`
- No existing Claude symlinks need to change — the chain resolves automatically.
- `.skill-lock.json` tracks skills installed from external GitHub repos.

## Adding a new skill

Drop the skill folder in `~/Code/skills/`, then link it:

```sh
ln -sfn ~/Code/skills/<name> ~/.claude/skills/<name>
git add <name>
git commit -m "add skill: <name>"
git push
```

On other machines: `git pull` in `~/Code/skills/`, then re-run `install.sh` or manually add the symlink.
