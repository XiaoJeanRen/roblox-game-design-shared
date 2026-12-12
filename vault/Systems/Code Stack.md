---
type: decision
status: decided; applied in one project (2026-11-20), not yet in the Template
decided: 2026-11-17
---

# Code Stack

Framework and package choices for **new** Roblox projects. Decided with the owner on 2026-11-17.
Existing older projects stay on Knit and their current packages: no migration.

## Decisions
| Area | Use | Instead of | Why |
|---|---|---|---|
| Framework | Own small bootstrap + plain ModuleScripts (see below) | Knit | Knit archived 2024-07-31; `GetService` returns `any`, so typos only fail at runtime; Promise chains hide stack traces |
| Networking (events / calls) | **Blink**, stable 0.18 line (v0.18.9, 2026-09-19) | Knit `Client` tables | One `.blink` schema = every remote in one file; typed generated code; server validates client data; buffer packing + batching |
| State replication | **Replica** (MadStudioRoblox/Replica, new) | ReplicaService + ReplicaController | Old one marked "no longer supported" by loleris |
| Player data | **ProfileStore** (`lm-loleris/profilestore` 1.0.3) | ProfileService | Old one marked "no longer supported"; ProfileStore reads ProfileService data |
| Signals | `sleitnick/signal` | keep | RbxUtil still maintained |
| Cleanup | `sleitnick/trove` (1.8.0) | keep | same |
| Tag components | `sleitnick/component` (2.4.8) | keep | same |
| Async | Plain yielding code + `task` library | `evaera/promise` by default | Luau can yield in place; Promise is dormant since 2023. Add it to a single project only when cancellation / timeout / `all` / `race` is really needed |

## Framework shape
- One server Script and one client LocalScript bootstrap: require every module in the Services / Controllers folder,
  call each module's `Init()` in order (must not yield), then `task.spawn` each `Start()`.
  Same guarantee Knit gave: modules only use each other's functions from `Start` on.
- Modules reach each other with plain `require` (types and autocomplete work).
- `Loader.Run(folder)` sorts by name, runs `Init` in a coroutine and errors if it yields, then `task.spawn`s `Start`.
- **Server = pure data; clients draw everything** (owner rule 2026-12-01): creatures, models, animations, HP bars,
  effects are made on each client. The server keeps moving things (creatures, NPCs) as plain data, moves them by
  math (no physics, no instances) and replicates with Blink: spawn / despawn reliable, positions unreliable in
  small batches (~10 Hz, ≤ 40 per packet), status changes reliable, a snapshot when a client asks. The client
  smooths toward the latest position each frame. Not invisible proxy parts (tried first, owner preferred data).
  Example shape: a server `EntityService` and a client `CreatureController`.
- Luau Modularity (`export` values + cyclic requires) is Studio Beta only as of 2026-11 (live-game support unverified).
  The Init/Start rule already matches its "access other modules only after load" rule, so modules can switch to
  `export` once it ships; Roblox staff said a bootstrap is always needed.

## Install notes
- Blink is not on Wally: install the CLI with Rokit or the release binary (Aftman can't install 0.18.x on Windows,
  the asset is `.tar.gz`; Rokit unverified); compile into the synced code folder so Script Sync picks the output up (see [[Code Sync Workflow]]).
  Its docs site was last deployed 2024-08, so read the GitHub release notes for current features.
  v1.0 exists only as pre-releases (rewrite branch): re-check when 1.0 is released.
- Blink `Call: SingleSync` listeners must not yield. If one does, the next packet makes Blink warn "Yielded in a
  Sync call" and **close** that thread: the rest of the work is lost (seen 2026-12-08, a summon cut off). Work that
  can wait (task.wait, a save, any Async call, a signal whose listeners may wait) goes in `task.spawn` inside the
  listener, or the event uses an Async call.
- Script Sync projects: Wally packages must be vendored (see [[Code Sync Workflow]]); Component 2.4.9 now.
- selene 0.32.0 / StyLua 2.6.0 or newer (as of 2026-11-20; selene 0.26.1 can't read the current Roblox std).
- Replica is not on Wally officially (third-party re-uploads only): copy the files from the GitHub repo.
  Its source header comments are the real docs.
- RbxUtil has new major versions (Timer 2.0.0, Input 3.0.0) vs the Template's pins: check breaking changes when updating.

## Rejected / watch list
- Zap: maintained but slow releases. BlinkBlox (Blink fork with rate limits): too new, watch. Packet: Creator Store only.
  ByteNet: stalled with an unfinished rewrite, don't use.
- Charm + charm-sync: active alternative to Replica; not chosen (owner knows Replica, pairs with ProfileStore).
- Vide (reactive UI library): not adopted (owner, 2026-11-25); UI is StarterGui instances plus plain binding code.
  Reasons and trial: [[Vide Evaluation]] (UI topic).

## Changelog
- 2026-12-01: owner rule: the server keeps pure data (no proxy parts); clients draw all visuals.
- 2026-11-25: Vide added to the rejected list (owner decision).
- 2026-11-20: first applied (one project).
- 2026-11-24: project paths moved to the project's note; tool versions moved to Install notes.

## Related
- [[Systems]]
- [[Code Sync Workflow]]
