---
type: workflow
status: in use (first used on one project, 2026-11-21)
---

# StarterGui UI Build Workflow

How AI builds a first version of a game's UI as real instances in StarterGui (never generated at runtime), then binds
code to it (owner rule 2026-11-21: "UI in StarterGui, not made by code"). Follows [[UI Rules]].

## Method
- One edit-time **builder ModuleScript** (e.g. `tools/build-ui/BuildUI.luau` in the project) with one function per
  ScreenGui and small helpers (root with `ResponsiveViewportScale`, header, button slot + `Btn` + `Label`, label with
  padding + stroke). Run it in Edit with Studio MCP `execute_luau`. After the owner starts editing the UI, never
  run it again.
- **The builder is a throwaway tool, not game code** (owner's view 2026-11-25: a shared library AI fetches when
  needed; nothing builds UI after a player joins). It never sits in the game's synced source and never ships.
  Keep it in a temp folder, or the project's unsynced `tools/` folder, and load it over localhost ("Loading builder
  files from disk"). The shared part is a style's kit, kept in its vault note and extracted when needed.
- A **UI structure check** module (`Tests/UIChecks`) lists every path the code binds to and asserts: all paths
  exist, ScreenGui settings, every root Offset-sized with a tagged `ResponsiveViewportScale` + Min/Max, no emoji.
  Code and checks share one path list, so a renamed object fails loudly.
- Code only clones `*Template` instances and sets join state (Visible / Enabled) in `Start`.
- **One join-state table** (e.g. `src/Client/Lib/UiDefaults.luau`, run by the client bootstrap before any
  controller): each ScreenGui's Enabled, every element shown except `*Template`s and a START_HIDDEN list. Then the
  owner can hide any UI in Studio while editing and the game still starts right (owner rule 2026-11-22). Test it by
  hiding every ScreenGui and element in Studio, playtesting, and checking the join state (`Tests/UiStateChecks`).
- Look at it in a screenshot in Edit (fast, good for look iteration; see "Checking the result" below); use a
  **playtest** for join state and anything code-driven. Then check the smallest phone with the Device Simulator
  (Roblox_Studio skill `rbx-device-simulator-lua`; Galaxy A06 = 705x338 viewport).

## Rules
- **Creator Store icons are Decals**: `ImageLabel.Image` needs the image id. Resolve with
  `InsertService:LoadAsset(decalId)` (server / playtest) and read the Decal's `Texture`, or in Edit with
  `game:GetObjects("rbxassetid://" .. decalId)[1].Texture`. The decal id shows nothing.
- A white icon + `ImageColor3` gives any colour.
- **MinScale per root, not one value**: the largest panel times MinScale must fit the smallest phone height (338 px),
  so keep panels under ~640 px design height.
- **Keep the bottom corners free on phones**: the Roblox thumbstick (bottom-left) and jump button (bottom-right)
  sit there, and a hotbar spans most of the bottom width; stack corner UI above the hotbar.
- UI sharing one screen spot (e.g. top-centre toasts and a top-centre bar) is placed so they can't overlap.
- **A child named `Name` can't be read as `x.Name`** (that's the property): use `x:FindFirstChild("Name")`.
- `IgnoreGuiInset` ScreenGuis: add `GuiService:GetGuiInset()` to `InputObject.Position` for drag hit-tests.
  `AbsolutePosition` also leaves the top-bar inset out, so placing one element under another by its
  `AbsolutePosition` lands too high; add back `el.Position.Y.Offset - el.AbsolutePosition.Y` (also absorbs UIScale).
- Project values (paths, MinScale numbers) go in the project's note (under `Game Design/Games/`, Game Design topic).
- **Screen-edge blocks: one root per screen spot** (Offset size, tagged scale, AnchorPoint = the spot, Offset edge
  margin, content stacked by a UIListLayout). Blocks centred on their edge can overlap on a small viewport: check
  the smallest size, and move a side block a little off centre rather than shrinking it.
- With `TextScaled`, do not put manual `\n` in a caption: the forced break plus auto-wrap splits lines in odd
  places. Let the label wrap by itself.
- Small buttons (under ~36 px tall) need a smaller text padding, or the scaled text shrinks to nothing.

## Look through StyleSheets (owner decision 2026-11-25)
A registered style's look is carried by Roblox StyleSheets, not by properties a builder writes on every instance.
Evidence and engine details: [[StyleSheet Evaluation]]. This is for UI built in a registered style from now on;
existing UI built another way is left as it is unless the owner asks.
- **Two builders per style**: a screen builder writes structure (instances, layout, content, tags); a sheet
  builder writes the look as `ReplicatedStorage.UIStyles.<Style>` (`Tokens` + `Design`). A ScreenGui shows the look
  through a `StyleLink` to `Design`. The sheets are instances that stay in the place and ship with the game.
- **A property written on an instance beats the style.** So a screen builder never writes a property a rule sets.
  What stays on the instance: Size, Position, AnchorPoint, LayoutOrder, ZIndex, paddings, layouts, Text, Image,
  and content colours (this item's tint, this caption's colour).
- **Tags are the link** and start with `Ui`. A state that changes the look (selected, locked, inactive) is a tag
  too: game code adds or removes the tag instead of writing colours.
- A rule can create UI components (corner, stroke, gradient, padding, constraints) but not Frames or ImageLabels:
  **decor layers are real tagged instances** whose image and transparency come from the sheet.
- Components a rule creates are **not in the Explorer**. Whole style: change the rule or a token (Style Editor).
  One instance: add a real component to it by hand (a real `UICorner` replaced the styled one in a test).
- **Code reads `instance:GetStyled("Prop")`** for anything the sheet sets; the raw property holds the default.
  Code that writes a styled property takes it over until `ResetPropertyToDefault`.
- **One driver per property**: button feedback and other motion belong to `UIMotion`
  ([[UI Interaction and Motion]]). A sheet carries no `:Hover` / `:Press` rules on something `UIMotion` animates.
- After building a sheet, every rule's `SelectorError` must be empty. A misspelt **property** name fails
  silently, so compare a capture with the reference as well.
- Running the sheet builder again refills the existing sheets, so `StyleLink`s keep working, but it **resets
  anything tuned by hand in the Style Editor**. When the style's sheet is already in the place, link to it; rebuild
  only after adding a colour or changing a rule, and ask the owner first if they may have tuned it.
- A ScreenGui cloned into PlayerGui keeps its look (measured in a playtest). `*Template`s cloned at runtime inside
  a linked ScreenGui are styled too (measured in a playtest 2026-11-26): tags are copied with the clone.
- **Moving existing UI onto a style breaks colour code**: components a rule creates are not instances, so code
  like `btn.UIStroke.Color = ...` errors, and a colour written on a styled surface beats or tints the style. Before
  linking, grep the game code for `BackgroundColor3`, `UIStroke`, `UIGradient` writes on UI and turn each into a
  tag swap (a small `Skin` helper: set the skin tag, add / remove `UiSelected`). An object whose stroke code tweens
  (e.g. fading text) keeps a real `UIStroke` child, which replaces the styled one. (2026-11-28.)
- **One template, many looks**: game code changes a clone's look by swapping tags (a skin tag for rarity, a state
  tag for selected), never by writing colours. Example: [[Classic Stud UI Kit]] "Inventory (list screen)".
- A property written with its **default value** does not count as written (`IsPropertyModified` stays false) and
  the style still applies. Only a non-default write beats the style.
- Cost of styling many clones at once (one PC, Studio playtest, 200 cells of 13 instances): about 75 ms of script
  for the clones either way, and the next frames took about 210 ms linked against 125 ms unlinked. A long list is
  a visible hitch with or without styles: fill it in batches over frames, or reuse cells, when lists get that long.

## Loading builder files from disk
Builder code (a project's unsynced `tools/` folder, a style kit, a throwaway sample) is loaded over localhost.
The script is `<user home>\.claude\skills\roblox-ui\scripts\ui_files.mjs` (part of the `roblox-ui` skill, installed separately).
1. Kit code kept in a vault note: `node <script> extract <dir> <note.md>...` writes every code block marked
   ``File: `name.luau` `` into `<dir>` (the project's builder folder, or a temp folder for a sample). After
   changing a file, `node <script> inject <dir> <note.md>...` writes it back, so the note stays the single copy.
2. Serve the folder in the background: `node <script> serve <dir> [port]` (default 34911), and stop it when done.
   This machine has no real Python (`python` is the Windows Store stub), so use Node.
3. Run in Edit through the **robloxstudio** MCP `execute_luau` (the Roblox_Studio MCP blocks HTTP to 127.0.0.1 on
   published places):
   ```lua
   local Http = game:GetService("HttpService")
   local function load(name)
       return assert(loadstring(Http:GetAsync("http://127.0.0.1:34911/" .. name, true), name))()
   end
   ```

## Checking the result
- Roblox_Studio `screen_capture` in Edit shows StarterGui ScreenGuis when `StarterGui.ShowDevelopmentGui` is true
  (Studio's UI-visibility toggle) and the ScreenGui is Enabled.
- Clean background: a temporary full-screen backdrop Frame inside your own ScreenGui (remove it after), which
  leaves a shared camera alone; or point the camera at empty sky.
- `ResponsiveUIScale` does not run in Edit: every root shows at scale 1, so a large root is cut off and several
  roots overlap. Read `workspace.CurrentCamera.ViewportSize`, set each root's `UIScale.Scale` so it fits (about
  0.9 for a 600 px tall root), capture, then set it back to 1.
- When several sessions share one place, an Enabled ScreenGui covers everyone's captures: keep your ScreenGui
  `Enabled = false` and enable it only for the capture. Never flip `ShowDevelopmentGui` yourself; if it is off,
  clone the root into a `SurfaceGui` (FixedSize canvas 1280x720, `LightInfluence = 0`) on a far-away anchored Part.
  A new SurfaceGui is blank in the first capture: capture twice. Delete the Part afterwards. This view is softer
  and darker than the real UI.
- A ScreenGui copy or a BillboardGui in CoreGui does not show up in captures, and neither does a BillboardGui in
  StarterGui while UI visibility is off (reported by a test session, not re-checked).
- **A BillboardGui does not show in playtest captures either** (robloxstudio `capture_screenshot`; seen on two
  UIs, one in PlayerGui with an Adornee and one parented to a part in Workspace, while the owner saw both in
  Studio). To see its look: in the running client, clone its root frame (and its `StyleLink`) into a `SurfaceGui`
  (`ZIndexBehavior = Sibling`, `LightInfluence = 0`) on an anchored Part in front of the camera, and capture that.
  Check behaviour by reading properties (`Visible`, sizes, text) with a client eval, and say the real view was
  not captured.
- Scroll a `ScrollingFrame` for a capture by setting `CanvasPosition`, and reset it after.
- To keep a capture as a file: the `screen_capture` result names a source file under `.claude\projects\...\
  tool-results\`. Its path is longer than 260 characters, so Windows PowerShell 5.1 reports "does not exist":
  copy it with the Bash tool (`cp`).
- If another ScreenGui is Enabled and is not yours to touch, raise your own `DisplayOrder` for the capture and
  set it back (seen once; whether the backdrop alone would cover it was not tested).
- An image id used in a place for the first time can still be loading in the first capture (the image is simply
  missing). Capture again, or `ContentProvider:PreloadAsync` the labels first, before deciding an id is wrong.

## GUI engine facts (measured in Studio)
- A `UIGradient` under a TextLabel colours the text only; the label's `UIStroke` keeps its own colour.
- A `UIGradient` under an ImageLabel tints the image (multiply): a white-base image plus a gradient gives the
  pattern in that gradient's colours.
- An **image** stretched to a different aspect ratio loses its angles and looks blurry. A shape that must stay
  crisp at any size is drawn with a Frame + `UIGradient` whose `Transparency` has hard steps.
- `UIFlexItem` with `FlexMode = Fill` inside a `UIListLayout` gives equal-width cards and "fill the rest" rows
  without size arithmetic.
- A parent's `UIPadding` applies to GuiObjects inside a Folder too (200 px parent, 20 px padding → the Folder
  child is 160 px, offset 20). A Folder only takes the object out of the layout; to escape **clipping**, parent the
  object to an unclipped slot frame that wraps the clipped one.
- The Robux glyph is `utf8.char(0xE002)` (renders in a Montserrat label).
- Player headshot in an ImageLabel, also in Edit: `rbxthumb://type=AvatarHeadShot&id=<userId>&w=150&h=150`.
- A ScreenGui made with `Instance.new` has `ZIndexBehavior = Global`: children with a lower ZIndex than their
  parent draw under it and vanish. Set `Sibling` on every ScreenGui a script creates. The same holds for a
  BillboardGui / SurfaceGui a builder creates: with `Global`, a skinned frame's low-ZIndex "Face" child drew under
  a sibling and the surface looked black (2026-12-03).
- **A BillboardGui sized in studs with a pixel design inside**: strokes, corners and text sizes are pixels and do
  not shrink with distance. Give the root frame a fixed design size and a `UIScale`, and set
  `Scale = billboard.AbsoluteSize.X / designWidth` every frame (cheap: only write when it changed). Keep the root
  `Visible = false` until that scale has been set, and again whenever `AbsoluteSize` is 0 (off screen, beyond
  `MaxDistance`): otherwise it is drawn for one frame at the old or the template's scale and flashes huge
  (the owner saw it on join). `AbsoluteSize` keeps updating while the root is hidden.
- A `UIStroke` under a TextButton or TextLabel outlines the **text**; for the box outline set
  `ApplyStrokeMode = Border`.
- A hard bottom shadow drawn as a black band inside a surface's own `UIGradient` **squares off the surface's
  bottom corners** (the coloured part ends in a straight line, and the round corners fall inside the black). For
  a raised surface use two frames: a black backing with the outline, and a shorter face on top with its own
  `UICorner` and the gradient. The shadow thickness is then a pixel value, not a fraction of the height.
- **`UIShadow`** (new UI component, tried 2026-11-27): draws a shadow of its parent's shape, following its
  `UICorner`. Properties: `Color`, `Transparency`, `BlurRadius` (UDim), `Offset` and `Spread` (UDim2), `Inset`
  (shadow inside the parent), `Mode` (`ApplyShadowMode.Shape` / `.Text`), `ShowBehindParent`, `ZIndex` (negative,
  orders several shadows), and a child `UIGradient` can colour it. A StyleSheet rule can create it
  (`.Tag::UIShadow`), so a soft drop shadow needs no extra instance. It shows in Edit captures.
  - `Inset = true` + a child `UIGradient` shades a surface in two directions without an image: pale background,
    saturated shadow from all four sides (an inner glow, a rim, a vignette). A rule can create the nested
    gradient too: `.Tag::UIShadow::UIGradient`.
  - A blurred inset shadow is about half strength at the very edge: use a stronger colour than the edge should
    show and a positive `Spread` to move the full-strength zone inward. A negative `Offset` Y makes it thicker
    at the bottom.
  - `BlurRadius` scale is relative to the parent's shorter side; `Spread` / `Offset` scales to its width and
    height. Scale values keep one recipe valid at any size.
  - One inset shadow falls off by the same distance on every side. A wide surface that needs a long falloff
    across and a short one down takes two layers: the frame's own horizontal `UIGradient` for across, and the
    inset shadow (negative X `Spread` to push it out of the sides) for top and bottom.
  - Not tried yet: text mode.
- A rotated child of a `ScrollingFrame` is still clipped by it while scrolling (seen once).
- `ImageRectOffset = (w, 0)` with `ImageRectSize = (-w, h)` mirrors an image horizontally (seen once).
- **Telling a touch screen apart**: in the Device Simulator a phone reports `TouchEnabled`, `MouseEnabled` and
  `KeyboardEnabled` all true, so "touch and no mouse" never fires there. `UserInputService.PreferredInput`
  (`Enum.PreferredInput.Touch`) does, and it has a changed signal for players who switch (seen 2026-12-04).
  Bottom-left UI on touch must clear the thumbstick (see Rules, "Keep the bottom corners free").
- **An ImageLabel at `ImageTransparency = 1` is never fetched**, and its `IsLoaded` stays false even after
  `ContentProvider:PreloadAsync` on it returns. An image that should fade in once it has arrived starts at 0.98
  and waits for `IsLoaded` (seen twice, 2026-12-09 and 2026-12-10).
- **A full-screen picture wider than 1024 px is cut into tiles** (Roblox shrinks an upload to 1024 px a side). The
  second tile starts a few pixels before the first ends, with the same pixels there, so scaling never opens a seam.
  Never fade two overlapping tiles by `ImageTransparency` (the shared strip shows twice as strong): fade a cover
  frame over them, or first switch the second tile to `ImageRectOffset` / `ImageRectSize` without the overlap.
  A picture that must cover any screen shape is sized in code: `max(viewX / w, viewY / h)` times its size, centred.

## Picking images
- Compare many candidates at once: open
  `https://thumbnails.roblox.com/v1/assets?assetIds=<ids>&size=420x420&format=Png` in the built-in browser, then
  open one returned `tr.rbxcdn.com` image and replace the page body with a grid of all the image URLs on a coloured
  checker background. One screenshot shows dozens, including transparency. (The JSON page blocks inline images, so
  the grid has to live on the image host.) The robloxstudio MCP `search_assets` returns far shorter results than
  Roblox_Studio `search_asset`: use it to collect candidate ids.
- A thumbnail that looks fine does not mean the image loads in a place. After resolving decal → image id, check
  each with `ContentProvider:PreloadAsync({label}, function(_, status) … end)` and keep only `Success` (seen once).

## Tried and not adopted
- **Vide** (third-party reactive UI library): **not adopted (owner decision 2026-11-25).** Its usual use
  (creating the instances at runtime) breaks the "UI in StarterGui, not made by code" rule; using only its
  reactive state on StarterGui instances fits the rule, but in a small trial that was more code than plain
  binding with no gain for hand-editing. Bind UI with plain code. Details: [[Vide Evaluation]].

## Changelog
- 2026-12-10: transparent images are not fetched (start at 0.98); wide full-screen art as overlapping tiles.
- 2026-12-03: BillboardGuis: not in playtest captures (SurfaceGui preview instead), `Sibling` on builder-made
  billboards, studs-sized billboard with a fitted `UIScale` hidden until the scale is set.
- 2026-11-28: restyling existing UI: turn code colour / UIStroke writes into tag swaps first.
- 2026-11-27: `UIShadow` inset + gradient measured as a replacement for a glow image.
- 2026-11-27: `UIShadow` added to the engine facts (owner pointed it out; drop shadow by a style rule works).
- 2026-11-27: engine fact added: an in-gradient shadow band squares off bottom corners; use backing + face.
- 2026-11-26: list screens: runtime template clones are styled (playtest), one template + tag swaps, default-value
  writes do not beat a style, cost of styling 200 clones measured.
- 2026-11-25: "Look through StyleSheets": the owner adopted StyleSheets as the carrier of a style's look after
  the trial in [[StyleSheet Evaluation]]; the Classic Stud kit was rewritten that way.
- 2026-11-25: Vide tried and not adopted (owner decision); details in [[Vide Evaluation]].
- 2026-11-25: the builder is a throwaway tool outside the synced source, loaded over localhost (replaces "keep it
  in a synced folder while iterating"); Vide noted as an option to try.
- 2026-11-25: style-neutral parts of the Classic Stud notes moved here (loading files, checking the result, engine
  facts, picking images, screen-edge roots, TextScaled line breaks), after the owner's rule that styles are opt-in
  and general rules are kept apart ([[UI Styles]]).
- 2026-11-24: one project's lessons rewritten as general rules; its values moved to its project note.
- 2026-11-24: edit-mode `screen_capture` renders ScreenGuis (with ShowDevelopmentGui on); decal → image id in Edit
  via `game:GetObjects`. Both from the Classic Stud UI session.

## Related
- [[UI]]
- [[UI Rules]]
- [[UI Styles]]: which looks exist and when one is applied
- [[Classic Stud UI Kit]]: a style-specific builder made with this method
- [[Studio MCP Know-how]] (Tools topic): which MCP runs what
