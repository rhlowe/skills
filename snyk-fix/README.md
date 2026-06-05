# snyk-fix

Run Snyk security scan (matching CI `--severity-threshold=high`) and fix all high/critical vulnerabilities.

## What it does

1. Runs `snyk test --severity-threshold=high` — same threshold as GitHub Actions CI
2. Parses vulnerabilities grouped by package and severity
3. Fixes each one in priority order: direct upgrade → `npm audit fix` → `snyk fix` → manual version bump → code change
4. Re-scans after each batch to verify fixes
5. Reports what was fixed and what (if anything) remains unfixable

For workspace/monorepo projects (repos with `"workspaces"` in package.json), adds `--all-projects` automatically.

## How to invoke

```
/snyk-fix
```

Also triggers on: "run snyk", "snyk fix", "fix snyk issues", "snyk scan", "fix security vulnerabilities".

## Requirements

- Snyk CLI installed globally (`npm install -g snyk`) or available via `npx snyk`
- Authenticated: `snyk auth` (or `SNYK_TOKEN` env var)

## Example session

```
/snyk-fix

→ Scanning... found 3 high vulnerabilities
  - lodash@4.17.15: Prototype Pollution (CVE-2021-23337) — fixedIn: 4.17.21
  - axios@0.21.1: SSRF (CVE-2021-3749) — fixedIn: 0.21.2
  - node-fetch@2.6.1: ReDOS (CVE-2022-0235) — fixedIn: 2.6.7

→ Fixing lodash: npm install lodash@4.17.21 ✓
→ Fixing axios: npm install axios@0.21.2 ✓
→ Fixing node-fetch: npm install node-fetch@2.6.7 ✓

→ Re-scanning... ✓ No high/critical vulnerabilities found
```

## See also

- [`SKILL.md`](./SKILL.md) — full LLM-facing instructions
