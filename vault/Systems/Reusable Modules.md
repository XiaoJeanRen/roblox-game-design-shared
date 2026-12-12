---
type: reference
updated: 2026-11-24
---

# Reusable Modules

Our own reusable module library: `<projects>\ReusableRobloxSystems` (Git repo).
It has its own AI docs, so this note only says **which modules to use** and points there. Don't copy APIs into the vault.

## How to use the library
Follow the repo's own reading order: `AGENTS.md` → `SYSTEMS.md` → the module's `AI.md` → its `manifest.json` → source.
Integrating = copy the module's `sourcePaths` (normally into `ReplicatedStorage.Shared.<Module>`) and write the project's
adapter in the target project; don't edit module internals for one game. Fix reusable bugs in the library (separate commit).

## Use these (owner's core set, maintained)
| Module | Job | Notes |
|---|---|---|
| `ClientAudioSystem` | Client music, UI sounds, pooled SFX, world-position sounds, category volumes, playlists | Project owns the audio config and any server relay remote |
| `HexUpgradeSystem` | Hex-grid upgrade / skill tree, authored in Studio as Folders + Attributes | Has the **HexUpgradeEditor** Studio plugin for fast tuning with the real UI |
| `InputIcons` | Device-aware key hints: keyboard key, Xbox/PlayStation glyph, hidden on touch; swaps live | Uses Builder Icons via RichText (icon list: https://voxlenox.github.io/RobloxBuilderIconList/) |
| `ResponsiveUIScale` | Scales tagged `UIScale`s between `MinScale` (phone) and `MaxScale` (1080p) | Used by almost every project's UI; rules in [[UI Rules]] (UI topic) |
| `RobuxMonetizationSystem` | Game Passes, Developer Products, Subscriptions, Roblox Plus, gifts, Robux transfers, regional pricing, receipts | Server-side; project supplies config + grant adapters |
| `UIMotion` | UI interaction feedback and motion on existing instances: button hover / press / disabled, window open / close, bump, pulse, number count, sound cues | Added 2026-11-26 (owner decision), prototype; rules in [[UI Interaction and Motion]] (UI topic); on branch `hex-upgrade-v1` (commit `f1912e7`), not in `main` yet |

### Game pass ownership (rule from 2026-12-02, Pass Free Trials)
- A pass can be on **free trial**: a trial start fires `PromptGamePassPurchaseFinished(player, passId, true)` and makes
  `UserOwnsGamePassAsync` return true. Neither proves a purchase.
- Grant anything permanent (items, currency, saved data) only when
  `MarketplaceService:GetPassOwnershipAsync(player, passId).Owned` is true; `.Active` covers trial-time perks.
- Re-check ownership instead of caching it for the whole session: no event fires when a trial ends.
- Fixed (2026-11-24, merged into library `main`): `RobuxMonetizationSystem` 0.2.0
  `GamePasses/Ownership.luau` uses `GetPassOwnershipAsync`; results carry `owned` (permanent grants) and `active`
  (trial perks); a trial is cached only until its EndTime. Details: module `docs/GAME_PASSES.md`. Games that copied
  the older module still need the update before turning trials on.
- Source: [[Roblox Updates]].

## Don't use without asking the owner
`DescriptionWindow`, `Dopamine`, `FirstPersonHands`, `GridInventorySystem`, `GridPlotPlacementSystem`, `LuckRNG`,
`QuestObjectiveSystem`, `SimulatorCollectionUI`, `StatusEffectSystem`: rarely used and unmaintained (owner, 2026-11-17).
Marked `deprecated` in the library's `SYSTEMS.md` and their `manifest.json` on 2026-11-17.

## Fit with the new code stack
Checked 2026-11-17: the five core modules' `src` require no Knit, Promise, ProfileService, Replica or Wally package
(framework-neutral). Their `adapters/` examples are mostly Knit Controllers: for new projects ([[Code Stack]]) write a
plain-bootstrap adapter in the project instead; `examples/` already has plain LocalScript bootstraps for most of them.
With Script Sync ([[Code Sync Workflow]]) the copied module folders are just synced code folders.

## Related
- [[Systems]]
- [[Code Stack]]
- [[Code Sync Workflow]]
- [[UI Rules]] (UI topic)
