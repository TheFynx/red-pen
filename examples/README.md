# Examples

Before/after pairs showing red-pen rules applied to real documentation.

Each "before" file is the original. Each "after" file rewrites the same content with red-pen rules. The technical facts stay the same. The words change.

## Examples

| Type | Before | After |
|------|--------|-------|
| Profile README | [before-profile-readme.md](before-profile-readme.md) | [after-profile-readme.md](after-profile-readme.md) |
| Getting started guide | [before-getting-started.md](before-getting-started.md) | [after-getting-started.md](after-getting-started.md) |
| Bootstrap process docs | [before-bootstrap.md](before-bootstrap.md) | [after-bootstrap.md](after-bootstrap.md) |
| GitHub Action README | [before-github-action-readme.md](before-github-action-readme.md) | [after-github-action-readme.md](after-github-action-readme.md) |
| eBook tool README | [before-ebook2audiobook-readme.md](before-ebook2audiobook-readme.md) | [after-ebook2audiobook-readme.md](after-ebook2audiobook-readme.md), [roadmap](after-ebook2audiobook-roadmap.md) |
| Bug ticket | [before-ticket-bug.md](before-ticket-bug.md) | [after-ticket-bug.md](after-ticket-bug.md) |
| Story ticket | [before-ticket-story.md](before-ticket-story.md) | [after-ticket-story.md](after-ticket-story.md) |
| Bucket epic | [before-ticket-epic.md](before-ticket-epic.md) | [after-ticket-epic.md](after-ticket-epic.md) |

## Sources and licenses

The before files come from public docs or the maintainer's own writing. The after files are red-pen rewrites of the same content. The facts stay with the source. The words change.

| Files | Source | License |
|-------|--------|---------|
| before/after-profile-readme.md | Maintainer's GitHub profile README | Maintainer's own |
| before/after-getting-started.md | Maintainer's Reeve project docs (unpublished) | Maintainer's own |
| before/after-bootstrap.md | Maintainer's RWR project docs (unpublished) | Maintainer's own |
| before/after-github-action-readme.md | [actions-template-sync](https://github.com/AndreasAugustin/actions-template-sync) | MIT |
| before/after-ebook2audiobook-readme.md, after-ebook2audiobook-roadmap.md | [ebook2audiobook](https://github.com/DrewThomasson/ebook2audiobook) | Apache-2.0 |
| before/after-ticket-*.md | Synthetic. The company, services, and numbers are made up. | Maintainer's own |

## Linting the examples

Run these commands from the repo root.

The technical "after" files pass the linter under the default docs voice:

```bash
go run ./cmd/red-pen-lint examples/after-getting-started.md examples/after-bootstrap.md
```

Profile READMEs use the personal voice. Lint them with `--voice personal`:

```bash
go run ./cmd/red-pen-lint --voice personal examples/after-profile-readme.md
```

Under the docs voice, that file reports its kept contractions, which is expected. See [personal voice](../references/personal-voice.md).

The ticket "after" files also pass the ticket checks. The linter detects them as tickets from their headings:

```bash
go run ./cmd/red-pen-lint examples/after-ticket-bug.md examples/after-ticket-story.md examples/after-ticket-epic.md
```

## Config examples

Two starting points for a repo's red-pen setup, no questions needed:

| File | What it is |
|------|------------|
| [red-pen.example.yml](red-pen.example.yml) | Every `.red-pen.yml` key, commented. Copy to the repo root as `.red-pen.yml`. |
| [agents-red-pen.example.md](agents-red-pen.example.md) | The `## Red pen` block to paste into `AGENTS.md` or `CLAUDE.md`. |

## What to look for

<!-- red-pen-ignore-start -->
- Sentences split at the 20/25-word limit
- Semicolons replaced with periods
- "Should", "may", "might", "could" replaced with "can", "will", "must", or words that keep the meaning, such as "optional"
- Em dashes replaced with commas, periods, or named conjunctions
- "Simply", "just", "easily" deleted
- Filler transitions ("It is worth noting", "It is important to note") deleted
- Summaries at the end of sections removed
- Cheerleading phrases ("Great job!", "Awesome work!") removed
<!-- red-pen-ignore-end -->
