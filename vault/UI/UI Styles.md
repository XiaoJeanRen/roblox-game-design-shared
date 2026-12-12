---
type: workflow
status: first version 2026-11-25 (one style registered; the "new style" steps are the ones that produced it)
updated: 2026-11-26
---

# UI Styles

Which visual styles exist for UI, when one is applied, and how a new one is added. The matching Claude skill is
`roblox-ui` (`~/.claude/skills/roblox-ui`): it routes UI work through these notes.

## Owner rule: a style is applied only on request (2026-11-25)
- The owner does **not** use one style for every game, and will add more styles over time. **No style is the
  default.**
- A style is used when the owner names it for the task, or when the project already uses it (its note records it
  as that game's UI style, or its existing UI is built in it). Otherwise none of the styles below is applied.
  A lighting or 3D style named in a project note is not a UI style.
- What holds in **every** style is the general layer: [[UI Rules]] (scaling, layout, text, buttons, ownership) and
  [[StarterGui UI Build Workflow]] (builder method, loading files, checking, engine facts). A style note only adds
  the look and may override a few defaults, which it lists under "Overrides of UI Rules".
- New knowledge goes to the general layer when it would hold in another style; only the look goes in a style note.

## Picking the style for a task
1. Work that changes no look (binding code, fixing a layout, renaming) needs no style at all.
2. The owner named a style in the request (see "Say it as" below) → use that style's notes.
3. The project's existing UI already has a look → match it, read from the live place (the owner has usually
   adjusted it since any builder file was written). Never restyle existing UI unasked.
4. New UI, no look named, nothing to match → ask the owner once: which registered style, a reference image for a
   new look, or a plain structure draft.

**Plain structure draft** = everything [[UI Rules]] asks for (roots, scaling, layout, names, button slots, text
padding) with no look: flat grey frames, one accent colour for buttons, the default font at Regular weight, no
textures, gradients or decoration. It exists to settle layout and wording; a style is applied to it later.

## Registered styles
| Style | Say it as | Notes | Status |
|---|---|---|---|
| Classic Stud | "Classic", "Stud", "Studs 風格", "經典風格" | [[Classic Stud UI Style]] (look), [[Classic Stud UI Kit]] (builder code, examples), [[Classic Stud UI Conversion Examples]] (other style → this one) | Sample approved by the owner; first real game: 2026-11-28 |

**Dark Candy** ("Dark Candy", "深色糖果", the dice-roll game's look): **in use in one game (since 2026-12-03); not formally registered**, so use it only when the owner asks for it by name or the
project already uses it. Notes: [[Dark Candy UI Style]] (look), [[Dark Candy UI Kit]] (builder code, Shop / HUD /
Index examples), [[Dark Candy Icons]] (how to draw an icon in that look).
Still open before registration ("Adding a new style" below): motion parameters, the relink test, a blind test.

## What a style's notes contain
- **`<Style> UI Style`**: references, the few ideas that make the look, anatomy of a window / HUD, colours with
  their meaning, text, components, image asset ids with their source, "Overrides of UI Rules", open items.
- **`<Style> UI Kit`**: two edit-time builders ([[StarterGui UI Build Workflow]] "Look through StyleSheets",
  owner decision 2026-11-25): a **kit** of helpers that build structure, layout, content and tags, and a **sheet
  builder** that writes the look as StyleSheets in `ReplicatedStorage.UIStyles.<Style>`; plus skins as data, at
  least one worked example, style-specific build notes. Each code block that is a file carries a
  ``File: `name.luau` `` line directly above its fence, so the `roblox-ui` skill's `scripts/ui_files.mjs` can
  extract it to disk and write a changed file back.
- **Interaction and motion** (optional): a section in the Style note saying how the look moves, and the parameter
  table for the `UIMotion` module as a file in the Kit note ([[UI Interaction and Motion]] "Style-neutral vs
  per-style"). A style without one uses the neutral defaults.
- **`<Style> UI Conversion Examples`** (optional): a block → kit-piece table and before / after builds.
- **`<Style> Icons`** (optional): how to draw a new icon in the look: rules, steps, the drawing helper as a
  ``File:`` block, worked examples, a checklist. A request for an icon in a style starts from this note, not from
  the UI Style note. First one: [[Dark Candy Icons]].

## Converting a reference image from another style
The style-neutral part (verified on four screens, all into Classic Stud; a second target style is untested):
1. Read the source as a **layout**, not a look: list its blocks, their order and rough proportions. That is kept.
   Wording comes from this game; the source's wording is kept only when the source is the owner's own screen or
   the task is a pure conversion test.
2. Drop the source's skin: colours, panel treatment, fonts, corners, themed frame art.
3. Map each block to a piece of the target style's kit (that style's Conversion Examples has the table).
4. Colour by the target style's meaning rules, not from the source.
5. Add what the target style needs and the source lacks.
6. Art the vault does not have (frames, illustrations, 3D characters, world shots) is left out or replaced with a
   stand-in, and said so. A 3D view in the source is scene, not UI: leave that space empty.
7. Build, capture, compare side by side: same blocks, same order.

## Layout is the owner's call in every style (owner rule, 2026-11-25)
Where HUD blocks and windows sit is decided per project from the owner's description or reference image. A style
fixes the look only; its sample layouts are examples, not templates.

## Adding a new style
The steps that produced Classic Stud:
1. Collect the owner's reference screenshots into `Attachments/style-ref/<style>/`.
2. Derive the rules: what repeats across all references (surfaces, borders, text, colour meaning, decoration), not
   what one screen does. Sample colours from the reference pixels instead of guessing them.
3. Find images: Creator Store first for a quick sample, then the owner's own uploads. Record every id and its source.
4. Write the kit (structure + tags), the sheet builder (look) and one sample screen in the sandbox place; show
   the owner a capture; iterate on their corrections. Reuse the `Ui*` tag names of an existing style where the
   same piece exists.
5. Write the Style and Kit notes, then **blind-test** them: a fresh session gets only a new reference and "follow
   the knowledge base". Fix every gap it hits in the notes, not in the session.
6. Add the row to "Registered styles" above and the notes to [[UI]].

### Starting the second style (state on 2026-11-26)
Only one style exists, so these are untested for a second one. Decide them with the owner's first sample, then
rewrite this section as rules.
- **Kit: copy or share?** `classic_ui_kit.luau` mixes style-neutral structure helpers (`mk`, `pad`, `list`,
  `root`, `label`, `skin`, `panel`, `button`, `window`, `icon`, `progress`) with Classic data (`Kit.SKIN` colours,
  `Kit.IMG` textures) and Classic decor (`rays`, `gloss`, `glints`, stud texture layer). Start the new kit as a
  copy that keeps the helper names, arguments and `Ui*` tags and replaces the data; do not edit the Classic file
  for the new look. Splitting out a shared core is worth it only once two kits exist to compare.
- **The test that matters**: link an existing Classic sample (for example a copy of `ClassicListSample`) to the new
  style's `Design` sheet. Whatever still looks Classic is a look that leaked into structure (a decor layer or a
  property on an instance). Restyling by relinking was shown on a small trial sheet only
  ([[StyleSheet Evaluation]]), not on a full second style.
- A skin tag is `UiSkin<NAME>` and each style's sheet has rules only for its own skin names: a screen relinks
  cleanly only where both styles define that name. Keep the meaning names (`GREEN` buy, `RED` close, `BODY`,
  `HEADER`, the six rarities) and give them the new style's colours.
- Cover three screen types before calling the style done, as Classic did: a window (shop), a HUD, a list screen
  with a runtime template. Add `UIMotion` parameters only if the look moves differently from the defaults.

### The sandbox place
"UI and Classic Design", the owner's place for style work. On 2026-11-26 it holds:
- `ReplicatedStorage.UIStyles.ClassicStud` (`Tokens` + `Design`, 144 rules): shared by every Classic sample, the
  owner may have tuned it in the Style Editor. A new style gets its own folder next to it; never refill this one
  unasked.
- `StarterGui`: `ClassicUISample`, `ClassicHudSample`, `ClassicListSample`, `ClassicConvert_Gift` /
  `_RobuxMenu` / `_Classes` / `_HowToPlay` (all linked to that sheet); `DailyRewardGui` (the owner's);
  `MotionTrialGui` and `ReplicatedStorage.MotionTrial` (the `UIMotion` trial, also the only copy of the motion
  modules in this place: there is no client bootstrap, so a playtest starts them by hand).
- Since 2026-11-27 also `ReplicatedStorage.UIStyles.DarkCandy` and `StarterGui.DarkCandyShopSample`: the draft
  second style ([[Dark Candy UI Style]]; in use in one game since 2026-12-03, not formally registered).
- Samples stay `Enabled = false` outside captures; several sessions share the place, so ask the owner before a
  playtest and never flip `ShowDevelopmentGui`.

## Changelog
- 2026-12-12: Dark Candy status: in use in one game, not formally registered; open registration items listed;
  id table moved to a separate note (not included in this shared vault).
- 2026-11-27: a style may have an Icons note; Dark Candy listed as a draft with its three notes.
- 2026-11-26: "Starting the second style" (open points, the relink test) and "The sandbox place" (what is in it).
- 2026-11-25: a style's look is carried by StyleSheets (owner decision after [[StyleSheet Evaluation]]); a Kit
  note now holds a structure kit and a sheet builder.
- 2026-11-25: after three dry runs of the `roblox-ui` skill by fresh agents (no style named → asked the owner;
  "Classic" named → used the Classic notes; fix / new screen in an existing game → matched its own look): picking
  order starts with "no look involved", existing look is read from the live place, plain structure draft defined,
  wording rule for borrowed layouts.
- 2026-11-25: created. Owner rule: styles are opt-in per game, the general rules are recorded separately; general
  conversion method and "new style" steps lifted out of the Classic Stud notes.

## Related
- [[UI]]
- [[UI Rules]]
- [[StarterGui UI Build Workflow]]
- [[Classic Stud UI Style]]
- [[StyleSheet Evaluation]]: why a style's look is a StyleSheet
