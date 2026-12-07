---
name: avoid-ai-writing
description: >
  Check and rewrite text Claude writes on Rob's behalf so it does not carry the signs of AI writing
  catalogued in Wikipedia:Signs_of_AI_writing (puffery, "delve/tapestry/testament" vocabulary,
  rule of three, negative parallelisms, -ing tail clauses, em dashes, bold inline headers,
  chatbot sign-offs). Use whenever you write anything a human will read as Rob's words: commit
  messages, PR descriptions, PR and Jira comments, code comments, docs, READMEs, Slack messages,
  Lattice updates, emails, RFCs. Use it even when the user does not mention AI writing or style.
  Not for caveman-mode CLI replies to Rob himself.
---

Rob does not want what goes out under his name to read as machine-written. Reviewers and coworkers who spot these patterns discount the content, and the patterns usually mean the text is padded or vague anyway. Fixing the tells usually makes the writing shorter and more specific.

Source: https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing. A condensed catalog lives in `references/signs.md`. Read it the first time this skill fires in a session.

## Keep the snapshot fresh

The catalog is a snapshot of a wiki page that editors keep changing. Its frontmatter carries `last_updated` (YYYY-MM-DD) and `source` (`fetched` or `model-memory`).

Before using it, compare `last_updated` with today (`date +%F`). Refresh when it is more than 14 days old, or when `source` is not `fetched`:

1. Read the page with WebFetch, or the web-fetch agent if that is the tool on hand. Ask for every sign grouped by the page's own headings, with the example words and phrases, plus the section on indicators not to rely on.
2. Rewrite `references/signs.md` in the same shape: same frontmatter keys, one section per page heading, a line per sign, example phrases in quotes. Keep it condensed. Write it in ASCII and follow `~/AGENTS.md` Writing style.
3. Set `last_updated` to today and `source: fetched`.
4. Tell Rob in one line that the catalog was refreshed and what changed, if anything notable did. Do not commit or push. The file lives in his `~/Code/skills` repo and he commits it himself.

If the fetch fails or is denied, use the existing snapshot for this task, leave the frontmatter alone so the next run tries again, and say in one line that the catalog is stale. Never block the writing task on the refresh.

## Precedence

`~/AGENTS.md` Writing style wins wherever the two overlap or disagree. Its rules already cover several signs (ASCII punctuation only, no temporal openers like "Currently", first-person voice that names the actor, PR description shape). This skill adds the rest.

## Process

1. Write the draft for its purpose first. Say the specific thing: name the file, symbol, ticket, number, or person.
2. Check the draft against `references/signs.md`. Go section by section, not by grepping for single words. A word on the list is fine when it is the plain, literal word for the thing ("key" in a map, "landscape" orientation). The pattern is the problem, not the token.
3. Rewrite each hit. Don't swap in a synonym. That just moves the tell. Find the plain claim under it, or cut the sentence if there is none.
4. Re-read the result once as a skeptical coworker. If a sentence could appear unchanged in a different PR or a different company's update, it is filler.

## The fixes that matter most

- Use "is" and "has". Not "serves as", "stands as", "boasts", "features", "represents".
- Cut significance claims. No "plays a crucial role", "underscores the importance", "a testament to", "pivotal". State what happened and let the reader judge.
- Drop the -ing tail. "..., ensuring reliability" and "..., highlighting the need for X" are the most common tell. If the effect is real, give it its own sentence with a subject.
- Don't group in threes by reflex. Use the actual number of items, whether that is one, two, or four.
- No "not just X, but Y" or "It's not about X, it's about Y".
- No signposting: "It's worth noting", "Importantly", "In summary", "Overall", "Moreover", "Additionally" at sentence start.
- No vague attribution ("some argue", "experts say"). Name the source or drop it.
- Formatting: sentence-case headings, no bold for emphasis mid-paragraph, no `**Label:** text` bullet lists unless the venue's template asks for them, no emoji, no horizontal rules. ASCII punctuation only.
- No chatbot leftovers in the deliverable: "Certainly", "Great question", "I hope this helps", "Let me know if", "Here is the updated", knowledge-cutoff hedges, `[placeholder]` brackets.
- Don't hedge everything or praise the work. Rob's Lattice rule applies everywhere: no self-praise, hedge causes only where they are actually uncertain.

## What not to over-correct

The page itself warns that the presence of a listed word, good grammar, or formal tone proves nothing. Don't strip every transition or make the prose choppy to dodge a list. Plain, specific, and the right length beats "doesn't trip any detector".
