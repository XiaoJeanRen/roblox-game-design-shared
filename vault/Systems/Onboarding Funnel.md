---
type: reference
source: an earlier game's funnel (2026-11) and a later project's rebuild of it (2026-12-08)
---

# Onboarding Funnel

How to design and build the funnel that tells us where, and why, new players leave. API facts (limits, dashboard)
are in [[Roblox Discovery and Analytics]] (Game Design topic), section "Funnel events".

## What it is for
- One question: **at which moment of the first session do new players stop, and why?** Everything here serves
  that question; other questions (economy, shop, later progression) get their own events or funnels.
- Built from day one of the tutorial, not after launch: the first players are the ones worth reading.

## Choosing and ordering steps
- One shared, ordered list in one module (`Funnel.Steps`); a step's number is its place in the list. Code refers
  to steps by name, never by number.
- **Only moments every new player passes, in this order.** Roblox counts a skipped step as done, so an optional
  or out-of-order moment (a rare catch, a first purchase, a side window) makes the steps before it look better than
  they are. Those go elsewhere (see "Firsts").
- **Fine-grained.** A tutorial step usually hides several actions (find the target, click it, fight, win, close
  the result). Put a step at each moment where a player could get lost: they moved, they saw the prompt, they
  pressed it, the reveal ended, they closed the window, they reached the place. A drop between two steps then
  names the exact action that lost them. One game used ~70 steps, another ~30; more is fine.
- After the tutorial, keep going with the first goals on the player's own (the next zone, the next boss), so the
  funnel also shows whether the tutorial led into the game.
- Reordering or inserting renumbers every later step; the dashboard groups by date, so compare before and after a
  change, and don't reorder casually.

## Logging rules
- **Server-side, once per player ever.** Save the last step logged in the player's data (`FunnelStep`). Only saves
  that start the tutorial get it (old saves = not tracked, e.g. -1), so returning players never enter the funnel.
- **A step reached early logs the ones before it**, in order (they were done in effect; Roblox would count them
  anyway, and naming them keeps the dashboard readable). **Never log a step ahead of the ones before it:** Roblox
  then drops step names and the Funnels tab shows steps with blank names and counts out of order (seen in one
  game, 2026-11). Recurring funnels (`LogFunnelStepEvent`) are kept in order per session the same way:
  a step that arrives with no session (a prompt from outside the shop, a receipt after a rejoin) starts one and
  logs the skipped steps first (2026-12-08; not yet seen on a live dashboard).
- Steps only the client can see (on screen, window closed, moved, camera shot played) are reported over a remote;
  **the server accepts a client report only when it is the next step** and the name is in the client list.
- Steps the server can read from data (money, power, slots, area, bosses beaten) are checked in a loop, only the
  next step's condition, so the cost stays flat.
- Tutorial steps that already have an end event map to their funnel step (`Funnel.Tutorial[key] = name`).

## The "why": custom events beside the funnel
A funnel shows where; these show why. Fields show as CustomField01-03, so write down what each holds.
- `QuitAt`: seconds on the step they left on, that step, device.
- `SessionEnded`: minutes played, with breakdowns the built-in session-time chart lacks (length bucket, progress,
  days played). Session time alone is already on the Engagement dashboard; the step a new player left on is
  `QuitAt`'s job.
- `Stuck`: no step for 30 s; the step, `Moved`/`Still`, `Tapped`/`NoTap` (lost vs. idle vs. confused).
- `Missed`: taps on the tutorial's dimmed screen before the next step (the guide points badly).
- The game's own loss moments: an offer that ran out, walked away mid-step, clicked something too early.
- Cap custom events per player per minute (12) so one busy player can't use up the server's analytics budget;
  send the leave events (QuitAt, SessionEnded) when the data is still there (before the profile is released).

## Firsts and other funnels
- One-time milestones that are not in a fixed order (first rare, first purchase) are custom events (`First`,
  field = what), logged once ever (saved set), never funnel steps.
- Repeating flows (shop open -> product prompted -> bought) are a recurring funnel (`LogFunnelStepEvent`, one
  session id per attempt), separate from onboarding. Economy, recurring funnels, custom fields: [[Game Analytics]].
- One earlier game also had a "Goals" funnel (its own name, renamed when the goal list was reordered) and a Journey; use them
  when the game has a fixed goal list after the tutorial.

## From the earlier game's funnel: kept and changed
- Kept: one ordered list module, saved last step, earlier steps logged on a skip, client "seen" checks accepted
  only as the next step, QuitAt / Stuck / Missed / SessionEnded, the per-minute cap.
- Changed: device added to QuitAt and SessionEnded (phone vs. PC drop-offs differ); the game's own loss moments
  added as events; server data checks run only for the next step; the client report is a dedicated remote with a
  kind ("Seen" / "Event") instead of service methods.

## Naming
- Steps: short Title Case phrases of what the player did or saw ("Summon Prompt Shown", "Army Closed", "Zone 2
  Entered"). Past tense or a state; no numbers in names (the position is the number).
- Custom events: one PascalCase word or two (`QuitAt`, `LeftHomeEarly`); field values in a fixed vocabulary
  (`Moved`/`Still`, device names).

## Checking that events arrive
- Analytics calls do nothing in Studio. Route every call through one `send` wrapper that, in Studio, prints
  `[Analytics] ...` and keeps a short log list instead; playtests then read that list to check the order of
  steps and the event fields.
- A playtest walks the whole tutorial (by playing, or by driving the services from test code) and checks that
  every step logs once, in order, with no gaps and nothing twice.
- Live: events show only from the published game; new custom events can take up to a day to appear. Check the
  Funnels tab after the first players, before trusting any number.

## Related
- [[Systems]]
- [[Game Analytics]]
- [[Code Stack]]
