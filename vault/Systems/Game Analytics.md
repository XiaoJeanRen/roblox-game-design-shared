---
type: reference
source: Roblox analytics docs read in full 2026-12-10 (economy, custom, custom fields, funnel, journey, event types) + the rbx-instrument-analytics skill; built in one project (2026-12-10)
---

# Game Analytics

How to set up a game's `AnalyticsService` events so the Creator Dashboard answers real questions from launch day:
economy, recurring funnels, custom events and fields. The new-player funnel has its own note, [[Onboarding Funnel]].
API facts and limits: [[Roblox Discovery and Analytics]] (Game Design topic), section "Event types and limits".

## One module, one catalogue
- Every call goes through one server module (the only `AnalyticsService` caller). It holds the catalogue: the
  custom event names, funnel names with their step lists, the currencies. **Anything not in it is never sent.**
  Names are a hard, near-permanent budget per experience (100 custom event names, 10 funnels, 10 currencies), so a
  typo or a test name sent once costs a slot.
- The same `send` wrapper checks each event before it goes out and drops (with a warning) a bad one: field values
  must be strings (short), at most three fields, amounts positive and finite, balances finite and not negative,
  steps in range. Studio never sends (Roblox drops Studio calls): keep a short log list there for checks.
- A debug print switch that is **off by default** (a config flag, plus a runtime attribute that turns it on in a
  live server so its console can be compared with the dashboard's "View Events").
- Anything the client reports (a product name, a source, a step) is checked against a server-side list; unknown
  values become "Other". Free client text would add field values and could fill the 8,000-combination budget.

## What to log, and what not
- One trigger, one primary event: economy if a currency moves, a funnel step if drop-off matters, custom
  otherwise. **Don't mirror an economy event with a custom one** (a "reward claimed" counter next to the reward's
  economy source with its SKU adds nothing), and don't add custom events for what Roblox already charts (joins,
  session time, retention, Robux revenue, product and pass sales, crashes). A second event for the same trigger is
  kept only for a value distribution, an outcome category or a breakdown the first can't give.
- Custom events are few and each answers a question someone will look at. Prefer one name with a field over many
  names (`BossFight` + `Outcome - Won / Died / Ran` rather than `BossWon`, `BossLost`).

## Custom fields
- One shared vocabulary across all events, values written "Name - value" (`Zone - 3`, `Day - 1`,
  `Payer - Yes`), so the same breakdown works on every dashboard page.
- Bucket numbers (days played 1 / 2-3 / 4-7 / 8+, session length, power against what the next challenge needs);
  never send a raw number as a field value.
- Funnel filters use **step 1's fields only**: put the breakdowns that matter on step 1.
- Useful game-specific dimensions: progress (furthest zone / level), tenure (days played), payer, and readiness
  for a challenge. Platform, age, OS and new-user are built into the dashboards already.

## Economy
- Log after the balance changed, with the balance after the change. Amount always positive; the flow type says
  source or sink.
- Item SKU on every event ("N/A" otherwise): one scheme, `"<kind> <detail>"` (`IAP MoneyPack2`, `Login Day3`,
  `Slot 4`). Transaction types: Roblox's standard ones where one fits (IAP, TimedReward, Gameplay, Shop,
  ContextualPurchase for an impulse spend), a few own ones where they make the category chart clearer.
- Sources that tick every few seconds (idle income, training) are added up per player and SKU and sent every few
  minutes and on leaving; one event per tick would use up the rate limit (120 + 20 x CCU calls a minute).
- A resource that is both earned by play and sold for Robux belongs in economy events even if it is never spent
  (e.g. power, XP): the dashboard then shows how much of it is bought.
- Keep non-play sources apart: admin gifts get their own transaction type; a pack gifted by another player is a
  gift on the receiver's side (the buyer's purchase is the IAP). Cross-server grants (a message to an offline
  player's profile) need their own hook where they land.

## Recurring funnels
- One funnel per repeated flow worth a drop-off chart: shop (opened -> prompted -> bought), the core challenge (a
  boss or round: started -> won -> reward taken), progression (zone / world 1 -> N). Session id: a GUID per
  attempt; a stable `<name>-<userId>` for a once-per-player progression funnel (only the 10 most recent session ids
  per player per funnel count, so never invent new ids for the same journey).
- Keep steps in order within a session (log skipped ones first; see [[Onboarding Funnel]], "Logging rules").
- Pair a challenge funnel with one outcome custom event (value = seconds, field = outcome). The code that ends the
  attempt passes its reason (died, ran off, left the game) to the end signal, so the outcome is exact.

## Journeys
- `LogJourneyEvent` works only after the journey is configured in Creator Hub (Analytics > Journeys) or created
  as a `JourneysConfig` creator config with an Open Cloud key (`universe:write`); names must match exactly. Use it
  for flows that branch and reconnect; linear flows are funnels.

## Checking
- In a Studio playtest, drive every event through the real game functions and read the module's log: names,
  fields, amounts, balances, step order, and that a name outside the catalogue is dropped.
- The dashboard itself only fills from a published server: check "View Events" on the Economy / Funnels / Custom
  pages after the first live players; charts take about a day.

## Related
- [[Systems]]
- [[Onboarding Funnel]]
- [[Code Stack]]
