---
name: snyk-fix
description: >
  Run Snyk security scan and fix vulnerabilities at or above a given severity threshold.
  Accepts optional threshold param: low, medium, high, critical (default: high).
  Use when user says "run snyk", "snyk fix", "fix snyk issues", "snyk scan", or invokes /snyk-fix.
  Examples: /snyk-fix, /snyk-fix high, /snyk-fix medium
---

Resolve threshold from args (default `high`), then run `snyk test --severity-threshold=<threshold>` and fix every vulnerability at or above that level. This is an interactive fix loop — scan, fix, re-scan until clean.

## Threshold Parameter

Parse args for a severity level. Valid values (snyk's own levels): `low`, `medium`, `high`, `critical`. **Default: `high`.**

If user passes a value, use it verbatim as the `--severity-threshold` flag. If unrecognized value, warn and fall back to `high`.

Examples:
- `/snyk-fix` → `--severity-threshold=<threshold>`
- `/snyk-fix critical` → `--severity-threshold=critical`
- `/snyk-fix medium` → `--severity-threshold=medium`

## Setup

Use `npx snyk` for all commands — do not use a global snyk install. This ensures the latest version is always used.

For Node.js workspace repos (package.json has `"workspaces"`), add `--all-projects` to scan all packages.

### Authentication (required before any scan)

Check for an existing token first:
```bash
cat ~/.config/configstore/snyk.json 2>/dev/null | grep -q token && echo "authenticated" || echo "not authenticated"
```

If not authenticated, tell the user to open a terminal and run:
```
zsh -i -c "npx snyk auth"
```

**Critical:** Do NOT use the `!` prefix — that backgrounds the process, which causes a timeout because the local OAuth callback listener gets killed before the browser completes the flow. The command must run in the foreground of an interactive terminal. Do NOT attempt to run `snyk auth` yourself via a tool call. Stop and wait for the user to confirm authentication before proceeding with the scan.

## Scan Phase

Run the scan and capture full output:

```bash
zsh -i -c "npx snyk test --severity-threshold=<threshold> --json 2>&1" > snyk-output.json || true
# Also run human-readable for display:
zsh -i -c "npx snyk test --severity-threshold=<threshold> 2>&1" | tee snyk-report.txt || true
```

For workspace repos:
```bash
zsh -i -c "npx snyk test --severity-threshold=<threshold> --all-projects --json 2>&1" > snyk-output.json || true
```

Show the user a summary: count of vulnerabilities by severity, grouped by package.

## Fix Strategy (in order)

For each vulnerability, attempt fixes in this priority order:

### 0. Diagnose the dep chain first

Before attempting any fix, verify what's actually installed vs. what's required:

```bash
zsh -i -c "npm ls <vulnerable-package> 2>&1"
```

If the installed version doesn't match what snyk's output expects (e.g., snyk reports `pkg@5.x` but `npm ls` shows `pkg@3.x`), the lock file is stale. Run `npm install` to reconcile it before doing anything else — the lock update alone may resolve the vulnerability.

Also check if the vulnerable package is pinned in the `overrides` section of `package.json`. An `overrides` entry that caps the version range below the safe threshold is the root cause in that case — update the range there first, then `npm install`.

### 1. Direct upgrade via npm

If snyk suggests an upgrade path:
```bash
zsh -i -c "npm install <package>@<safe-version>"
```

Check `snyk test` output for `fixedIn` field — that's the minimum safe version. Always upgrade to the minimum safe version or latest minor (whichever is smaller semver jump to minimize breakage).

### 2. npm audit fix

```bash
zsh -i -c "npm audit fix"
# For breaking changes only if needed:
zsh -i -c "npm audit fix --force"  # confirm with user first
```

### 3. snyk fix (if available)

```bash
zsh -i -c "npx snyk fix"
```

### 4. Manual package.json version bump

If automated tools can't resolve it:
- Read `package.json`
- Check the `overrides` section — if the vulnerable transitive dep is pinned there to a range that excludes safe versions, that override is the root cause. Update the range to allow a safe version.
- Otherwise update the direct dep's version range to exclude vulnerable versions
- Run `npm install` to apply

### 5. Code changes

For vulnerabilities in the project's own code (not dependencies): read the affected file, understand the vulnerability, apply the fix (sanitize input, update API usage, etc.).

## Verify Phase

After each batch of fixes, re-run the scan:
```bash
zsh -i -c "npx snyk test --severity-threshold=<threshold> 2>&1"
```

Repeat until exit code 0 (no high/critical vulns). If a vuln has no fix available, document it clearly and move on — do not block on unfixable transitive deps.

## Unfixable Vulnerabilities

If a vulnerability has no upgrade path and is a transitive dependency:
1. Check if the vulnerable code path is actually reachable in this project
2. If unreachable: note it and skip
3. If reachable: escalate to user — options are (a) wait for upstream fix, (b) replace the dependency

Never add `.snyk` ignore entries without user confirmation.

## Output Format

After completing:
- List all vulnerabilities that were fixed (package, from-version, to-version)
- List any that remain unfixed and why
- Show final `snyk test` exit status

## Cleanup

Remove temporary output files: `rm -f snyk-output.json snyk-report.txt`
