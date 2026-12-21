# Documentation rules

Part of the red-pen skill. The core rules in `SKILL.md` apply here too.

Read this before writing or editing documentation.

## Code and commands

- State what a command does before showing it. Not after.
- Inline backticks for short references: Run `npm install` to add dependencies.
- Code blocks for anything the reader will copy or run.
- Show expected output when the result is not obvious or when the reader needs to confirm success.
- Mark destructive commands before the code block: "This deletes all rows in the table."
- Use consistent placeholder format throughout a document. Pick one: `your_api_key`, `<API_KEY>`, or `$API_KEY`. Document the convention at first use.
- Never put a command in a sentence without backticks.
- Do not explain what a command does line-by-line unless the reader needs to modify it. If they need to modify it, use inline comments.

## Formatting

- Headings carry structure, not commentary. "Install" not "Getting started with installation."
- A heading must cover at least two sentences or items. If it covers one sentence, fold it into the previous section. Sections in the red-pen templates, such as a ticket, can be one line.
- Vertical lists are for three or more parallel items or steps. Two items go in a sentence.
- Numbered lists for sequential steps. Bullet lists for unordered items.
- Tables for structured data the reader scans or compares. Two columns are fine in a table or a bullet list ("term: description"). Do not use definition lists in Markdown. GitHub and most Markdown renderers do not support them. AsciiDoc and reStructuredText support them, so use them there.
- One blank line between sections. No decorative whitespace.
- No horizontal rules unless separating fundamentally different content on the same page.

## Documentation self-check

Run this after the self-check in `SKILL.md`.

1. Read each step in a procedure. Does it name the specific command, file, service, or value the reader needs? If not, add it.
2. For checklists: read only the bold lines in sequence. Do they form a complete procedure without the unbold text? If not, rewrite the bold lines.
3. For examples: does every example have a label, working code, and expected output? If not, add them.
4. For method/function references: does every method have a signature, params table, example, and expected output? If not, add them.
5. For diagrams: did you test the diagram in the target renderer? Does a prose description exist near the diagram?
