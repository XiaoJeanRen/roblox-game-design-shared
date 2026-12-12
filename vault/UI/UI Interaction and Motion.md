---
type: workflow
status: first version 2026-11-25; playtested with mouse input 2026-11-26 (see "Verified / not verified"); numbers not yet tuned by the owner
updated: 2026-11-26
---

# UI Interaction and Motion

How UI reacts to input and how it moves, in every project and every style. The general layer is here: when
something moves, how long, what motion may touch, and the `UIMotion` module. A visual style only supplies numbers
(its "Interaction and motion" section, see [[UI Styles]]). Structure rules still come from [[UI Rules]].

Motion code runs on instances that already exist in StarterGui (found by tag or path). It creates no UI.

## When something moves
Motion has three jobs. If a movement does none of them, leave it out.
1. **Feedback**: "your input arrived" (hover, press, release, disabled).
2. **Transition**: "this appeared / left" (window, toast).
3. **Attention**: "look here" (claimable reward, new badge, a number that changed).

Rules that hold in any style:
- Feedback starts on the frame of the input and never blocks the next input. Nothing waits for an animation to end.
- Press is the fastest motion on screen. Exit is about half as long as enter.
- Enter eases **Out** (fast start, soft landing), exit eases **In**. Overshoot (Back) is a style choice, on enter
  and release only, never on exit.
- One attention loop per screen region; it stops as soon as the player has acted on it.
- A number that changes counts to its new value in a fixed time, whatever the amount.
- `GuiService.ReducedMotionEnabled` (the player's Reduce Motion setting) is respected: movement snaps, loops stop,
  colour feedback stays.
- Sound is never the only signal, and motion code plays no audio: it reports cues, the game maps them to sounds.

## Timing ranges (style-neutral)
A style picks its values inside these. First version, to be tuned with the owner on real screens.
| Behaviour | Duration (s) | Easing | Amount |
|---|---|---|---|
| Hover in | 0.06 - 0.12 | Quad Out | scale 1.02 - 1.06 |
| Press | 0.04 - 0.08 | Quad Out | scale 0.92 - 0.97 |
| Release (back to hover / idle) | 0.12 - 0.25 | Quad Out or Back Out | |
| Window enter | 0.15 - 0.30 | Quad Out or Back Out | from scale 0.6 - 0.95 |
| Window exit | 0.08 - 0.15 | Quad In | |
| Toast enter / exit | 0.15 - 0.20 / 0.10 | as window | |
| Bump (one punch) | up 0.05 - 0.08, down 0.20 - 0.30 | Quad Out, then Quad / Back Out | scale up to 1.2 |
| Attention pulse | 0.4 - 0.7 per half cycle | Sine InOut | scale up to 1.08 |
| Number count | 0.4 - 0.8 | Quad Out | |

## What motion may write (the contract)
- **Only these**: `UIScale` named `MotionScale` (`Scale`, rest value 1); a Frame named `MotionShade`
  (`BackgroundColor3` / `BackgroundTransparency`, rest value 1 = invisible); `Visible` / `Enabled` (state, which
  code owns anyway); `Text` of a number label.
- **Never**: `Size`, `Position`, `AnchorPoint`, `LayoutOrder`, colours or gradients of authored instances,
  `ResponsiveViewportScale`, paddings, anything a layout positions.
- Why: every value the owner sets in Studio stays exactly as set. Nothing authored is read as a "rest" baseline at
  runtime, so a hand edit can never be captured wrong or overwritten, and an interrupted tween always knows where
  rest is (1 / invisible).
- Slide and move animations are therefore not in the first version. If one is needed later, it moves a dedicated
  wrapper frame, never an authored position.

## Structure motion needs (real instances, added in Studio)
- **Button** (`Btn` in its slot, [[UI Rules]] "Buttons"): child `UIScale` `MotionScale`, optional child Frame
  `MotionShade` (full size, on top, transparent), CollectionService tag `MotionButton`.
- **Window root**: a root with `ResponsiveViewportScale` cannot hold `MotionScale` too (engine facts below). Its
  content sits in one transparent full-size child frame (`Pop`, AnchorPoint 0.5,0.5) that carries `MotionScale`.
- **Anything bumped or pulsed** (currency label, badge, icon): sits in a slot frame and carries `MotionScale`.
- These are added by the edit-time tool `ui_motion_prep.luau` (see "Module"; or by hand); `Prep.check` lists what is
  wrong. `UIMotion` itself warns once and skips the scale effect when `MotionScale` is missing or sits on a direct
  child of a layout. An element opts out by not having `MotionScale`.
- With `ResponsiveUIScale`: motion never touches `ResponsiveViewportScale`. `MotionScale` is nested below it and the
  engine multiplies the two, so viewport changes and motion cannot fight.
- Hand-editing: at rest `MotionScale` is 1 and `MotionShade` is invisible, so Studio shows the real resting look.
  The owner may move, resize or recolour anything; renaming `MotionScale` / `MotionShade` or removing the tag turns
  that element's motion off.
- Adding the Pop layer changes paths (`Root.X` → `Root.Pop.X`): do it when the screen is first built, before code
  binds to it, and on the owner's UI only when asked.

## Engine facts
- Only **one `UIScale` per parent** takes effect; a second one is ignored. Nested `UIScale`s multiply.
  (Measured 2026-11-25: 400 px root, two sibling scales of 0.5 → 200 px, not 100.)
- A `UIScale` on a **direct child of a UIListLayout** changes that child's footprint and moves its neighbours
  (measured). The slot → `Btn` rule is what keeps button motion from shaking a row.
- A scaled element grows around its AnchorPoint: motion hosts use (0.5, 0.5).
- `GuiObject.GuiState` (Idle / Hover / Press / NonInteractable) is set by the engine for mouse, touch and gamepad;
  `Interactable = false` gives NonInteractable. One property change signal replaces separate mouse / touch events.
  `GuiButton.Activated` is the cross-device click.
- A newer tween on a property cancels the older one, whose `Completed` fires with `Cancelled` (docs). So tweens
  need no bookkeeping, only a check of the playback state before a follow-up step.
- `TweenService:GetValue(alpha, style, direction)` gives an eased alpha without creating a tween or a value
  instance (used for number counts). It rejects the Bezier and Spring styles.
- `GuiObject:TweenPosition / TweenSize` are deprecated: use `TweenService`.
- Fading a whole panel needs a `CanvasGroup` (`GroupTransparency`); per-instance transparency tweens on a textured
  panel are not practical. That is a structure decision per screen, not something motion code adds.
- Engine alternative for **state feedback**: StyleRule state selectors (`:Hover`, `:Press`) with property
  transitions drive a button's `UIScale` with no script (measured in a playtest by the StyleSheet session,
  [[StyleSheet Evaluation]]). The owner adopted StyleSheets for a style's **look** on 2026-11-25; motion stays
  here: `UIMotion` does state feedback and one-shot motion, and a style's sheet carries no `:Hover` / `:Press`
  rules (edit by the StyleSheet session). Do not drive the same `UIScale` from a style rule and from `UIMotion`
  at once (their interaction is not measured). Moving hover / press into the sheet later is the owner's call.
- Not used here: `GuiButton.HoverHapticEffect` / `PressHapticEffect`; `ParticleEmitter2D` (Studio Beta on
  2026-11-25, not publishable, see Roblox Updates).

## Behaviours
Built in `UIMotion`:
| Behaviour | How it is triggered | What moves |
|---|---|---|
| Button hover / press / release | tag `MotionButton`, automatic | `MotionScale`, `MotionShade` |
| Button disabled | game sets `Interactable = false` | `MotionShade` dims; no hover / press response |
| Window (or toast) enter / exit | `UIMotion.show(target, kind)` / `UIMotion.hide(target, kind)` | `MotionScale`, then `Visible` |
| Bump | `UIMotion.bump(target)` | `MotionScale`, one punch |
| Attention pulse | `UIMotion.pulse(target, on)` | `MotionScale` loop; pauses while a button is hovered / pressed |
| Number count | `UIMotion.count(labels, from, to, format)` | `Text` |
| Sound hook | `onCue(cue, instance, kind)` in `UIMotion.start` | nothing; cues: hover, press, activate, show, hide, bump |

Rules for behaviours not built yet:
- **Toast**: a `*Template` clone whose content frame carries `MotionScale`; `show(toast, "toast")`, later
  `hide(toast, "toast")`, then destroy. The parameters exist; no toast has been run through it.
- **Tab switch**: content swaps at once (no cross-fade); the newly active tab gets a `bump`; the inactive one is
  shown by the style's inactive look.
- **Purchase / claim**: the pressed button's own feedback, then `bump` on what was gained and `count` on the number.
  Flying icons need a `*Template` to clone and a path: not designed yet.
- **Progress bar**: tween the fill's Scale-based `Size.X` with Quad Out 0.3 - 0.5 s. This is the one case where
  code writes a `Size`, because that Size is data (a ratio), not layout.
- **Haptics, gamepad selection look, edge-panel slide**: not designed yet.

## Style-neutral vs per-style
- **Neutral (this note)**: the three jobs, the contract, the structure, the module and its API.
- **Per style**: one parameter table with the keys of `UIMotion.DEFAULT_STYLE` (`button.hover / press / release /
  disabled`, `show.<kind>`, `hide.<kind>`, `bump`, `pulse`, `count`). A style note gets an "Interaction and motion"
  section (character in one line, the numbers, what its disabled / inactive look is) and its Kit note holds the
  table as a file. Missing keys fall back to the neutral defaults, so a style can start with three numbers.
- A project with no style uses the defaults as they are.

## Using it in a game
```lua
local UIMotion = require(path.to.UIMotion)
UIMotion.start({
    style = require(path.to.StyleMotion),      -- omit for the neutral defaults
    onCue = function(cue, instance, kind)      -- map cues to the game's audio system here
    end,
})
-- buttons tagged MotionButton now react by themselves, including ones cloned from *Templates later
UIMotion.show(shopRoot)                         -- instead of shopRoot.Visible = true
UIMotion.hide(shopRoot)                         -- plays the exit, then Visible = false
UIMotion.pulse(claimButton, true)
UIMotion.count({cashLabel}, oldCash, newCash, formatCash)
UIMotion.bump(cashSlot)
```
- Call `start` once on the client, after the join-state table has run ([[StarterGui UI Build Workflow]]).
- Join state stays instant: set `Visible` directly at join; use `show` / `hide` for what the player opens.
- The module is copied from the reusable-modules library (see "Module" below), like the owner's other shared modules.

## Module
Home: the reusable-modules library, `<projects>\ReusableRobloxSystems\modules\UIMotion` (owner decision
2026-11-26; [[Reusable Modules]], Systems topic). The library is the single copy of the code and has its own
`AI.md`, `install.md` and `docs/API.md`; this note keeps the rules and does not repeat the API.
- Runtime module: `src/ReplicatedStorage/Shared/UIMotion/init.luau`, copied to `ReplicatedStorage.Shared.UIMotion`.
- A style's parameter table is style data and stays in that style's Kit note (first: [[Classic Stud UI Kit]]).
- A bug or a new behaviour is fixed in the library, then this note's rules are updated if they change.
- Edit-time tool: `plugins/ui_motion_prep.luau` (never ships). Serve that folder with the `roblox-ui` skill's
  `ui_files.mjs serve <dir>` and load it in Edit ([[StarterGui UI Build Workflow]] "Loading builder files from
  disk"):

```lua
-- Edit, robloxstudio MCP execute_luau, after `load` (serving the library's modules/UIMotion/plugins folder):
local Prep = load("ui_motion_prep.luau")
local gui = game.StarterGui.ShopGui
Prep.popLayer(gui.Shop)              -- only for a window root that should pop as a whole
local count, problems = Prep.buttons(gui)
return count, problems, Prep.check(gui)
```

## Verifying motion
- Motion is judged in a Play-mode playtest, never in Edit. Two kinds of evidence, both cheap:
  1. **Numbers**: a client snippet samples the values every `RenderStepped` (`MotionScale.Scale`, shade
     transparency, `GuiState`, `Visible`, label text), keeps only rows that changed, and stores them in an attribute
     that a later call reads. This proves duration, easing shape, overshoot and end state.
  2. **Look**: video capture during the same input, then a storyboard of a short span (a 0.3 - 1.5 s window, 6 - 12
     frames) to see that the whole element scales together and nothing around it shifts.
- Drive it with real mouse input from the MCP, not by calling the module, so `GuiState` is exercised.
- Ask the owner before the playtest, keep it short, stop it at once ([[Studio MCP Know-how]], Tools topic).
- Seen once (2026-11-26): mouse input aimed by instance path missed a button inside a scrolled ScrollingFrame; the
  button's `AbsolutePosition` as x / y worked. `require` from the MCP's client context returned a separate module
  instance from the game's own scripts. `GuiService.ReducedMotionEnabled` could not be set from that context.

## Verified / not verified
Playtest 2026-11-26, sandbox place, mouse input, viewport 1145 x 578, `ResponsiveUIScale` running (root scale
0.525), Classic Stud parameters. Demo: `StarterGui.MotionTrialGui` (a copy of the kit-built Classic Shop plus a
small HUD), driver `MotionTrialClient` inside it, modules in `ReplicatedStorage.MotionTrial`. The demo stays idle
until that ScreenGui is enabled.

Verified by per-frame samples and video storyboards:
- Button: hover 1.00 → 1.06 in about 80 ms; press → 0.92 in about 50 ms; release overshoots to 1.074 and settles
  at 1.06 (Back Out, 220 ms); shade follows (0.88 white on hover, 0.80 black on press).
- Disabled: `Interactable = false` gave `GuiState` NonInteractable, shade 0.5, scale 1, and no response to hover
  or click afterwards.
- Window enter: 0.6 → overshoot 1.04 → 1.00 in about 270 ms; every child scaled together around the centre, side
  tabs and ribbon included, with `ResponsiveViewportScale` unchanged at 0.525 throughout.
- Window exit: 1 → 0.6 in about 120 ms, then `Visible = false` and `MotionScale` back to 1.
- A `show` during a `hide` (neutral defaults, called from code): the scale turned round from where it was, the
  window stayed visible, and the abandoned `hide` did not hide it afterwards.
- Pulse: 1.00 ↔ 1.07 loop; it stopped while the button was hovered or pressed and when `pulse(false)` was called.
- Count + bump: `$125,000` → `$127,500` over about 600 ms, fast first then slowing; label bumped to 1.2 in about
  60 ms and came back through 0.98 to 1.00.
- Cues: the callback fired for hover, press, activate, show, hide and bump (43 cues in the session).
- Join state: window hidden, cash text set, disabled tab dimmed before any input.
- On sheet-built screens (StyleSheets), 2026-11-26, StyleSheet session: button hover 1.06 / press 0.92 / release
  back to 1 on a shop screen, and hover on a cell cloned at runtime in an inventory grid.

Not verified:
- Touch and gamepad (`GuiState` on touch, selection as hover), phone-sized viewports.
- Reduce Motion (the setting could not be switched from the MCP; the code path is written, not run).
- The `toast` kind, `stop()`, a respawn with `ResetOnSpawn`. (Buttons cloned from a `*Template` after `start`
  react: hover 1.06 measured on a cloned inventory cell, 2026-11-26, StyleSheet session.)
- Real audio through `onCue` (no sounds were chosen; only the callback firing was checked).
- How it feels at full size on a 1080p screen: the numbers are a first proposal for the owner to tune.

## Changelog
- 2026-11-26: the code moved to the reusable-modules library (`modules/UIMotion`, owner decision); this note now
  points there instead of holding the two files.
- 2026-11-26: playtest with video capture; "Verifying motion" and the verified / not verified list added. No code
  change was needed after the playtest.
- 2026-11-25: created. Scope chosen by AI (the owner had no references): five behaviours built, the rest written
  as rules only.

## Related
- [[UI]]
- [[UI Rules]]: slot → `Btn`, roots and `ResponsiveViewportScale`
- [[StarterGui UI Build Workflow]]: edit-time builders, loading files, join state
- [[UI Styles]]: what a style's notes contain
- [[StyleSheet Evaluation]]: StyleSheets carry a style's look (adopted 2026-11-25); their hover / press
  transitions are not used, motion stays in `UIMotion`
- [[Classic Stud UI Style]]: first style with motion parameters
- [[Studio MCP Know-how]] (Tools topic): video capture in a playtest
