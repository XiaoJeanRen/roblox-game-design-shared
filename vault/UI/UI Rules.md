---
type: workflow
source: global CLAUDE.md UI rules (from one earlier project, owner-approved)
status: first version; to be reviewed with the owner in a dedicated UI session
---

# UI Rules

Rules for building Roblox UI in every project. Moved here from the global CLAUDE.md on 2026-11-17: **this note is
now the only copy** (CLAUDE.md just points here). A UI-focused session will review and extend it with the owner.
The `ResponsiveUIScale` convention also appears in that module's docs in ReusableRobloxSystems (`AI.md`,
`README.md`, `install.md`, `docs/AUTHOR_STEPS.zh-TW.md`): change them together.

## Scaling
- Every root frame directly under a ScreenGui uses an **Offset** Size, with a child `UIScale` named
  `ResponsiveViewportScale`, CollectionService tag `UIScale`, and number attributes `MinScale` / `MaxScale` always
  set. Module: `ResponsiveUIScale` (see [[Reusable Modules]], Systems topic); call `ResponsiveUIScale.start()` once
  on the client.
- There is **no fixed design resolution**: the owner builds in Studio's "current device" viewport, whose size changes
  as Studio panels are resized, and sets MinScale / MaxScale by hand when testing. Values differ per project / root
  (Scrap To Gold's LeftContainer: Min 0.35, Max 1). A new root copies both attributes and its size range from an
  existing root in the same project; with none, use the module defaults and tell the owner they need tuning.
- Never put it on full-screen roots.
- The `ResponsiveUIScale` module and its defaults are **the owner's to adjust** (owner rule 2026-11-25): AI does
  not edit the module, change its defaults, or raise its numbers as a problem.

## Positioning: locator containers
Learned from Scrap To Gold `Hud/LeftContainer`.
- Screen-edge UI sits in a transparent **locator** Frame that pins its content to one screen spot on every device
  (e.g. left-middle). Content inside is stacked by a UIListLayout, never placed by hand.
- The locator's AnchorPoint matches the spot (left-middle = (0, 0.5)). The **edge margin is Offset** (`{0,20}`), so
  it stays a fixed gap from the edge instead of a Scale fraction. The centring axis uses Scale, and may sit a bit off
  centre on purpose (LeftContainer Y = 0.43).
- The ScreenGui uses `IgnoreGuiInset = true` + `ScreenInsets = DeviceSafeInsets`, so notches are handled by Roblox.

## Inside roots
("Root" = the main Frame of a UI, directly under the ScreenGui; the owner calls it the main Frame.)
- Scale vs Offset follows **whether ResponsiveUIScale scales it**: a main Frame with `ResponsiveViewportScale` is
  sized in Offset, and its contents may use Offset too (the UIScale scales them all), as in Scrap To Gold's
  LeftContainer (rows 60, icons 60x60, grid cells 80x80). UI not under ResponsiveUIScale (e.g. full-screen) uses
  Scale. Exceptions are the owner's call; when adapting existing UI, keep the source's units.
- Always Offset: UIPadding paddings, UIListLayout Padding, UIGridLayout CellPadding; children of an
  AutomaticCanvasSize ScrollingFrame along the auto axis.
- LayoutOrder in multiples of 100 (scripts too: `i * 100`).
- Stacked content = section Frames in a UIListLayout with Offset Padding, never hand-placed.
- Gaps / margins come from UIPadding (Offset), never by shrinking Size (`{1,-16}`) or nudging Position.
- Objects that must escape a layout go in a Folder inside the parent. The parent's UIPadding still applies to them
  (measured 2026-11-24); a Folder does not escape clipping either: for that, use an unclipped wrapper frame.

## Text
- Default: `TextScaled = true` + a UIPadding (Offset) inside the label; the padding is what keeps the text from
  growing past an edge. Normally no UITextSizeConstraint.
- Some labels use a fixed TextSize instead (e.g. Scrap To Gold currency rows, 42); that is the owner's call per case.
  When copying or adapting existing UI, keep whichever the source uses; don't convert one to the other.
- Font weight Regular by default; Bold only when asked.

## Buttons
- AnchorPoint (0.5, 0.5); a TextButton / ImageButton with a `Label` child.
- A button inside a list / grid layout is wrapped: a transparent slot Frame (Size, LayoutOrder) holding the button
  as `Btn` (Position 0.5,0.5, Size 1,1).

## Stroke, corners
- UIStroke thickness whole numbers; a clipping parent needs padding at least the stroke width.
- UICorner is a per-project choice (a project may ban it).

## Content
- **Icons are square**: an icon ImageLabel has equal width and height (128x128, never an odd size like 128x118),
  or a `UIAspectRatioConstraint` of 1, so the image is never stretched on one axis. This is about the icon only;
  the card or cell around it can be any shape (owner's clarification 2026-11-25). Icons are ImageLabels of
  uploaded images.
- **Show with pictures and short values, not sentences** (owner 2026-12-07): a reward is an icon + "x3" / "+5%",
  not "+5% luck, 3 Boss Tokens". A long track of steps (milestones) shows only the next one.
- **No information inside a claim button** (owner 2026-12-07): the reward is shown beside or under its progress
  bar; when it can be claimed, the bar itself becomes the button and its text changes from the progress to CLAIM.
- **UI that sells a product** (shop, product card, offer button, a product's icon): answer the questions in
  [[Selling UI]] first (one key value per card, visible quantity, colour by product type, the pay colour on pay
  buttons only).
- No emoji in UI. Builder Icons (RichText font family, bold) only when the owner names an icon.
- Look / style rules live in one note per style, which may override the defaults above (font weight, corners).
  **No style is the default**: one is applied only when the owner names it or the project already uses it
  (owner rule 2026-11-25). The list of styles and how to pick one: [[UI Styles]].

## Code and ownership
- Join state is set in code, never trusted from Studio Enabled / Visible (the owner hides UI while editing);
  `*Template`s and start-hidden panels are listed in code.
- Templates cloned into PlayerGui and kept: `ResetOnSpawn = false`.
- **No device-based layout in code** (owner rule 2026-12-09): code never moves, resizes or shows / hides UI by
  device, input type or screen size (no `PreferredInput` / `TouchEnabled` branches for positions, no "on phones
  open closed"). One layout for every device; device tweaks are the owner's, in the place, or on request. Gamepad
  button art / text swaps (Gamepad section) are allowed: they change art, not layout.
- Full-screen overlays (cinematic bars, screen-edge glow, fades, flashes, tints) are built edge to edge from the
  start: their ScreenGui uses `ScreenInsets = None` (code-made or in the place); the default safe-area insets leave
  a framed strip on notched phones. A project check that makes every code-made ScreenGui state its insets catches
  it. Check any new full-screen effect once on a
  notched phone in the device simulator (iPhone 14 landscape), not only a phone without a notch.
- AI builds a first version of new UI in Studio via MCP when asked; after that the owner adjusts it and AI only
  binds code, never editing the owner's UI objects unasked.
- Checking UI by screenshot: Roblox_Studio `screen_capture` in Edit shows StarterGui ScreenGuis when
  `StarterGui.ShowDevelopmentGui` is true and the ScreenGui is Enabled (verified 2026-11-24). With that toggle off,
  nothing shows. BillboardGuis and phone fit still need a playtest. Details: [[StarterGui UI Build Workflow]] "Checking the result".
- Screen points from `AbsolutePosition` (fly-to-HUD coins, pops at a counter): AbsolutePosition is measured from
  below the top bar for **every** ScreenGui, `IgnoreGuiInset` ones included (such a ScreenGui itself reports
  y = -inset). Convert with `abs - layer.AbsolutePosition` (the layer that draws the effect), never by adding the
  inset only for non-ignoring guis. `WorldToViewportPoint` is already full-screen. (Adding the inset instead
  puts the point one top bar too high.)

## Gamepad
- Switch hints and selection on `UserInputService.PreferredInput` (and its changed signal), not on
  `GamepadEnabled`: a PC with a pad plugged in is still a mouse player until the pad is used. Button art from
  `UserInputService:GetImageForKeyCode`, so Xbox and PlayStation each get their own.
- Roblox's D-pad images are a white cross with the arrow cut out: on a transparent background they read as a plain
  "+". Give them a dark backing (a small dark rounded square) so the direction shows.
- Every window: set `GuiService.SelectedObject` to a default button when it opens, make the window a
  `SelectionGroup` with `SelectionBehavior* = Stop`, B closes it, and re-select the default if the selection goes
  empty while it is open (no dead ends). When the last window closes, clear the selection for a moment: Roblox
  moves it to the nearest button (a HUD button), which then swallows the world keys.
- A `ScrollingFrame` is `Selectable` by default and then takes the selection as a whole, so the buttons in it
  cannot be reached: set `Selectable = false` on every list that has buttons (keep it on for a text-only list, so
  the stick can scroll it). Roblox scrolls only the selected button into view: scroll the button's whole card in
  yourself, and scroll to the very top when the card is near the top (the list's title shows).
- Put a B badge on each window's close button.
- Pointer-only inputs have no gamepad path and need one each: `ClickDetector` (add a `ProximityPrompt` beside it,
  enabled on the client only while a gamepad is used), buttons in a `BillboardGui` (bind keys and show their images
  on the buttons), hover popups (show them on `SelectionGained`), world clicks (a key that picks the target in front).
- Testing: Studio MCP key simulation sends gamepad KeyCodes as `UserInputType.Keyboard`, leaves `PreferredInput`
  on keyboard, and cannot send B or D-pad up (bound to Roblox's core UI). Add a Studio-only test switch that makes
  the client act as on a gamepad and accept those events; press A on the selection with `Return`. A real controller
  still has to be tried by the owner.

## World boards (SurfaceGui)
- PixelsPerStud mode at **50 px/stud** for any board read up close (10-25 looks blurry). Roblox draws text at
  100 px at most, so a big title cannot get sharp from a higher PixelsPerStud alone: put the content in a frame of
  the old canvas size with a `UIScale`; text drawn through a UIScale is not held to 100 px (verified 2026-12-06).
- The 100 px limit also stops `TextScaled`: inside such a UIScale frame, or on a BillboardGui sized in studs seen
  from close by, a TextScaled text stops growing at 100 screen pixels while images beside it keep growing. Text
  that must fill a big row there gets a `TextSize` set from the row's height instead (verified 2026-12-09).
- Setting `TextWrapped = false` switches `TextScaled` off (set TextScaled last, or leave TextWrapped alone).
- A UIStroke on a BillboardGui sized in studs: `StrokeSizingMode = ScaledSize` (Thickness = a share of the
  text's box), or the outline is thick far away and thin close by.
- Row templates kept inside a SurfaceGui go in a Frame with `Visible = false`: a Folder does not hide its
  children, they are drawn (verified 2026-12-11).
- `UITextSizeConstraint` limits are real pixels and are not multiplied by a parent `UIScale`: inside a UIScale 2
  frame a Max of 50 draws the text at 25. For a title that must shrink for long languages there, set `TextSize`
  and lower it while `TextFits` is false (verified 2026-12-11).
- Names in other scripts (CJK, Cyrillic, Thai) fall back to a thin font beside a bold display font. A
  `Font.new(<family>, Enum.FontWeight.Heavy)` keeps the Latin look and makes the fallback bold (seen once,
  FredokaOne, 2026-12-11).

## Changelog
- 2026-12-12: project references trimmed (overlay insets, AbsolutePosition, SurfaceGui tool path, UICorner);
  the rules are unchanged.
- 2026-12-11: World boards: Folder children are drawn, UITextSizeConstraint ignores UIScale, Heavy weight for
  fallback fonts.
- 2026-12-09: Content: pointer to the new [[Selling UI]] note.
- 2026-12-09: World boards: TextScaled's 100 px limit, TextWrapped = false switches TextScaled off, scaled strokes
  on stud-sized BillboardGuis.
- 2026-12-09: No device-based layout in code; full-screen overlays use ScreenInsets None.
- 2026-12-08: Gamepad section (input switching, D-pad art backing, window selection, pointer-only inputs, testing).
- 2026-12-07: Content: pictures and short values instead of sentences; no information inside a claim button.
- 2026-12-06: AbsolutePosition / top bar inset rule; World boards section (50 px/stud, UIScale for big text).
- 2026-11-25: "item display cards are square" corrected to "icons are square" (the rule was always about
  stretched icons, not card shape).
- 2026-11-25: `ResponsiveUIScale` and its defaults are the owner's to adjust.
- 2026-11-25: styles are opt-in (owner rule); the style list moved to [[UI Styles]].
- 2026-11-24: Folder rule clarified (padding still applies; clipping needs a wrapper), from the Classic UI blind test.
- 2026-11-24: style rules now live in per-style notes (first: Classic Stud UI Style); edit-mode screenshots do
  render ScreenGuis when ShowDevelopmentGui is on (corrects the old "check in a playtest only" line).
- 2026-11-17: removed the Shadow rule and the Look / reference-style rules; to be rebuilt with the owner.
- 2026-11-17: dropped the fixed MinScale 0.5 / MaxScale 1.4 and "build at 1/1.4" rule (wrong: owner builds in the
  current-device viewport and tunes per project); added locator containers. Same fix in ResponsiveUIScale docs.
- 2026-11-17: text = TextScaled by default, fixed TextSize by owner's call. Inside roots: units follow whether
  ResponsiveUIScale scales the Frame (Offset) or not (Scale), replacing "everything Scale".

## Related
- [[UI]]
- [[StarterGui UI Build Workflow]]
- [[UI Styles]]
- [[Selling UI]]
- [[Reusable Modules]] (Systems topic)
