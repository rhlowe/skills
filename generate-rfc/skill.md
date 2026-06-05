---
name: generate-rfc
description: >
  Generate an RFC document from one or more planning markdown files or a whole directory, using the
  RFC template at ./rfc-template.md. Interactively asks where to save
  the output, whether to include Stage 2, and whether to include Alternatives Considered.
  Use when user says "generate an RFC", "create an RFC", "write an RFC", or invokes /generate-rfc.
  Examples: /generate-rfc /path/to/plans/   /generate-rfc plan-a.md plan-b.md
---

Generate an RFC from a set of planning markdown files by reading them, asking a few clarifying questions, and writing a structured RFC that follows the template.

## Steps

### 1. Resolve the input files

Parse `args` — it may contain:
- **A single directory path** — use all `.md` files in that directory (excluding `*.feedback.md`)
- **One or more file paths** — use exactly those files
- **A mix** — treat each token: if it resolves to a directory, expand it; if it resolves to a file, use it directly
- **Nothing** — look for a `plan/` or `plans/` directory under the current working directory. If none found, ask the user for the path or files.

Resolve all paths to absolute paths. Verify each exists — error on any missing path. Deduplicate the final file list. Exclude any `*.feedback.md` files.

### 2. Read the RFC template

Read `/Users/payitrob/Code/_files/rfc-template.md`. This defines the required structure (Stage 1: Summary, Motivation, Solution Overview; Stage 2: Proposed Implementation; Optional: Alternatives Considered, Open Questions).

### 3. Read all plan files

Read each resolved file. Build up a combined understanding of:
- The problem being solved and why
- The proposed solution and approach
- Implementation phases and steps
- Risks, dependencies, open questions
- Any ADRs or decision records

### 4. Ask clarifying questions

Ask the user three questions in a single AskUserQuestion call:

**Q1 — Save location** (header: "Save location")
Options: the directory of the first input file, the repo root, `/Users/payitrob/Code/_files`, or "Somewhere else — you'll provide the path"

**Q2 — RFC scope** (header: "RFC scope")
Options:
- "Stage 1 + Stage 2 (full)" — include complete proposed implementation detail
- "Stage 1 only" — summary, motivation, solution overview; save Stage 2 for after feedback

**Q3 — Alternatives Considered** (header: "Alternatives")
Options: "Yes — include them" / "No — skip that section"

If the user chose "Somewhere else" for save location, ask a follow-up question for the path before proceeding.

### 5. Derive the RFC filename

The RFC filename is derived from the top-level `# Heading` of the generated document, lowercased, spaces replaced with hyphens, special characters (→, /, etc.) replaced with reasonable equivalents (e.g. `→` → `to`, `/` → `-`), with `.md` appended.

Example: `# React Native Upgrade 0.78 → 0.85.3 - RFC` → `react-native-upgrade-0.78-to-0.85.3-rfc.md`

### 6. Generate the RFC

Write the RFC following the template structure, populated from the plan files. Guidelines:

**Title**: `# <descriptive title> - RFC` — derive from the plan files' subject. Keep it specific (include version numbers, system names, etc.).

**Stage 1 — Summary**: 2–3 paragraphs. What the system is, what problem is being solved, what the proposal is at a high level.

**Stage 1 — Motivation**: The "why now" and "why this matters". Include:
- The forcing function or deadline (if any)
- Why the current state is unacceptable or unsustainable
- Consequences of inaction (concrete, not vague)
- Any existing bugs or failures that are already present

**Stage 1 — Solution Overview**: High-level description of the approach. Phase structure if applicable. What the solution achieves and what it explicitly does NOT achieve.

**Stage 2 — Proposed Implementation** (if requested): Detailed plan drawn from the phase/step documents. Include:
- Technology choices and versions
- Phase breakdown with deliverables
- Testing strategy (test tiers, automation approach)
- Rollback / failure strategy
- Resource allocation and external dependencies
- Any toolchain or environment requirements

**Optional — Alternatives Considered** (if requested): For each alternative, describe it and explain why it was rejected. Derive alternatives from anything the ADR or plan files explicitly ruled out, plus obvious approaches the reader would expect to see addressed (e.g. "do nothing", "full migration now", "big bang vs incremental").

**Optional — Open Questions**: Pull explicitly stated open questions from the plan files. Include anything marked "feedback requested", TBD timelines, or unresolved decisions.

**Style rules**:
- Write in full sentences and paragraphs for prose sections. Use tables and lists for structured data (toolchain requirements, phase tasks, test matrices).
- Do not invent facts. If information isn't in the plan files, omit it or note it as TBD.
- Preserve specific version numbers, dates, client names, and file paths from the source plans.
- Keep Stage 1 readable by non-technical stakeholders. Stage 2 can be fully technical.

### 7. Write the RFC file

Compute the full output path from the save location and derived filename. Write the file using the Write tool.

### 8. Report to user

Tell the user:
- Full path of the RFC written
- The RFC title
- A one-line summary of what Stage 1 covers
- Any open questions pulled into the RFC that may need resolution before sharing

## Error handling

- Directory not found: error with the path tried
- Specific file not found: list which files were missing and abort
- Template file not found at `/Users/payitrob/Code/_files/rfc-template.md`: warn the user and proceed using the known template structure from memory
- No `.md` files resolved after filtering (all were `.feedback.md` or none found): error and ask for the correct path or files
- Save location doesn't exist: ask the user to confirm or provide a different path
