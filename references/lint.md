# Lint check

Part of the red-pen skill. The core rules in `SKILL.md` apply here too.

The linter is a guide. It is not a measuring stick or an absolute rule. It catches the mechanical patterns fast, so you do not have to eyeball them. It does not judge the writing. Delivering clean prose is still your job. Use the first option that works:

1. If `red-pen-lint` is on the PATH, run `red-pen-lint <file>`.
2. If Go is installed, run `go run github.com/TheFynx/red-pen/cmd/red-pen-lint@latest <file>`. The first run needs network access to download the module.
3. From a clone of this repo, run `go run ./cmd/red-pen-lint <file>`. This works offline.

If none of these work, that is fine. Do not skip the self-check. Run the [self-check](../SKILL.md#self-check-before-delivery) by hand. Tell the user the linter did not run, and why. Example: "Go is not installed." Give them the install command: `go install github.com/TheFynx/red-pen/cmd/red-pen-lint@latest`.

The linter reads files. To lint a platform doc or a draft, write it to a temporary `.md` file first.

It reports two severities:

**Violations** are mechanical pattern hits:

- Punctuation: em dashes, ` -- ` and unspaced `--` typed as a dash, en dashes used as a dash, and semicolons. En dashes in number ranges such as "1–5" pass.
- Words: banned modals, minimizing words, cheerleading, AI slop vocabulary, and promotional words.
- Phrases: formulaic transitions and compulsive summaries.
- Style: bolded-term-colon-definition patterns (colon inside the bold or right after it), contractions, and sentence length. The pattern check skips notice blockquotes and list labels in bold. A bold label that ends in a period is fine, as in "**Write mode (default).**".

**Findings** are word-swap candidates from `references/word-swaps.md`:

- A finding names the word and the line. It is a suggestion, not a defect. Do not treat it as a ban.
- Apply the swap when the simpler word carries the same meaning.
- Keep the word when it names the technical thing in context: compiler or SQL optimization, a product name, or a Technical terms entry.
- To remove a kept word from the report, add an ignore directive around the text (see [Ignore a line or region](#ignore-a-line-or-region)).

Sentence length uses 20 words for numbered list items, because those are steps. A sentence that wraps across lines counts as one. Everything else uses 25 words. Word checks and sentence length also run on table cells. Headings skip the word checks.

It skips YAML frontmatter, fenced code blocks (backticks or tildes), indented code blocks, inline code, HTML blocks, HTML tags, and HTML comments.

Exit code 0 means no mechanical violations. Exit code 1 means violations. Neither means the writing is good or bad. Read each hit and decide:

- The hit is right: fix the text.
<!-- red-pen-ignore-next-line -->
- The hit is wrong, such as "just" in "a just cause": keep the text.
- The fix loses a relevant fact or changes the meaning: keep the text and tell the user.

Never change the meaning to get a clean run. Then run the self-check. The self-check is the delivery gate.

**What the linter cannot see.** Do not rely on it alone. It cannot catch:

- Whether a sentence is true, specific, or in the right place.
- Rule-of-three stacks, negative parallelisms, false ranges, hedging, and vague attribution. These are rules here, but regexes cannot judge them.
- Whether a step names the real command, file, or value. It only counts words.
- Tone, structure, and reader fit: is this page for a beginner or an expert, and does it say the right thing first.
- Anything inside code blocks, inline code, HTML, frontmatter, or ignored regions. That content is skipped on purpose, not judged.

For a ticket, the linter also checks required sections, title length, empty sections, and leftover placeholders. It turns these checks on when the file covers three sections of one ticket type. Pass `--ticket` or `--ticket=<type>` to force them. See `references/tickets.md`.

For personal writing in "Keep my voice" mode, add `--voice personal`. This skips the contraction, modal, minimizing-word, semicolon, em-dash, and sentence-length checks. All other checks still run.

```bash
red-pen-lint --voice personal README.md
```

## Ignore a line or region

Some text must keep a flagged word. Examples are a quoted error message, a UI label, a technical use, or a style guide that names the banned words. Mark that text so the linter skips it. Each directive goes on its own line.

```markdown
<!-- red-pen-ignore-next-line -->
The installer prints "You should restart now."

<!-- red-pen-ignore-start -->
Do not write "simply", "just", or "easily."
<!-- red-pen-ignore-end -->
```

Use these only when the text cannot change, or when the hit is a false positive. A false positive is a technical use of a word, or prose you did not write. Do not use them to hide your own prose from the linter.
