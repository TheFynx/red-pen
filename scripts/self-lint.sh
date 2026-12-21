#!/usr/bin/env bash
# Self-lint: build the linter, then run it over the documentation set.
# Docs voice covers every Markdown file. The profile example runs under the
# personal voice. The examples/before-* files are intentional slop and stay out.
# Violations (exit 1) are reported and do not block. Any other failure does.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

dir="$(mktemp -d)"
trap 'rm -rf "$dir"' EXIT

go build -o "$dir/red-pen-lint" ./cmd/red-pen-lint

report() {
  local status=0
  "$dir/red-pen-lint" "$@" || status=$?
  if [ "$status" -eq 1 ]; then
    if [ -n "${GITHUB_ACTIONS:-}" ]; then
      echo "::warning::red-pen-lint has violations to review. See the log."
    fi
    return 0
  fi
  return "$status"
}

report \
  SKILL.md README.md INSTALL.md AGENTS.md \
  references/*.md examples/README.md \
  examples/after-getting-started.md examples/after-bootstrap.md \
  examples/after-github-action-readme.md examples/after-ebook2audiobook-readme.md \
  examples/after-ebook2audiobook-roadmap.md \
  examples/after-ticket-bug.md examples/after-ticket-story.md examples/after-ticket-epic.md

report --voice personal examples/after-profile-readme.md
