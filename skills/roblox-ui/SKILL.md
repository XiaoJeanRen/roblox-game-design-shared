---
name: roblox-ui
description: Build, change, restyle or convert Roblox game UI (HUD, shop, menu, popup, inventory, buttons, any ScreenGui) as real StarterGui instances through Studio MCP, following the owner's general UI rules in their Obsidian vault. A visual style (for example Classic Stud) is NOT applied by default - only when the owner names one or the project already has one; the skill tells you how to decide and where each style's notes and builder code live. Use whenever the owner asks for any Roblox UI work in any project - "做 UI / 介面 / HUD / 商店視窗 / 選單 / 按鈕", a UI screenshot to copy or convert, "用 Classic 風格", "轉成某某風格", restyling or fixing existing UI, binding code to UI, creating a new UI style from reference images, or drawing a game icon in one of the owner's UI styles ("畫一個圖示 / icon", "照這個風格做圖示") - even if they never say "skill".
---

# Roblox UI

## Requirements

- **The Roblox-Game-Design vault** (`<vault>` below = the folder in the environment variable `ROBLOX_VAULT`):
  every rule, style note and builder kit lives there. Without it this skill has no rules and no kits.
- **robloxstudio MCP** (`execute_luau`): loads builder files from 127.0.0.1 into Studio. Without it the kits
  cannot be loaded from disk.
- **Roblox_Studio MCP** (`screen_capture`, playtests): checking the result by screenshot.
- **figma-console MCP** with the Figma Desktop Bridge plugin: only for drawing icons (section 6b).
- **node**: `scripts/ui_files.mjs`.

"The owner" below means the person you are working for.

UI knowledge is kept in two layers, because the owner makes games in different looks:

- **General layer** - structure, scaling, naming, the build method, how to check the result. It applies to every
  game and every look.
- **Style layer** - one set of notes per look (colours, surfaces, text treatment, a builder kit). A style is the
  owner's choice per game. None of them is the default.

Everything lives in the owner's vault, `<vault>` (the folder in `ROBLOX_VAULT`; notes in English; read
`AI Guide.md` first if you have not this session). This skill is the route through those notes plus one script.
The vault is the single copy of the rules: when you learn something new, write it there, not here.

## 1. Read the general layer

Before touching any UI, read:

- `UI/UI Rules.md` - Offset-sized roots with a tagged `ResponsiveViewportScale`, locator containers, layout by
  UIListLayout / UIPadding, LayoutOrder in 100s, button = slot → `Btn` → `Label`, who owns the UI after hand-over.
- `UI/StarterGui UI Build Workflow.md` - UI is built as real StarterGui instances by an edit-time builder (never
  generated at runtime), structure checks, loading builder files, checking by screenshot, GUI engine facts.

Also `Tools/Studio MCP Know-how.md` when you will capture screenshots or playtest, and the project's own note
(`Game Design/Games/<Project>.md`) and README when the work is in an existing project. When the UI should react
or move (button feedback, window open / close, count-up, pulse, sound cues), also `UI/UI Interaction and Motion.md`.

## 2. Decide the style (the owner's call, not yours)

Go down this list and stop at the first that fits:

1. **No look involved** (binding code, fixing a layout, renaming) → no style needed; skip every style note.
2. **The owner named a style in this request** → read `UI/UI Styles.md` (the list of registered styles, the words
   the owner uses for each, and which notes belong to it), then that style's notes, and build in it.
3. **The project already has UI** → match its look, reading it from the live place (the owner has usually adjusted
   it since any builder file was written). Do not restyle it unless asked. A lighting or 3D style named in the
   project note is not a UI style.
4. **New UI, no look named, nothing to match** → read `UI/UI Styles.md` and ask the owner once which they want: one
   of the registered styles, a new look from a reference image they will give, or a plain structure draft (see
   that note). Do not pick a registered style for them: a look that was right for one game is often wrong for the
   next, and restyling a finished screen costs more than one question.

A reference image shows a *layout* and sometimes a *look*. When the owner gives one without naming a style, state
what you understood ("same layout, in this game's look" / "this look too") in the same message as your next
question, or, if nothing else is open, at the top of the message that shows the first capture.

## 3. Build

- Follow the build workflow note: a builder with small helpers, run in Edit through Studio MCP, into the place the
  owner already has open. The owner's global rules apply: never create or open another place, and ask before
  anything that opens another Studio window. In a place other sessions are working in, also ask before a playtest.
- A project with no UI yet also needs the `ResponsiveUIScale` module and one `ResponsiveUIScale.start()` on the
  client (UI Rules, Scaling); say so if it is not there.
- Building in a registered style: use that style's Kit note. A style's look is carried by Roblox StyleSheets
  (workflow note, "Look through StyleSheets"): the kit builds structure, layout, content and tags, a sheet builder
  writes the look once per place, and each ScreenGui gets a `StyleLink`. Never write a look property (colour,
  font, corner, stroke) on an instance in a styled screen: it would beat the style. A Kit note can be longer than
  one file read: read it to the end (the later sections hold the examples and the motion step). Its code blocks are
  marked with a line ``File: `name.luau` `` above the fence. Get them onto disk with the bundled script (path
  relative to this skill's folder):

  ```
  node scripts/ui_files.mjs extract <dir> "<vault>\UI\<Style> UI Kit.md" [more notes...]
  node scripts/ui_files.mjs serve <dir> 34911        (run in the background; stop it when done)
  ```

  `<dir>` is a temp folder, or the project's unsynced `tools/` folder. The builder is a throwaway tool, not game
  code: it never goes into the game's synced source and nothing builds UI after a player joins. `serve` the folder
  and run the one-line Luau loader that `serve` prints, with the **robloxstudio** MCP `execute_luau` (the
  Roblox_Studio MCP blocks HTTP to 127.0.0.1 on published places).
- Changed a kit file (new skin, new helper, a fix)? Write it back so the note stays the single copy:
  `node scripts/ui_files.mjs inject <dir> "<note.md>"`, and add a changelog line to the note.
- Where blocks sit on screen is the owner's decision per project (their description or reference image). A
  style's sample layouts are examples of the look, not templates for placement.
- Content the owner did not give (item names, prices, art the vault does not have) gets a placeholder or stand-in,
  and you list them when you show the result. Only upload images the owner asked you to upload.

### Existing UI the owner has adjusted

After hand-over the UI is the owner's: change only what was asked.

- A repair touches only the named element, keeps its units and text mode, and comes with a before / after capture.
- Never re-run an old builder on UI the owner has edited: it rebuilds from scratch and destroys their changes.
- If the requested screen already exists, ask whether to change it in place or build a draft beside it. Keep the
  names that code binds to, or update the code and the structure checks in the same change.

## 4. Check before showing

- Structure (workflow note, "Method"): every root Offset-sized with the tagged scale and Min/Max attributes
  (full-screen roots excepted), ScreenGui settings, no emoji.
- Look (workflow note, "Checking the result"): capture in Edit with the ScreenGui Enabled only for the capture
  and roots scaled to fit the viewport, then set both back. Compare with the reference side by side: same blocks,
  same order.
- Images: an id can still be loading in the first capture; capture again or preload before calling it wrong.
- An Edit capture cannot prove phone fit (the responsive scale does not run in Edit); that needs the Device
  Simulator in a playtest, as the workflow note describes. Say plainly what was not checked.

## 5. Converting a reference from another style

`UI/UI Styles.md` "Converting a reference image" has the method: keep the source's layout, drop its skin, map each
block to a piece of the target style's kit, colour by the target style's meaning rules. The target style's
Conversion Examples note (if it has one) gives the block → kit table and finished before / after builds. Wording
comes from this game; keep the source's wording only for the owner's own screen or a pure conversion test.

## 6. Making a new style

When the owner brings references for a look that is not registered, follow "Adding a new style" in
`UI/UI Styles.md`: derive what repeats across the references, sample real colours, build a kit and one sample in
the sandbox place, iterate with the owner, write the Style and Kit notes (code blocks marked with `File:`), test
the notes with a fresh session, then register the style in the table. A kit is a structure builder plus a sheet
builder. Reuse the helper names and `Ui*` tags of an existing kit where the same piece exists, so a screen built
for one style can be restyled by linking it to another style's sheet.

## 6b. Drawing an icon in a style

An icon request ("make a sword icon in the Dark Candy look") is not a StarterGui build: skip sections 1 and 3.
Read `UI/UI Styles.md` to find the style's **Icons** note (for Dark Candy: `UI/Dark Candy Icons.md`) and follow
that note alone: it holds the rules, the steps, the drawing helper and worked examples. Icons are drawn in the
owner's Figma through the `figma-console` MCP; if the Desktop Bridge plugin is not connected, ask the owner to open
it. Show the result beside the style's approved set, and upload only when the owner says so. A style without an
Icons note has no icon method yet: say so and ask whether to derive one from references (section 6).

Working with the owner on icons (learned over several sets; the drawing rules themselves stay in the Icons note):

- Read the note's "Mistakes that were made on the way" before drawing, not after a rejection: most review rounds
  repeated a mistake already listed there on a new kind of part.
- When the subject is open ("a home icon", "a currency"), draw two or three different readings on one board and
  let the owner pick. When the owner names the fault of one part, redraw that part and leave the rest alone.
- Before showing, name the weak spots you can see yourself; the owner usually confirms them.
- Each new image needs the owner's yes before it is uploaded (an upload publishes it), also when it is a variant
  of an approved icon. Asking for an icon "to use" is not yet that yes: show it first.
- Export once at the note's size and make an icon larger in the UI (the ImageLabel's scale), never by re-exporting.
- After an upload, write the new ids into the Icons note's table in the same turn.

## 7. Log back (general rules only)

The owner's rule: workflow notes take rules that will hold in another project. Sort what you learned:

- True in any look (engine behaviour, layout, checking) → `UI/StarterGui UI Build Workflow.md` or `UI/UI Rules.md`.
- Only this look → that style's notes.
- Only this game (positions, scale values, paths, which style it uses) → the project's own note.
- A one-off failure → leave it out, or mark it "seen once".

## Talking to the owner

Chat in the owner's language. Show a capture rather than describing the result. One question
at a time when a decision is theirs (style, placement, missing art).
