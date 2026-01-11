# AGENTS.md

## Project stack (do not change without asking)

- Rails 8.1.x
- DB: SQLite (dev/test)
- JS: importmap-rails (no jsbundling)
- CSS: tailwindcss-rails
- Hotwire: turbo-rails + stimulus-rails
- Tests: Minitest (no RSpec)

## Working agreements

- Prefer small, reviewable diffs. Avoid drive-by refactors.
- Ask before:
  - adding new production dependencies,
  - changing authentication flows,
  - introducing new architectural patterns (service objects, event buses, etc.).
- Don’t run destructive commands (e.g., dropping DBs) unless explicitly requested.

## Commands to run (local + CI parity)

- Tests: `bin/test` (or `bin/rails test`)
- Lint: `bin/lint` (rubocop)
- Security: `bin/security` (brakeman + bundler-audit)
- Full check: `bin/ci` (lint + security + test)

When you modify behavior:

- Add/adjust tests (system tests for UI changes, unit tests for logic).

## Rails conventions

- Keep controllers thin; push logic into models or small POROs where needed.
- Use Rails helpers/partials for view reuse.
- Use Turbo-friendly patterns (Turbo Frames/Streams); avoid heavy custom JS unless necessary.

## UI conventions

- Tailwind-only styling.
- Make pages mobile-first and Turbo Native-friendly (simple navigation, minimal JS).
- Ensure flash messages render consistently via shared partial(s).

## Deliverables per task

- Summarize changes + how to test them.
- Mention any follow-ups or TODOs explicitly.
