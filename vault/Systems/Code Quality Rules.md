---
type: rules
status: decided 2026-11-24 (owner)
---

# Code Quality Rules

How code gets better over time without the owner reading code or AI spending tokens on verification.
The owner playtests by hand and says what to change; these rules keep the codebase clean between those rounds.
Source: Lauren Tan's method as compiled by CabLate (2026-11-18), cut down for a limited token budget.

## Where a fix goes (strongest first)
When the AI makes a mistake, put the fix in the highest layer that can hold it:
1. **Structure**: make the mistake impossible (one way to do each thing, fixed folder per feature, one schema for remotes).
2. **Machine check**: a rule in the banned-pattern check, whose message says how to fix it. Costs no tokens until it fires.
3. **Text rule** (vault / CLAUDE.md): only for things that need judgment. Each one names the mistake it came from.
4. **Owner playtest**: the final check; not replaced.
- AI playtests, screenshots and multi-agent review are skipped by default: they cost the most tokens.

## Rules
- A new check or text rule only after the same mistake shows up **twice**. Exception: mistakes that can't be undone
  (data loss, publishing, spending Robux): guard them the first time.
- A text rule that a check now enforces is deleted.
- Clean up the same day: delete workaround code and the old bad example once the fix exists; the AI copies whatever
  it sees in the repo.
- Comments: no "why this is weird" or history comments (they go stale and get copied as a pattern). Keep: public
  API docs, links to outside docs, behavior forced by an outside dependency. Constraints go in the check's message.
- Fix requests to the AI: goal, what "done" looks like in game, known facts, limits. Don't state a guessed cause.

## Banned-pattern check
- Push-flow projects: `tools/check.mjs` runs before every push (in `<projects>\Template\tools`; copy both
  `check.mjs` and `push-server.mjs` into a project). A hit blocks the push and returns `file:line [rule] fix`.
- Project-only rules go in that project's `tools/check-rules.mjs`. Exception on a line: `-- check-allow: <rule> <reason>`.
- Script Sync projects (code syncs live, no push step to block): copy only `check.mjs`; the AI runs
  `node tools/check.mjs` after code edits, before asking for a playtest.

## Related
- [[Systems]]
- [[Code Stack]]
- [[Code Sync Workflow]]
