# Edit mode guardrails

Part of the red-pen skill. The core rules in `SKILL.md` apply here too.

These apply whenever you rewrite or restructure existing documentation. They are not optional.

**Never downgrade notices.** The original can use a callout, admonition, or alert block (`[!IMPORTANT]`, `[!WARNING]`, `[!CAUTION]`, `> **Warning:**`, or a platform equivalent). If it does, the rewrite must keep the same notice level or higher. Rewrite the text inside the notice for clarity. Do not convert it to plain text, move it out of the callout, or reduce its visual weight. Safety notices, legal notices, and deprecation warnings exist to stop the reader. Making them quieter is a defect.

**Never silently delete sections.** Red-pen rewrites words. It does not delete content the author chose to include. Some sections belong somewhere else: a roadmap in a README, a changelog in a getting-started guide, or a style guide in a troubleshooting page. To move one:

1. Identify the section and where it belongs (a separate file, a wiki page, a project board).
2. Present the plan to the user and wait for a yes. Do not change any file before that.
3. Create the file at the new location, or describe where the section goes.
4. Replace the original section with a one-line reference linking to the new location.

Do not delete a section and say nothing. Do not replace content with a shorter summary unless the user approves. The reader who relied on that section will notice it is gone.

**Preserve visual indicators in tables.** Keep emoji markers (`:heavy_check_mark:`, `:x:`, ✅, ❌), colored HTML cells, and other visual encodings for yes/no or pass/fail. Convert GitHub shortcodes to their Unicode equivalents (✅, ❌) when moving from markdown shortcodes to plain markdown, but never flatten them to plain "Yes"/"No" text. The visual weight carries meaning the reader scans for. If the original table uses HTML with inline color styles, convert to a standard markdown table with the emoji markers instead.

**Structural changes are the user's choice.** Rewriting prose within a section is red-pen's job. Removing sections, merging sections, splitting a document into multiple files, or changing the document's outline requires the user's approval. Present the proposed structure, explain why, and wait for a yes. If working unattended, flag structural proposals in the output and mark them as pending approval.
