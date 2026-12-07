---
last_updated: 2026-12-07
source: model-memory
page: https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing
---

# Signs of AI writing (condensed)

Written from model knowledge of the page, not a live fetch. The skill replaces it with a fetched copy on first use.

## Content

- Undue emphasis on significance or legacy. "stands as a testament", "plays a vital/significant/crucial/pivotal role", "underscores its importance", "reflects broader trends", "enduring legacy", "indelible mark", "watershed moment", "key turning point", "deeply rooted", "setting the stage for", "evolving landscape", "focal point", "marks a shift".
- Promotional or travel-brochure tone. "rich cultural heritage", "breathtaking", "stunning natural beauty", "nestled", "in the heart of", "vibrant", "boasts", "renowned", "groundbreaking", "must-visit", "commitment to excellence".
- Editorializing and signposting. "It's important to note/remember", "It is worth noting", "Notably", "Importantly", "No discussion of X would be complete without".
- Superficial analysis in -ing tail clauses. "..., highlighting", "..., emphasizing", "..., ensuring", "..., reflecting", "..., showcasing", "..., contributing to", "..., underscoring".
- Vague attribution and weasel words. "Industry reports suggest", "Observers have noted", "Some critics argue", "Experts say", with no named source.
- Media-coverage padding. Lists of outlets that covered the subject to assert importance.
- "Challenges and future prospects" boilerplate. "Despite its success, X faces several challenges", "Future outlook", ending on a hopeful forecast.
- Speculation to fill gaps. "While specific details are limited, it is likely that...", "is believed to".

## Language and grammar

- AI vocabulary that clusters in LLM text. additionally, align with, bolster, crucial, delve, emphasize, enduring, enhance, foster/fostering, garner, highlight (verb), interplay, intricate/intricacies, key (adjective), landscape (abstract), meticulous, navigate (abstract), pivotal, realm, robust, seamless, showcase, tapestry (abstract), testament, underscore (verb), valuable, vibrant.
- Copula avoidance. "serves as", "stands as", "functions as", "represents", "marks", "boasts", "features", "offers" where "is" or "has" would do.
- Negative parallelism. "Not only X, but also Y", "It's not just X, it's Y", "not X, but rather Y".
- Rule of three. Reflexive triplets of adjectives, nouns, or clauses.
- Elegant variation. Cycling synonyms for the same subject to avoid repeating a word.
- False ranges. "from X to Y" where X and Y are not ends of a real scale.
- Transition overuse. "Moreover", "Furthermore", "Additionally", "In addition", "On the other hand" opening sentence after sentence.
- Section or closing summaries. "In summary", "In conclusion", "Overall", "Ultimately", restating what was just said.

## Style and formatting

- Title Case Headings.
- Excessive boldface for emphasis, often on key phrases mid-sentence.
- Inline-header vertical lists. Bullets shaped `**Label:** sentence` everywhere.
- Em dash overuse, often unspaced, where a comma, colon, or parens fits.
- Curly quotes and apostrophes mixed into otherwise plain text.
- Emoji as bullets or section markers.
- Markdown in a venue that does not render it (bold asterisks, `##` headings, horizontal rules in wikitext, email, or Slack where it shows raw).
- Overlong, uniform paragraphs. Every paragraph the same length and shape.

## Communication meant for the prompter

- Chatbot openers and closers. "Certainly!", "Of course!", "Great question", "Here is a...", "I hope this helps", "Let me know if you'd like", "Would you like me to...".
- Knowledge-cutoff hedges. "As of my last knowledge update", "as of [date]", "up to my training data".
- Sycophancy or flattery toward the reader.
- Placeholders left in. "[insert source]", "[Your Name]", "Subject:" lines, template brackets, "2025-XX-XX".
- Refusal or disclaimer text pasted into the output.

## Markup and citations

- Chatbot tracking artifacts. `utm_source=chatgpt.com`, `oaicite`, `contentReference`, `turn0search0`, `:contentReference[oaicite:0]`.
- Fabricated or broken references. Invalid DOIs or ISBNs, dead or invented URLs, real titles with wrong authors, citations that do not support the sentence.
- Markdown syntax inside wikitext or other non-Markdown formats.
- Abrupt cutoffs or a sudden change of voice partway through.

## Not reliable on their own

- One listed word, or several in isolation. Humans use them too.
- Good grammar, formal register, or blandness.
- AI-detector scores. They give false positives and negatives.
- Non-native English patterns, which get mistaken for AI text.
- Judge clusters of signs together with context, not single hits.
