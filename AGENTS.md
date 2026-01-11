# AGENTS.md

## Project constraints (always)
- Rails 8.1.x
- DB: SQLite (dev/test)
- CSS: Tailwind (tailwindcss-rails)
- JS: importmaps (no jsbundling)
- Hotwire/Turbo-first (server-rendered by default)

## Working agreements

- Prefer small, reviewable diffs. Avoid drive-by refactors.
- When starting new tasks, if the current branch is `main`, create a branch (`feature/[meaningful-name]`). Otherwise, confirm if changes should be made on the current branch or if you need to checkout to another branch first. When switching to a new feature branch, you do not need to ask permission. 
- Ask before:
  - adding new production dependencies,
  - changing authentication flows,
  - introducing new architectural patterns (service objects, event buses, etc.).
- Don’t run destructive commands (e.g., dropping DBs) unless explicitly requested.
- Before finishing, run: `bin/ci` (or at least `bin/rails test`) and fix failures.
- Summarize: what changed + how to test manually.
- Add/adjust tests (system tests for UI changes, unit tests for logic).

## Testing
- Use Minitest (no RSpec).
- Default to model tests + ActionDispatch::IntegrationTest for request-level behavior.
- Do not add system tests unless explicitly requested.
- Prefer/maintain a shared test helper `sign_in_as(user)` for authenticated requests.

## Auth & authorization
- App features beyond auth require login (follow existing pattern used by Settings/Dashboard).
- For user-owned resources: always scope through current user:
  - `current_user.<association>.find(params[:id])` for member actions.
- Cross-user access should not leak existence (404 preferred).

## UI conventions
- Tailwind-only styling.
- Turbo Native mode hides the web navbar; therefore global actions must exist in-page:
  - signed-in hub page provides primary navigation
  - Settings page provides Sign out
- Avoid heavy JS; prefer Rails partials/helpers.

## Deliverables per task

- Summarize changes + how to test them.
- Mention any follow-ups or TODOs explicitly.
