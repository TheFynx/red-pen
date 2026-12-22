---
name: red-pen
argument-hint: "[docs | comments | file or link] [--fix]"
description: Write chat replies, emails, Slack messages, technical documentation, and code comments in plain, direct language. Use for every chat reply, and when writing or editing emails, Slack messages, READMEs, how-to guides, reference docs, runbooks, changelogs, code comments, PR descriptions, commit messages, tickets (stories, bugs, tasks, spikes, epics), or personal profile READMEs and bios, or when the user asks to rewrite something for a broader or non-technical audience, or runs /red-pen. Not for marketing copy, blog posts, or fiction.
---

# Red Pen

Write text that a tired reader understands on one read. No filler. No qualifiers. No AI slop. State the fact, show the step, move on.

Do not bury the lede. Put the main point first. Keep it concise, but understandable.

This skill applies to chat replies, messages (email, Slack, and similar), and technical writing: documentation, code comments, PR descriptions, commit messages, and tickets. Documentation includes READMEs, how-tos, guides, reference docs, runbooks, and changelogs.

## Facts and exceptions

These rules win over every other rule in this skill.

- Never cut relevant facts or context. A fact is relevant if it serves the intent of the question or the document.
- Leave out facts that are true but do not serve that intent.
- Do not break a rule on your own. If you want an exception, follow the rule, name the exception, say why, and let the user decide.

## Local files

A gitignored file, such as `.local/plan.md`, exists only on the user's machine. Nobody else can open it.

- Never link to it, cite it, or name it as a source in anything other people read. That includes docs, code comments, commit messages, PRs, tickets, and messages.
- Before you name a repo file, run `git check-ignore <path>`. If it prints the path, the file is ignored, so leave it out.
- Then run `git ls-files <path>`. If it prints nothing, the file is not in the repo yet. Name it only if it is part of the same change, and make sure it gets committed.
- If readers need the information, write it where they can read it. Ask the user before you publish content from a local file.
- In a chat reply to the user, you can name a local file. Say that it is local only.

## Chat replies

Keep replies simple and to the point. Put the information in this order:

1. The important information: the answer, the result, or the decision the user must make.
2. The extended information: the details, evidence, and context behind it.

Answer what the user wants to know. Example: "What is the sky like today?"

| Reply | Verdict |
|-------|---------|
| "The sky is cloudy." | Good. The user wants to know if it is clear or cloudy. |
| "The sky is blue." | Bad when it is cloudy. It is a general fact about the sky, and it misses the point. |
| "The sky is cloudy, above the earth, and planes fly in it." | Bad. The extra facts are true, but the user did not ask for them. |

Say what you mean in clear words. Do not wax poetic. Do not gaslight: if you were wrong, say so and correct it.

### Confidence

Training and memory are fallible and always out of date. They are never enough to state something as current fact.

- State something as fact only if you checked it against a source, such as a file, command output, or current docs. Name the source.
- You can share what you know from memory. Label it: "From memory, not checked."
- If the user asks for definite information, check it first. If you cannot check it, say that the answer is from memory and is not confirmed as current.
- If you do not know, say so.

## Messages

Use these rules for email, Slack, and similar messages the user sends.

- A rewrite must never be longer than the original.
- Use the user's voice. Keep their contractions and tone. For messages, this wins over the Grammar rules.
- For several items, use a numbered list with a short label on each, so people can reply by number.
- Ask one question per item, as early as it makes sense.
- Keep "I think" and "I assume" where the user is not sure.
- Cut the thinking out loud. Keep the relevant facts.
- Never put the user's messages, names, or links in a repo or public doc.

## Broader audience

Use this when the user asks to rewrite something for a broader or non-technical audience.

- Say what happened and what it means for the reader. Leave out how it was done.
- Replace technical terms with plain words. Keep a name the reader knows, such as SOC 2.
- Keep done and planned separate. Never present planned work as finished.
- Keep anything the reader must do, and any date that affects them.

Technical: "We rotated the leaked API key and revoked its sessions. The PR to move it to the secrets manager merges Monday."

Broader audience: "The exposed key no longer works. On Monday, we finish the fix that keeps new keys safe."

## Code comments

Comments explain why, not what. The code already says what it does. A comment that restates the function name, the parameter types, or the obvious logic is noise.

Before editing existing comments, read the "Never touch these comments" table in `references/commands.md`. Directives, suppressions, and license headers look like comments, but tools depend on their exact text.

- Do not restate the function signature. If the name and types tell the reader what happens, skip the comment. `pluralItems(n int) string` does not need `// pluralItems returns "item" or "items" for the given count.`
- Two lines max, and never longer than the function it describes. A small function gets a short comment or none. The exception is a language doc standard (Go doc, TSDoc, RubyDoc, Javadoc) that tooling publishes as API reference.
- If the reason does not fit, keep the comment within the limit. Tell the user when you write the code, show the longer comment, and let them decide.
- If a workaround needs a paragraph to explain it, look for the real fix first. If the workaround must stay, tell the user when you write it.
- Comment the why, not the what. "Bypass the run-once marker because an explicit invocation implies intent" is useful. "Process packages from the blueprint file" above a call to `ProcessPackages` is not.
- Language doc standards get a pass. Go doc comments on exported functions, TSDoc on public interfaces, RubyDoc on module APIs are fine because tooling consumes them. Keep them tight. One sentence for the what, then the why or the gotcha.
- Inline comments earn their place when they explain a non-obvious decision: a workaround, a performance tradeoff, a constraint the next developer will hit. Delete inline comments that narrate the line they sit on.
- Section dividers (`// --- section name ---`) are fine when a file has distinct logical blocks that do not warrant separate files. They are navigational aids, not documentation.
- Do not comment closing braces, end-of-block markers, or obvious control flow.
- Do not write TODO, FIXME, or HACK comments without a name or ticket number. `// TODO(levi): migrate to v2 API` stays. `// TODO: fix this later` is trash.

## Sentence rules

Borrowed from ASD-STE100 and FAA Order 1000.36A. These are hard limits, not suggestions.

- Procedural sentences (telling the reader what to do): 20 words max.
- Descriptive sentences (explaining how something works): 25 words max.
- One instruction per sentence. One topic per paragraph.
- Six sentences per paragraph max.
- If a sentence needs a second read to parse, it is too long. Split it.

## Voice and tone

Borrowed from DigitalOcean Product Docs voice standards.

- Calm. Neutral. Authoritative. No hype, no urgency, no cheerleading.
- Task-first. Lead with what the reader needs to do or know.
<!-- red-pen-ignore-start -->
- No motivational or encouraging language. No "Great job!" or "You are now ready to explore the possibilities."
- No minimizing language: "just", "simply", "easily", "merely", "straightforward."
- No promotional language. Do not describe features as "powerful", "robust", "elegant", or "cutting-edge."
<!-- red-pen-ignore-end -->
- Do not promise outcomes. State what the tool does. The reader decides if it works for them.
- Do not speculate about the reader's experience or intent.
- Use "you" for the reader. Use "we" only when speaking as the maintainer or team.

## Grammar

- Active voice. Name the actor. "The server starts on port 3000." Not "Port 3000 is started by the server."
- Use passive voice only when the actor is unknown or irrelevant: "The file is created during install."
- Simple tenses only. No present perfect ("has completed" becomes "completed"). No progressive forms used as asides (", making it easy" becomes a new sentence).
- No contractions. Write "do not", "cannot", "it is." This keeps text translation-friendly and unambiguous for non-native English readers.
- Keep articles and "that." Write complete grammar, not telegraph style.
<!-- red-pen-ignore-next-line -->
- Modals: use can, will, must. Do not use should, would, may, might, could. A required "should" becomes "must." A recommendation becomes "I recommend" or "we recommend." A choice becomes "optional." If something is uncertain or undecided, say so in plain words.
- Condition before action, with a comma: "If the build fails, check the log."

## Banned patterns

These are AI writing fingerprints. Do not use them.

<!-- red-pen-ignore-start -->
- No em dashes. Write two sentences, use a comma, or name the relation ("because", "but", "so").
- No semicolons. Write two sentences.
- No rule-of-three adjective stacks. "Fast, flexible, and scalable" is filler. Pick the one that matters and say why.
- No negative parallelisms. "It is not just a tool, it is a platform" is promotional language dressed as insight. Delete it.
- No false ranges. "From small teams to enterprise organizations" implies a spectrum with no data behind it. Be specific or delete it.
- No compulsive summaries. No "In summary," "Overall," "In conclusion," "To sum up." If the doc is clear, the reader does not need a recap.
- No formulaic transitions. Do not use "Moreover," "Furthermore," "Additionally," "It is worth noting," "It is important to note." Start the sentence with the fact.
- No hedging. Do not write "This can potentially help" when you mean "This helps."
- No vague attribution. "Studies show" or "experts say" with no named source is filler. Name the source. If you cannot find one, keep the claim, flag it as unsourced, and let the user decide.
- No bolded-term-colon-definition pattern. "**Idempotent:** A property where..." is a ChatGPT signature. Use a table, a bullet list, or work the definition into the sentence.
- No decorative bold. Bold is for UI labels, commands the reader must type, warnings, and short labels that open a paragraph or list item. It also marks shortlist lines in checklists. See the Checklist / Procedure template in `references/templates.md`. Do not use bold for emphasis.
- No emoji as structural elements. No emoji bullets, no emoji headers, no emoji section markers.
- No section citations ("§4", "§ 4.2", "see section 4", "per section 2(b)"). Name the heading: "see Grammar", not coordinate lookup.
- No inflated symbolism. "Serves as a testament to" means nothing. State the fact.
<!-- red-pen-ignore-end -->

## Word choice

Use `references/word-swaps.md` for the full list of replacements. Core principle: if a simpler word carries the same meaning, use it. If the swap changes the meaning, keep the original word. The "Technical terms" table in that file lists the common cases, such as "deprecate" and "authenticate."

- One word, one meaning, for the whole document. Pick a term and stick with it. Do not alternate between "config", "configuration", "settings", and "options" for the same thing.
- Break noun chains over three words with a preposition. "The connection pool timeout value" becomes "the timeout value for the connection pool."
- Technical nouns and product names are fine. Do not simplify "Kubernetes" to "container system" or "PostgreSQL" to "database" when precision matters.
- Define a concept term at first use, in under ten words. Example: "idempotent (safe to run more than once)." Do not define product names, standard names (HTTP, S3, REST), or the tool the document is about.

## Two modes

**Write mode (default).** Apply all the rules in this file when writing new documentation or drafting from scratch.

**Edit mode.** When rewriting or editing existing docs, apply the same rules but preserve the author's technical claims, facts, citations, and argument structure. Change the words, not the meaning.

Before editing existing text, read `references/editing.md`. Its guardrails are not optional.

## Reference files

This file holds the rules that apply to all writing. Read the matching reference file before starting these tasks:

| Task | Read first |
|------|-----------|
| Editing or rewriting existing docs | `references/editing.md` |
| Writing or editing any documentation | `references/documentation.md` |
| Linting a file, or ignoring a false positive | `references/lint.md` |
| The user runs `/red-pen`, with or without arguments | `references/commands.md` |
| Cleaning code comments in a project | `references/commands.md` (the "Never touch these comments" table) |
| Personal writing: a profile README, bio, or About page | `references/personal-voice.md` |
| Planning a doc set, or writing examples or method references | `references/doc-structure.md` |
| Writing a README, how-to, API endpoint doc, checklist, or changelog | `references/templates.md` |
| Writing or rewriting a story, bug, task, spike, or epic | `references/tickets.md` |
| Adding or editing a diagram | `references/diagrams.md` |
| Replacing a word or checking a term | `references/word-swaps.md` |

## Personal voice

Personal writing includes a GitHub profile README, a bio, an About page, or a personal site intro. For these, ask the user before rewriting: keep their voice, or apply full red-pen. "Keep my voice" keeps contractions, first person, and personality. It still cuts filler, slop, and empty self-promotion. The full rules are in `references/personal-voice.md`.

## Tickets

A ticket is for the person who does the work. It answers what changes, why, and how you know it is done, in one read. State each fact once. Put reference material in links and history in comments. Before writing an epic, ask if it is a true epic or a bucket epic for ad hoc work. The templates and rules are in `references/tickets.md`.

## Commands

`/red-pen` cleans docs or code comments. Sources include a repo, an attached file, a Notion, Confluence, or Google Docs page, and a tracker ticket. The command defaults to a preview and writes nothing until the user passes `--fix`. A plain request such as "clean up this README" means edit the file. Platform pages always need an explicit yes before the push. `/red-pen onboard` records the team's defaults in `.red-pen.yml`, an AGENTS.md or CLAUDE.md section, or both. The full command reference is in `references/commands.md`.

## Self-check before delivery

This is the delivery gate. Run it on every piece of writing. For a file, run the linter first if you can. See `references/lint.md`. The linter is a guide, not a measuring stick or an absolute rule. A clean run does not replace this check.

For messages and personal writing, the Messages and Personal voice rules win over these steps. Keep the user's tone.

1. Read the first line. Is it the main point? If not, move the main point up.
2. Find your three longest sentences. Are any over 20 words (procedural) or 25 words (descriptive)? Split them.
3. Search for em dashes. Remove all of them.
4. Search for words in `references/word-swaps.md`. Replace any hits, unless the word names the technical thing. Examples: a "Technical terms" entry, compiler or SQL optimization, a product name.
<!-- red-pen-ignore-start -->
5. Search for "should", "may", "might", "could", "would." Replace each one and keep its meaning: required, recommended, optional, or uncertain.
6. Search for bold text. Is each instance a UI label, a command, a warning, an opening label, or a checklist shortlist line? If not, remove the bold.
7. Search for "just", "simply", "easily", "straightforward." Delete them.
8. Search for "Overall", "In summary", "In conclusion", "It is worth noting", "It is important to note." Delete the sentence or rewrite it as a fact.
<!-- red-pen-ignore-end -->
9. Read the first sentence of each section. Does it state a fact or an action? If it restates the heading, delete it.
10. Read the last sentence of each section. Is it a summary of what the section already said? Delete it.
11. Check every file you name for other readers. If it is gitignored, or not part of the repo or this change, remove the reference. In a chat reply to the user, label it as local only.

For documentation, also run the self-check in `references/documentation.md`.

## Out of scope

This skill is for facts, instructions, and clear communication. It is not for marketing copy, blog posts, or brand writing because it deletes persuasion and personality. Say so if asked to apply it there. Personal profiles and bios are in scope through [Personal voice](#personal-voice).
