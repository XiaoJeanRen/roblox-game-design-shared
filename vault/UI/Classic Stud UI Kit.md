---
type: workflow
status: verified 2026-11-26 (sheet-based kit: kit, sheet and the examples loaded from files and built in the sandbox place; blind-tested by a fresh agent; button feedback and runtime-cloned list cells checked in playtests)
updated: 2026-11-26
---

# Classic Stud UI Kit

Edit-time Luau that builds [[Classic Stud UI Style]] in two parts (owner decision 2026-11-25,
[[StyleSheet Evaluation]]; general rules in [[StarterGui UI Build Workflow]] "Look through StyleSheets"):
- **`classic_ui_kit.luau`**: helpers that build the **structure** as real StarterGui instances: layout, content
  and tags. No colours, fonts, corners or strokes.
- **`classic_ui_sheet.luau`**: builds the **look** as StyleSheets in `ReplicatedStorage.UIStyles.ClassicStud`
  (`Tokens` + `Design`, 144 rules). A ScreenGui shows the look once a `StyleLink` points at `Design`.

Both are builders: run them in Edit, never at runtime, and never run a screen builder again on UI the owner has
started editing. The sheet builder refills the existing sheets (links hold), which also **resets anything tuned by
hand in the Style Editor**: run it only when the sheet is missing or a skin / rule changed, and ask the owner first
if they may have tuned it.

This note is longer than one file read (about 970 lines). Sections: How to use, tags, Building a new screen, HUD,
`classic_ui_kit.luau`, `classic_ui_sheet.luau`, Shop example, HUD example, Inventory (list screen) example,
Motion parameters, facts, changelog.

## How to use
This style is used only when the owner asks for it ([[UI Styles]]).
1. Get the code as files and load it in Edit: [[StarterGui UI Build Workflow]] "Loading builder files from disk"
   (the blocks below are marked with their file names).
2. Build:
   ```lua
   local Kit = load("classic_ui_kit.luau")
   local design, ruleCount, errors = load("classic_ui_sheet.luau")(Kit)   -- errors must be empty
   local buildShop = load("classic_ui_sample.luau")
   local gui = Kit.mk("ScreenGui", {Name = "ShopGui", IgnoreGuiInset = true,
       ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets, ResetOnSpawn = false,
       ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, game.StarterGui)
   Kit.link(gui, design)
   buildShop(Kit, gui)
   ```
   If `ReplicatedStorage.UIStyles.ClassicStud.Design` already exists and you added no skin, do not rebuild it:
   `local design = game.ReplicatedStorage.UIStyles.ClassicStud.Design`, then `Kit.link(gui, design)`.
3. If the screen should react or move, prepare it now, before code binds to its paths: "Motion parameters" below
   (copy `ui_motion_prep.luau` into the same served folder as the kit files).
4. Look at the result ([[StarterGui UI Build Workflow]] "Checking the result"), then hand the UI to the owner.
5. After changing a kit file, write it back into this note with the same script's `inject`.

## What is a tag, what stays on the instance
- A helper never writes a property the sheet sets: a property written on an instance beats the style.
- On the instance: Size, Position, AnchorPoint, LayoutOrder, ZIndex, paddings and layouts, Text, Image, and
  **content colours** (an item's tint, a coloured caption, a section title's gradient).
- By tag (all start with `Ui`): `UiSkin` + `UiSkin<NAME>` (surface and its colours), `UiTex` and `UiInner` (the
  two real decor layers of a surface), `UiText` + `UiStroke0`-`UiStroke5`, `UiTextShadow`, `UiBtn`, `UiWindow`,
  `UiWindowClear`, `UiScroll`, `UiToast`, `UiDim`, `UiGloss`, `UiGlossImage`, `UiRays`, `UiRaysGlow`, `UiGlint`,
  `UiIcon`, `UiSilhouette`, `UiStar` + `UiStarOn` / `UiStarOff`, `UiInput`, `UiAvatar`, `UiOnline`, and the
  modifiers `UiNoOuter`, `UiNoInner`, `UiSelected` (thick white outline + gold inner border; game code may add / remove it at runtime).
- Raw `Kit.mk` in a screen builder is for structure. If it needs a look, give it a tag with `Kit.tag(obj, ...)`.
- Corners, strokes and surface gradients are created by the sheet and do **not** appear in the Explorer. To change
  one for the whole style, edit the rule or a token (`Ink`, `Font`, `TextColor`, `Radius`, `WindowRadius`); for
  one instance, add a real component to it by hand.

## Building a new screen with the kit
- Start from `Kit.root` (Offset size + tagged `ResponsiveViewportScale`), then a dark window frame, a header panel
  and a body, as in the example.
- Root size: design height about 600 px (Shop example 1070 x 600 with side tabs; a Pet Index with a detail column
  about 1260 x 600). Take proportions from the reference image. `MinScale` 0.35 / `MaxScale` 1 in `Kit.root` are
  placeholders the owner tunes.
- Header colour follows the screen's theme: `HEADER` (lime) or `HEADER_BLUE`; add another by keeping three
  near-equal bright stops, horizontal.
- Collection / index grids: one cell per item with a `Kit.RARITY` skin, `Kit.icon(area, image, {silhouette = true})`
  for an undiscovered item and `???` as its name, a `DETAIL` panel for the selected item, a `REWARDS` box, a
  `BAR_BLUE` wide action bar. The left "world" card and the small functional icons (book, globe) need art the vault
  does not have: ask the owner, do not fake them with shapes unless told to.
- A visible surface is always `Kit.panel` / `Kit.button` / `Kit.skin` with an entry of `Kit.SKIN` / `Kit.RARITY`
  (an ad hoc table is refused). Add a new colour as a new entry in `Kit.SKIN`: two or three colours that differ in
  **hue**, plus an `inner` tint; set `dark = true` for dark surfaces so the texture switches from light overlay to
  tinted Inlet. Then **run the sheet builder again**, so the new skin gets its rules.
- `Kit.window` returns a skinned `body` with **no** `Content` child: add your own transparent `Content` frame (or
  ScrollingFrame) inside it with `Kit.pad` + `Kit.list`, as both worked examples do. The kit has no grid helper:
  rows of `Kit.list`, or a UIGridLayout, by hand.
- Layout goes on the panel's `Content` frame (UIPadding + UIListLayout, `Kit.fill` for flexible children). Decor
  (`Kit.rays`, `Kit.gloss`) is parented to the panel itself so it ignores padding and is clipped by the panel.
- Two different escapes, do not mix them up: to escape a **layout** (UIListLayout / UIGridLayout), put the object in
  a Folder inside the parent ([[UI Rules]]); the parent's UIPadding still applies to it. To escape **clipping**
  (ribbon over a card edge), parent it to an unclipped slot frame that wraps the clipped card.
- An overlay that must ignore the parent's padding (a number sitting on the bottom edge of an icon) goes on the
  panel itself, next to `Content`, not inside it.
- `Kit.label(..., shadow = true)` returns the inner label; placement (`AnchorPoint`, `Position`, `Size`,
  `LayoutOrder`) belongs to the outer one and is passed in `props` as usual.
- Header gloss is `Kit.gloss` (gradient-drawn), two groups per header. `Kit.glossImage` is kept as an unused
  alternative: the owner chose the gradient version on 2026-11-24.
- To restyle an existing UI into this style: keep its hierarchy, names and sizes; link the ScreenGui to the sheet,
  give each visible frame `Kit.skin` (tags + the two decor layers), each text label the `UiText` + `UiStroke<n>`
  tags, each button a skin by meaning (green buy, red close, silver locked). Properties already set on those
  instances beat the style: reset the ones the sheet should own (`ResetPropertyToDefault`).
- **A skinned frame never holds a `UIListLayout` / `UIPadding` itself**: its two decor children (`Texture`,
  `InnerBorder`) would be laid out or inset with the content. `Kit.panel` solves this with a `Content` child. When
  code already binds to paths without `Content` (restyling an existing game), either place the skinned frame's
  children by offset, or keep the layout on a transparent frame and draw the skin as a same-size `...Bg` sibling
  behind it (the parent then must not have a layout). A `Folder` does not help: the sheet's `> .UiInner` /
  `> .UiTex` rules only match direct children. (One project's rebuild, 2026-11-28: all screens kept their paths.)
- To convert a **screenshot** in another style: follow [[Classic Stud UI Conversion Examples]] (method, block → kit
  mapping, four builds).
- More pieces for forms and lists: `Kit.input` (text field), `Kit.avatar` + `Kit.headshot(userId)` (round player
  picture with online dot), `Kit.stars` (rating), `ROW` (list row skin; tag the selected row `UiSelected`),
  `HEADER_PURPLE`, `Kit.progress` with a `fill` skin for stat bars (a `Kit.SKIN` entry or its `colors`), and
  `Kit.window`'s `noClose`, `titleInset` and returned `Right` box (extra header buttons, badges).

### HUD (see the second worked example)
- One root per screen spot, made with `Kit.hudRoot(gui, name, size, anchor, position)`: Offset size, tagged scale,
  AnchorPoint = the spot, edge margin in Offset (12 px in the example). Content is stacked with a UIListLayout.
  Spots used: top-centre, left-middle, right-middle, bottom-left, bottom-centre, bottom-right, and a centred popup.
- HUD text that sits straight on the world (currency, quest rows, timers, prices) has **no panel**: just
  `Kit.label` with its stroke, coloured by meaning (cash green, quest title yellow, timer orange-red).
- `Kit.navButton` = square tile with a big icon, the label across the bottom edge and two star glints
  (`Kit.glints`, on the unclipped slot). `NAV_*` skins use an 10 px corner radius.
- `Kit.toast` = announcement line: dark band fading at both ends, text on top.
- `Kit.window(parent, name, size, order, {title, header, body, headerHeight, seeThrough})` builds header + close +
  body in one call. `seeThrough = true` with the `POPUP` body skin (`alpha`) keeps the world visible behind a popup.
- Small buttons (under ~36 px tall) pass `textPad` 3-4 to `Kit.button`, or the text shrinks to nothing.
- In Edit all roots show at scale 1 and overlap on a small viewport. For a capture set every root's `UIScale.Scale`
  to `viewportHeight / referenceHeight`, then set it back to 1.
- **Placement is the owner's per-project decision** (owner rule, 2026-11-25): the example's spots follow ref 17 and
  are not a template. In a real project take the layout from the owner's description or reference image and change
  only each root's `anchor` / `position` (and which blocks exist); keep the components and skins as they are. Ref 17
  uses the bottom corners that [[UI Rules]] keeps free on phones, so raise that when the owner picks a layout.

## Kit
File: `classic_ui_kit.luau`
```lua
-- Classic Stud UI Kit: edit-time helpers that build the STRUCTURE of the style as real instances (layout, content, tags).
-- The LOOK is not here: classic_ui_sheet.luau builds it as StyleSheets, linked per ScreenGui with Kit.link.
local CS = game:GetService("CollectionService")
local Kit = {}

Kit.IMG = {
	-- NOT RUNNABLE AS IS: upload your own copy of each image (sources in Classic Stud UI Style, "Image assets") and put
	-- its image id here; ids are per creator. `glow` is a free Creator Store image.
	-- transparent light overlays (white highlights): bright surfaces, no tint
	studOverlay = "rbxassetid://<your asset id>", -- 4x4 studs per tile
	studOverlaySquares = "rbxassetid://<your asset id>",
	-- white-base classic textures: tint with the surface gradient (multiply), dark surfaces
	inlet = "rbxassetid://<your asset id>",
	studL = "rbxassetid://<your asset id>",
	universal = "rbxassetid://<your asset id>",
	-- white effects on transparent
	sunburstBroad = "rbxassetid://<your asset id>",
	sunburstSoft = "rbxassetid://<your asset id>",
	sunburstFine = "rbxassetid://<your asset id>",
	glossBands = "rbxassetid://<your asset id>", -- 550x310, bands lean "\"; flip with ImageRect for "/"
	starGlow = "rbxassetid://<your asset id>",
	glow = "rbxassetid://118302663239247",
}
-- Function icons: free Creator Store images, placeholders until the game has its own icon set.
Kit.ICON = {
	shop = "rbxassetid://101064539544021", rebirth = "rbxassetid://15254183826", index = "rbxassetid://89532674667314",
	settings = "rbxassetid://89478528490458", magnet = "rbxassetid://139961200168481", shield = "rbxassetid://102299809371388",
	gift = "rbxassetid://80131772473021",
}
local IMG = Kit.IMG
local rgb, WHITE = Color3.fromRGB, Color3.new(1, 1, 1)
local INK = rgb(16, 14, 22)
Kit.INK = INK
Kit.FONT = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy)
Kit.ROBUX = utf8.char(0xE002)

-- Skins: colours are hue shifts at full brightness, never light-to-dark.
Kit.SKIN = {
	GREEN = {colors = {rgb(131, 255, 8), rgb(69, 243, 0)}, inner = rgb(176, 255, 120), outer = rgb(14, 66, 8)}, -- buy / claim
	RED = {colors = {rgb(255, 70, 70), rgb(225, 20, 45)}, inner = rgb(255, 140, 140)}, -- close
	GIFT = {colors = {rgb(232, 60, 232), rgb(157, 73, 226)}, inner = rgb(255, 150, 250)}, -- secondary square button
	LOCKED = {colors = {rgb(226, 226, 230), rgb(160, 160, 168)}, inner = rgb(246, 246, 250), outer = rgb(52, 52, 60)},
	BLUE = {colors = {rgb(40, 200, 255), rgb(0, 138, 245)}, inner = rgb(120, 225, 255)},
	GOLD = {colors = {rgb(255, 232, 60), rgb(255, 176, 0)}, inner = rgb(255, 246, 150)},
	PURPLE = {colors = {rgb(120, 60, 215), rgb(228, 86, 250), rgb(132, 56, 198)}, inner = rgb(150, 110, 255)},
	PINK = {colors = {rgb(255, 110, 215), rgb(232, 76, 200)}, inner = rgb(255, 160, 232)},
	RAINBOW = {colors = {rgb(255, 176, 96), rgb(110, 232, 176), rgb(104, 170, 255), rgb(196, 128, 255), rgb(255, 112, 150), rgb(255, 190, 96)}, rot = 25, inner = WHITE},
	HEADER = {colors = {rgb(112, 236, 76), rgb(63, 222, 43), rgb(89, 228, 54)}, rot = 0, inner = rgb(170, 250, 140)},
	HEADER_BLUE = {colors = {rgb(120, 214, 252), rgb(70, 196, 253), rgb(96, 208, 254)}, rot = 0, inner = rgb(190, 238, 255)},
	BAR_BLUE = {colors = {rgb(140, 205, 255), rgb(59, 150, 249)}, rot = 0, inner = rgb(200, 235, 255)}, -- wide action bar (Claim All)
	BODY = {colors = {rgb(64, 58, 80), rgb(54, 49, 68)}, dark = true, inner = rgb(92, 86, 112)},
	TRACK = {colors = {rgb(40, 36, 52), rgb(28, 25, 38)}, dark = true, inner = rgb(70, 64, 88)},
	DETAIL = {colors = {rgb(134, 134, 138), rgb(70, 70, 74)}, inner = rgb(170, 170, 176)}, -- neutral detail / preview panel
	REWARDS = {colors = {rgb(24, 72, 40), rgb(16, 50, 28)}, dark = true, inner = rgb(60, 200, 90)}, -- dark green reward box
	HEADER_PURPLE = {colors = {rgb(206, 110, 255), rgb(168, 72, 246), rgb(188, 92, 252)}, rot = 0, inner = rgb(232, 180, 255)},
	ROW = {colors = {rgb(46, 42, 60), rgb(36, 32, 48)}, dark = true, inner = rgb(84, 78, 104)}, -- list row inside a dark body
	-- HUD set (sampled from ref 17)
	ORANGE = {colors = {rgb(255, 208, 50), rgb(255, 165, 50)}, inner = rgb(255, 236, 150)}, -- orange header / top tab
	VIP = {colors = {rgb(255, 170, 40), rgb(254, 60, 24)}, inner = rgb(255, 214, 120)}, -- promo card
	NAV_RED = {colors = {rgb(248, 62, 130), rgb(246, 72, 67)}, inner = rgb(255, 150, 170), radius = 10},
	NAV_GOLD = {colors = {rgb(252, 226, 60), rgb(255, 161, 37)}, inner = rgb(255, 244, 150), radius = 10},
	NAV_BLUE = {colors = {rgb(68, 231, 240), rgb(31, 117, 245)}, inner = rgb(160, 240, 255), radius = 10},
	NAV_GREY = {colors = {rgb(230, 228, 230), rgb(110, 112, 114)}, inner = rgb(250, 250, 252), radius = 10},
	NAV_PURPLE = {colors = {rgb(220, 96, 255), rgb(138, 52, 226)}, inner = rgb(240, 180, 255), radius = 10},
	HEADER_RED = {colors = {rgb(255, 92, 80), rgb(236, 38, 50), rgb(250, 70, 66)}, rot = 0, inner = rgb(255, 160, 150)},
	WARN = {colors = {rgb(100, 38, 38), rgb(76, 28, 28)}, dark = true, inner = rgb(150, 60, 60)}, -- warning strip
	TRACK_WHITE = {colors = {rgb(255, 255, 255), rgb(232, 232, 238)}}, -- light progress track
	POPUP = {colors = {rgb(26, 30, 30), rgb(14, 18, 18)}, dark = true, alpha = 0.3, inner = rgb(70, 76, 80)}, -- see-through popup body
}

-- Rarity cells (collection / index grids), sampled from the references. Unlike panels and buttons, a rarity cell
-- drops to about 75 % brightness at the bottom within the same hue. Map your game's rarity names onto these.
Kit.RARITY = {
	Common = {colors = {rgb(120, 120, 124), rgb(78, 78, 82)}, inner = rgb(156, 156, 162)},
	Uncommon = {colors = {rgb(100, 253, 110), rgb(23, 189, 51)}, inner = rgb(170, 255, 170)},
	Rare = {colors = {rgb(20, 122, 250), rgb(8, 97, 192)}, inner = rgb(110, 176, 255)},
	Epic = {colors = {rgb(253, 81, 253), rgb(143, 0, 189)}, inner = rgb(255, 160, 255)},
	Legendary = {colors = {rgb(255, 238, 5), rgb(189, 142, 1)}, inner = rgb(255, 248, 140)},
	Mythic = {colors = {rgb(126, 2, 162), rgb(97, 0, 124)}, inner = rgb(176, 90, 210)},
}

function Kit.mk(class, props, parent)
	local o = Instance.new(class)
	for k, v in props do o[k] = v end
	o.Parent = parent
	return o
end
local mk = Kit.mk

function Kit.seq(colors)
	local kp = {}
	for i, c in colors do kp[i] = ColorSequenceKeypoint.new((i - 1) / (#colors - 1), c) end
	return ColorSequence.new(kp)
end
function Kit.corner(parent, r) return mk("UICorner", {CornerRadius = UDim.new(0, r or 4)}, parent) end
function Kit.pad(parent, p, right)
	return mk("UIPadding", {PaddingTop = UDim.new(0, p), PaddingBottom = UDim.new(0, p), PaddingLeft = UDim.new(0, p), PaddingRight = UDim.new(0, right or p)}, parent)
end
function Kit.list(parent, dir, gap, props)
	local l = mk("UIListLayout", {FillDirection = dir, Padding = UDim.new(0, gap), SortOrder = Enum.SortOrder.LayoutOrder}, parent)
	if props then for k, v in props do l[k] = v end end
	return l
end
function Kit.fill(obj) mk("UIFlexItem", {FlexMode = Enum.UIFlexMode.Fill}, obj) return obj end
function Kit.box(parent, name, size, order) return mk("Frame", {Name = name, BackgroundTransparency = 1, Size = size, LayoutOrder = order or 0}, parent) end

-- Root frame per UI Rules: Offset size + tagged ResponsiveViewportScale.
-- 0.35 / 1 are placeholders: the owner tunes MinScale / MaxScale per root. Keep the design height near 600.
function Kit.root(parent, name, size, minScale, maxScale)
	local root = mk("Frame", {Name = name, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = size, BackgroundTransparency = 1}, parent)
	local sc = mk("UIScale", {Name = "ResponsiveViewportScale"}, root)
	sc:SetAttribute("MinScale", minScale or 0.35); sc:SetAttribute("MaxScale", maxScale or 1); CS:AddTag(sc, "UIScale")
	return root, sc
end

-- Tags link the structure to the StyleSheet (classic_ui_sheet.luau). Below this line a helper writes layout,
-- content and tags only: a look property written on an instance would beat the style.
local CENTER = Vector2.new(0.5, 0.5)
local SKIN_NAME = {}
for _, set in {Kit.SKIN, Kit.RARITY} do
	for n, o in set do SKIN_NAME[o] = n; SKIN_NAME[o.colors] = n end
end
function Kit.skinTag(name) return "UiSkin" .. (name:gsub("_", "")) end
local function tag(o, ...)
	for _, t in {...} do o:AddTag(t) end
	return o
end
Kit.tag = tag

-- Points a ScreenGui at the design sheet returned by classic_ui_sheet.luau.
function Kit.link(gui, design)
	local link = gui:FindFirstChildOfClass("StyleLink") or mk("StyleLink", {}, gui)
	link.StyleSheet = design
	return link
end

-- Text in the style's font with its stroke (th = stroke thickness 0-5, p = padding px).
-- shadow = true adds a black copy 3px lower (bottom-heavy outline). With shadow the returned label is named
-- "Text" inside the outer label that keeps Name / Size / LayoutOrder.
-- A TextColor3 in props is a content colour and stays on the instance; leave it out for the style's white.
function Kit.label(parent, props, th, p, shadow)
	local t = mk("TextLabel", {Text = "", ZIndex = 6}, parent)
	for k, v in props do t[k] = v end
	tag(t, "UiText", "UiStroke" .. (th or 3))
	Kit.pad(t, p or 4)
	if shadow then
		local s = t:Clone()
		s.RichText = false; s.Text = (t.Text:gsub("<[^>]+>", "")); s:AddTag("UiTextShadow"); s.Parent = parent
		t:FindFirstChildOfClass("UIPadding"):Destroy()
		-- the inner label fills the shadow label: placement props (AnchorPoint, Position, Size, LayoutOrder) stay on the outer one
		t.Name = "Text"; t.AnchorPoint = Vector2.zero; t.Size = UDim2.fromScale(1, 1); t.Position = UDim2.fromOffset(0, -3); t.LayoutOrder = 0; t.Parent = s
	end
	return t
end

-- A surface: the frame plus the two decor layers a rule cannot create (texture, inner border).
-- o = an entry of Kit.SKIN / Kit.RARITY (or its colors table). New colours are added there, so the sheet gets rules.
-- opts = {noOuter?, noInner?}
function Kit.skin(f, o, opts)
	local name = assert(SKIN_NAME[o], "Kit.skin: use an entry of Kit.SKIN / Kit.RARITY; add new colours there")
	tag(f, "UiSkin", Kit.skinTag(name))
	if opts and opts.noOuter then f:AddTag("UiNoOuter") end
	if opts and opts.noInner then f:AddTag("UiNoInner") end
	tag(mk("ImageLabel", {Name = "Texture", Size = UDim2.fromScale(1, 1), ZIndex = 1}, f), "UiTex")
	tag(mk("Frame", {Name = "InnerBorder", AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -4, 1, -4), ZIndex = 3}, f), "UiInner")
	return f
end

-- Skinned frame + transparent "Content" child. Decor (rays, gloss) goes on the panel, layout and padding on Content.
function Kit.panel(parent, name, size, order, o)
	local f = Kit.skin(mk("Frame", {Name = name, Size = size, LayoutOrder = order or 0}, parent), o)
	local content = mk("Frame", {Name = "Content", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 5}, f)
	return f, content
end

-- Slot frame (Size, LayoutOrder) holding "Btn" with a "Label" child, per UI Rules.
-- textPad: label padding in px (default 7). Use 3-4 on buttons under ~36 px tall, or the text gets tiny.
function Kit.button(parent, name, size, order, o, text, textPad)
	local slot = Kit.box(parent, name, size, order)
	local btn = Kit.skin(tag(mk("TextButton", {Name = "Btn", AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Text = "", ZIndex = 3}, slot), "UiBtn"), o)
	if text then Kit.label(btn, {Name = "Label", Size = UDim2.fromScale(1, 1), Text = text}, (textPad and textPad < 5) and 2 or 3, textPad or 7) end
	return slot, btn
end

-- Item icon centred in its area (square, Fit). o = {tint?, scale?, silhouette?}
-- silhouette = an undiscovered item: the same image in black at 0.4 transparency, so it reads as a darker shade of the cell.
function Kit.icon(area, image, o)
	o = o or {}
	local icon = tag(mk("ImageLabel", {Name = "Icon", Image = image, AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(o.scale or 1, o.scale or 1), ZIndex = 6}, area), "UiIcon")
	if o.silhouette then icon:AddTag("UiSilhouette") elseif o.tint then icon.ImageColor3 = o.tint end
	mk("UIAspectRatioConstraint", {AspectRatio = 1}, icon)
	return icon
end

-- Spotlight behind an item: white sunburst + soft glow, clipped by the panel. image / tr / glowTr override the style's.
function Kit.rays(panel, pos, size, image, tr, glowTr)
	local r = tag(mk("ImageLabel", {Name = "Rays", AnchorPoint = CENTER, Position = pos, Size = UDim2.fromOffset(size, size), ZIndex = 2}, panel), "UiRays")
	if image then r.Image = image end
	if tr then r.ImageTransparency = tr end
	local g = tag(mk("ImageLabel", {Name = "Glow", AnchorPoint = CENTER, Position = pos, Size = UDim2.fromOffset(size * 0.6, size * 0.6), ZIndex = 2}, panel), "UiRaysGlow")
	if glowTr then g.ImageTransparency = glowTr end
end

-- Gloss: a square frame the sheet turns into crisp 45-degree bands (gradient transparency ramp).
function Kit.gloss(panel, xScale, size)
	return tag(mk("Frame", {Name = "Gloss", AnchorPoint = CENTER, Position = UDim2.fromScale(xScale, 0.5), Size = UDim2.fromOffset(size, size), ZIndex = 2}, panel), "UiGloss")
end

-- Image gloss (bands that fade out), flipped by the sheet so the bands lean "/".
function Kit.glossImage(panel, xScale, height)
	return tag(mk("ImageLabel", {Name = "GlossImage", AnchorPoint = CENTER, Position = UDim2.fromScale(xScale, 0.5), Size = UDim2.fromOffset(height * 550 / 310, height), ZIndex = 2}, panel), "UiGlossImage")
end

-- "-- TITLE --" with a two-colour text gradient (content colours, so the gradient is a real instance).
function Kit.sectionTitle(parent, name, text, order, c1, c2)
	local t = Kit.label(parent, {Name = name, Size = UDim2.new(1, 0, 0, 42), Text = text, LayoutOrder = order}, 3, 4)
	mk("UIGradient", {Color = Kit.seq({c1, c2}), Rotation = 90}, t)
	return t
end

-- Tilted ribbon that overflows a card: parent it to the card's unclipped slot, not the card.
function Kit.ribbon(slot, text, o)
	local rib = Kit.skin(mk("Frame", {Name = "Ribbon", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 10, 0, -10), Size = UDim2.fromOffset(170, 36), Rotation = 10, ZIndex = 20}, slot), o or Kit.SKIN.GOLD)
	Kit.label(rib, {Name = "Label", Size = UDim2.fromScale(1, 1), Text = text, TextColor3 = rgb(40, 30, 0), ZIndex = 21}, 0, 5)
	return rib
end

-- Progress bar: track (dark by default) + green fill + centred text. alpha = 0..1.
-- fill: skin of the fill (default GREEN), a Kit.SKIN entry or its colors table, e.g. Kit.SKIN.BLUE for a stat bar.
function Kit.progress(parent, name, size, order, alpha, text, trackSkin, fill)
	local bar = Kit.skin(mk("Frame", {Name = name, Size = size, LayoutOrder = order or 0}, parent), trackSkin or Kit.SKIN.TRACK)
	Kit.skin(mk("Frame", {Name = "Fill", Size = UDim2.fromScale(alpha, 1), ZIndex = 2}, bar), fill or Kit.SKIN.GREEN, {noOuter = true, noInner = true}).Texture.ZIndex = 2
	Kit.label(bar, {Name = "Label", Size = UDim2.fromScale(1, 1), Text = text}, 3, 5)
	return bar
end

-- HUD root: a locator pinned to one screen spot (UI Rules "locator containers"). anchor matches the spot,
-- position carries the edge margin in Offset, e.g. left-middle = Vector2.new(0, 0.5), UDim2.new(0, 12, 0.5, 0).
function Kit.hudRoot(parent, name, size, anchor, position)
	local root, sc = Kit.root(parent, name, size)
	root.AnchorPoint = anchor; root.Position = position
	return root, sc
end

-- Two small star glints on opposite corners. Parent = the button's unclipped slot.
function Kit.glints(slot, size)
	for i, pos in {UDim2.new(1, -4, 0, 4), UDim2.new(0, 4, 1, -4)} do
		tag(mk("ImageLabel", {Name = "Glint" .. i, AnchorPoint = CENTER, Position = pos, Size = UDim2.fromOffset(size or 30, size or 30), ZIndex = 12}, slot), "UiGlint")
	end
end

-- Square HUD button: big icon, label across the bottom edge, glints. iconOpts = Kit.icon options + labelHeight?
function Kit.navButton(parent, name, size, order, o, image, text, iconOpts)
	iconOpts = iconOpts or {}
	local lh = iconOpts.labelHeight or 28
	local slot, btn = Kit.button(parent, name, size, order, o, nil)
	local area = mk("Frame", {Name = "IconArea", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 4), Size = UDim2.new(1, -8, 1, -(lh - 4)), ZIndex = 5}, btn)
	Kit.icon(area, image, iconOpts)
	Kit.label(btn, {Name = "Label", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -3), Size = UDim2.new(1, -4, 0, lh), Text = text, ZIndex = 7}, 3, 2)
	Kit.glints(slot, math.clamp(math.floor(lh * 1.1), 18, 32))
	return slot, btn
end

-- Announcement / toast line: dark band that fades out at both ends, stroked text on top. color = content colour.
function Kit.toast(parent, name, size, order, text, color)
	local f = tag(mk("Frame", {Name = name, Size = size, LayoutOrder = order or 0}, parent), "UiToast")
	Kit.label(f, {Name = "Label", Size = UDim2.fromScale(1, 1), Text = text, TextColor3 = color}, 3, 4)
	return f
end

-- Window = header (title + close + gloss) over a body. Returns window, header, body.
-- o = {title, header? (skin), body? (skin), headerHeight?, titleInset?, noClose?, seeThrough? (no dark frame behind: for popups over the world)}
-- Also returns the header's "Right" box as a 4th value.
function Kit.window(parent, name, size, order, o)
	local S, h = Kit.SKIN, o.headerHeight or 76
	local win = mk("Frame", {Name = name, Size = size, LayoutOrder = order or 0}, parent)
	if o.seeThrough then
		tag(win, "UiWindowClear"); Kit.pad(win, 3); Kit.list(win, Enum.FillDirection.Vertical, 6)
	else
		tag(win, "UiWindow"); Kit.pad(win, 5); Kit.list(win, Enum.FillDirection.Vertical, 5)
	end
	local header, hc = Kit.panel(win, "Header", UDim2.new(1, 0, 0, h), 100, o.header or S.HEADER)
	tag(mk("ImageLabel", {Name = "Glow", ImageTransparency = 0.6, AnchorPoint = CENTER, Position = UDim2.fromScale(0.12, 0.5), Size = UDim2.fromOffset(420, 200), ZIndex = 2}, header), "UiRaysGlow")
	Kit.gloss(header, 0.5, h * 5); Kit.gloss(header, 0.82, h * 4)
	local hp = Kit.pad(hc, 8, 10); Kit.list(hc, Enum.FillDirection.Horizontal, 8, {VerticalAlignment = Enum.VerticalAlignment.Center})
	if o.titleInset then hp.PaddingLeft = UDim.new(0, o.titleInset) end -- room for an icon that overlaps the header's left end
	local title = Kit.label(hc, {Name = "Title", Size = UDim2.new(0, 10, 1, 0), Text = o.title or name, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 100}, 4, 4, true)
	Kit.fill(title.Parent) -- with a shadow the outer label holds the layout slot
	-- "Right" holds the close button; add more header buttons to it with LayoutOrder below 900
	local right = mk("Frame", {Name = "Right", BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), LayoutOrder = 200}, hc)
	Kit.list(right, Enum.FillDirection.Horizontal, 8, {VerticalAlignment = Enum.VerticalAlignment.Center})
	if not o.noClose then Kit.button(right, "Close", UDim2.fromOffset(h - 16, h - 16), 900, S.RED, "X") end
	local body = Kit.fill(Kit.skin(mk("Frame", {Name = "Body", Size = UDim2.new(1, 0, 0, 100), LayoutOrder = 200}, win), o.body or S.BODY))
	return win, header, body, right
end

-- Text input: dark inset box with a TextBox in the style's font.
function Kit.input(parent, name, size, order, placeholder)
	local box = Kit.skin(mk("Frame", {Name = name, Size = size, LayoutOrder = order or 0}, parent), Kit.SKIN.TRACK)
	local tb = tag(mk("TextBox", {Name = "Input", Size = UDim2.fromScale(1, 1), Text = "", PlaceholderText = placeholder or "", TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, ZIndex = 6}, box), "UiInput")
	mk("UIPadding", {PaddingTop = UDim.new(0, 9), PaddingBottom = UDim.new(0, 9), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14)}, tb)
	return box, tb
end

-- Round portrait (player headshot or any image) with a dark ring. online = true adds the green dot.
function Kit.avatar(parent, name, sizePx, order, image, online)
	local slot = Kit.box(parent, name, UDim2.fromOffset(sizePx, sizePx), order)
	local img = tag(mk("ImageLabel", {Name = "Image", Size = UDim2.fromScale(1, 1), Image = image, ZIndex = 5}, slot), "UiAvatar")
	if online then
		tag(mk("Frame", {Name = "Online", AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1, 1), Size = UDim2.fromScale(0.28, 0.28), ZIndex = 7}, slot), "UiOnline")
	end
	return slot, img
end
function Kit.headshot(userId) return ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(userId) end

-- Star rating: `filled` gold stars out of `total`, the rest dark.
function Kit.stars(parent, name, sizePx, order, filled, total, image)
	local row = Kit.box(parent, name, UDim2.fromOffset(sizePx * total, sizePx), order)
	Kit.list(row, Enum.FillDirection.Horizontal, 0)
	for i = 1, total do
		tag(mk("ImageLabel", {Name = "Star" .. i, Size = UDim2.fromOffset(sizePx, sizePx), Image = image, LayoutOrder = i, ZIndex = 6}, row), "UiStar", (i <= filled) and "UiStarOn" or "UiStarOff")
	end
	return row
end

-- Dim an inactive tab / button.
function Kit.dim(btn)
	return tag(mk("Frame", {Name = "Dim", Size = UDim2.fromScale(1, 1), ZIndex = 8}, btn), "UiDim")
end

return Kit
```

## Sheet (the look)
One rule set for every screen of the style. Per skin it writes the gradient, outer and inner border colours, the
corner radius if the skin has its own, and the dark-surface texture; the rest are shared rules per tag.

File: `classic_ui_sheet.luau`
```lua
-- Classic Stud UI: the look, as StyleSheets (edit-time builder; the sheets are instances that stay in the place).
-- Builds ReplicatedStorage.UIStyles.ClassicStud = {Tokens, Design} and returns design, ruleCount, selectorErrors.
-- Run it again after changing Kit.SKIN or a rule: existing sheets are refilled, so StyleLinks keep pointing at them.
-- Link a ScreenGui with Kit.link(gui, design). Tags come from classic_ui_kit.luau.
return function(Kit, parent)
	local rgb, WHITE, BLACK = Color3.fromRGB, Color3.new(1, 1, 1), Color3.new(0, 0, 0)
	local IMG, Border, Round = Kit.IMG, Enum.ApplyStrokeMode.Border, Enum.LineJoinMode.Round
	local K = NumberSequenceKeypoint.new
	if not parent then
		local RS = game:GetService("ReplicatedStorage")
		parent = RS:FindFirstChild("UIStyles") or Kit.mk("Folder", {Name = "UIStyles"}, RS)
	end
	local folder = parent:FindFirstChild("ClassicStud") or Kit.mk("Folder", {Name = "ClassicStud"}, parent)
	local function sheet(name)
		local s = folder:FindFirstChild(name) or Kit.mk("StyleSheet", {Name = name}, folder)
		s:ClearAllChildren()
		for k in s:GetAttributes() do s:SetAttribute(k, nil) end
		return s
	end

	-- tokens: the values most likely to be tuned by hand (Style Editor)
	local tokens = sheet("Tokens")
	for k, v in {Ink = Kit.INK, Font = Kit.FONT, TextColor = WHITE, Radius = UDim.new(0, 4), WindowRadius = UDim.new(0, 6)} do tokens:SetAttribute(k, v) end
	local design = sheet("Design")
	Kit.mk("StyleDerive", {Name = "Tokens", StyleSheet = tokens}, design)

	local rules = {}
	local function rule(sel, props, prio)
		local r = Instance.new("StyleRule"); r.Name = sel; r.Selector = sel; r.Priority = prio or 0
		r:SetProperties(props); r.Parent = design
		table.insert(rules, r)
		return r
	end

	-- surfaces: hue-shift gradient + stud texture + inner tint border + dark outer border
	rule(".UiSkin", {BackgroundColor3 = WHITE, BorderSizePixel = 0, ClipsDescendants = true})
	rule(".UiSkin::UICorner", {CornerRadius = "$Radius"})
	rule(".UiSkin::UIStroke", {Thickness = 3, Color = "$Ink", ApplyStrokeMode = Border, LineJoinMode = Round})
	rule(".UiSkin::UIGradient", {Rotation = 90})
	rule(".UiNoOuter::UIStroke", {Enabled = false}, 20)
	rule(".UiTex", {BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Tile, Image = IMG.studOverlay, TileSize = UDim2.fromOffset(104, 104), ImageTransparency = 0.55})
	rule(".UiTex::UICorner", {CornerRadius = "$Radius"})
	rule(".UiInner", {BackgroundTransparency = 1})
	rule(".UiInner::UICorner", {CornerRadius = UDim.new(0, 2)})
	rule(".UiInner::UIStroke", {Thickness = 2, ApplyStrokeMode = Border, LineJoinMode = Round})
	rule(".UiNoInner > .UiInner", {Visible = false}, 20)
	rule(".UiSelected > .UiInner::UIStroke", {Color = rgb(255, 214, 40)}, 15) -- selected row / cell: gold inner border
	rule(".UiSelected::UIStroke", {Color = WHITE, Thickness = 6}, 15) -- ... and a thick white outline (reads on every rarity colour)
	-- the motion prep tool adds a "MotionShade" frame on buttons; it follows the button's corner
	rule(".UiBtn > #MotionShade::UICorner", {CornerRadius = "$Radius"})
	for _, set in {Kit.SKIN, Kit.RARITY} do
		for name, o in set do
			local t, seq, rot = "." .. Kit.skinTag(name), Kit.seq(o.colors), o.rot or 90
			rule(t .. "::UIGradient", {Color = seq, Rotation = rot}, 10)
			if o.outer then rule(t .. "::UIStroke", {Color = o.outer}, 10) end
			if o.radius then
				local r = {CornerRadius = UDim.new(0, o.radius)}
				rule(t .. "::UICorner", r, 10); rule(t .. " > .UiTex::UICorner", r, 10); rule(t .. " > #MotionShade::UICorner", r, 10)
				-- the inner border sits 2 px inside: its corner follows the skin, or its square corners poke out
				rule(t .. " > .UiInner::UICorner", {CornerRadius = UDim.new(0, math.max(o.radius - 2, 2))}, 10)
			end
			if o.inner then rule(t .. " > .UiInner::UIStroke", {Color = o.inner}, 10) else rule(t .. " > .UiInner", {Visible = false}, 10) end
			if o.dark then
				-- multiply: white-base texture tinted by the same gradient; a see-through dark skin keeps only the texture
				rule(t .. " > .UiTex", {Image = IMG.inlet, TileSize = UDim2.fromOffset(22, 22), ImageTransparency = o.alpha or 0}, 10)
				rule(t .. " > .UiTex::UIGradient", {Color = seq, Rotation = rot}, 10)
				if o.alpha then rule(t, {BackgroundTransparency = 1}, 10) end
			elseif o.alpha then
				rule(t, {BackgroundTransparency = o.alpha}, 10)
			end
		end
	end

	-- text: white, heavy, black stroke
	rule(".UiText", {BackgroundTransparency = 1, FontFace = "$Font", TextColor3 = "$TextColor", TextScaled = true})
	rule(".UiText::UIStroke", {Thickness = 3, Color = BLACK, LineJoinMode = Round})
	for th = 1, 5 do rule(".UiStroke" .. th .. "::UIStroke", {Thickness = th}, 10) end
	rule(".UiStroke0::UIStroke", {Enabled = false}, 20)
	rule(".UiTextShadow", {TextColor3 = BLACK}, 10)
	rule(".UiInput", {BackgroundTransparency = 1, FontFace = "$Font", TextColor3 = "$TextColor", TextScaled = true, PlaceholderColor3 = rgb(150, 146, 170)})
	rule(".UiInput::UIStroke", {Thickness = 2, Color = BLACK, LineJoinMode = Round})

	-- buttons and containers
	rule(".UiBtn", {AutoButtonColor = false})
	rule(".UiWindow", {BackgroundColor3 = "$Ink", BorderSizePixel = 0})
	rule(".UiWindow::UICorner", {CornerRadius = "$WindowRadius"})
	rule(".UiWindow::UIStroke", {Thickness = 3, Color = "$Ink", LineJoinMode = Round})
	rule(".UiWindowClear", {BackgroundTransparency = 1})
	rule(".UiScroll", {BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 8, ScrollBarImageColor3 = WHITE})
	rule(".UiToast", {BackgroundColor3 = BLACK, BorderSizePixel = 0})
	rule(".UiToast::UIGradient", {Transparency = NumberSequence.new({K(0, 1), K(0.2, 0.6), K(0.8, 0.6), K(1, 1)})})
	rule(".UiDim", {BackgroundColor3 = BLACK, BackgroundTransparency = 0.5, BorderSizePixel = 0})

	-- decor and images
	rule(".UiGloss", {BackgroundColor3 = WHITE, BorderSizePixel = 0})
	rule(".UiGloss::UIGradient", {Rotation = 45, Transparency = NumberSequence.new({K(0, 1), K(0.397, 1), K(0.403, 0.62), K(0.497, 0.62), K(0.503, 1), K(0.557, 1), K(0.563, 0.74), K(0.597, 0.74), K(0.603, 1), K(1, 1)})})
	rule(".UiGlossImage", {BackgroundTransparency = 1, Image = IMG.glossBands, ScaleType = Enum.ScaleType.Fit, ImageRectOffset = Vector2.new(550, 0), ImageRectSize = Vector2.new(-550, 310), ImageTransparency = 0.25})
	rule(".UiRays", {BackgroundTransparency = 1, Image = IMG.sunburstBroad, ImageTransparency = 0.7})
	rule(".UiRaysGlow", {BackgroundTransparency = 1, Image = IMG.glow, ImageTransparency = 0.55})
	rule(".UiGlint", {BackgroundTransparency = 1, Image = IMG.starGlow})
	rule(".UiIcon", {BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit})
	rule(".UiSilhouette", {ImageColor3 = BLACK, ImageTransparency = 0.4}, 10)
	rule(".UiStar", {BackgroundTransparency = 1})
	rule(".UiStarOn", {ImageColor3 = rgb(255, 214, 40)}, 10)
	rule(".UiStarOff", {ImageColor3 = rgb(40, 34, 30)}, 10)
	rule(".UiAvatar", {BackgroundColor3 = rgb(40, 36, 52), BorderSizePixel = 0})
	rule(".UiAvatar::UICorner", {CornerRadius = UDim.new(1, 0)})
	rule(".UiAvatar::UIStroke", {Thickness = 3, Color = "$Ink", ApplyStrokeMode = Border})
	rule(".UiOnline", {BackgroundColor3 = rgb(69, 243, 0), BorderSizePixel = 0})
	rule(".UiOnline::UICorner", {CornerRadius = UDim.new(1, 0)})
	rule(".UiOnline::UIStroke", {Thickness = 2, Color = "$Ink"})

	local errors = {}
	for _, r in rules do if r.SelectorError ~= "" then table.insert(errors, r.Selector .. ": " .. r.SelectorError) end end
	return design, #rules, errors
end
```

## Worked example: Shop window
File: `classic_ui_sample.luau`
```lua
-- Worked example: a Shop window built with the kit. Returns the root frame.
local function buildShop(Kit, parent)
	local mk, S, IMG = Kit.mk, Kit.SKIN, Kit.IMG
	local V, H = Enum.FillDirection.Vertical, Enum.FillDirection.Horizontal
	local rgb = Color3.fromRGB
	-- item icons: NOT RUNNABLE AS IS: put your own uploaded image ids here (ids are per creator)
	local ICON = {
		JetEngine = "rbxassetid://<your asset id>", AlarmClock = "rbxassetid://<your asset id>", EScooter = "rbxassetid://<your asset id>",
		StarLarge = "rbxassetid://<your asset id>", -- cast item: white, tint with ImageColor3
		UncommonCrate = "rbxassetid://<your asset id>", RareCrate = "rbxassetid://<your asset id>",
		LegendaryCrate = "rbxassetid://<your asset id>", DivineCrate = "rbxassetid://<your asset id>",
	}

	local root = Kit.root(parent, "Shop", UDim2.fromOffset(1070, 600))
	Kit.pad(root, 4); Kit.list(root, H, 10)

	-- window = dark frame holding header + body
	local win = Kit.tag(mk("Frame", {Name = "Window", Size = UDim2.new(0, 900, 1, 0), LayoutOrder = 100}, root), "UiWindow")
	Kit.pad(win, 5); Kit.list(win, V, 5)

	-- side tabs sit outside the window
	local tabs = Kit.fill(Kit.box(root, "SideTabs", UDim2.new(0, 10, 1, 0), 200))
	mk("UIPadding", {PaddingTop = UDim.new(0, 90), PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 3)}, tabs); Kit.list(tabs, V, 8)
	Kit.button(tabs, "World", UDim2.new(1, 0, 0, 58), 100, S.BLUE, "World")
	local _, off = Kit.button(tabs, "Limited", UDim2.new(1, 0, 0, 58), 200, S.GOLD, "Limited")
	Kit.dim(off)

	-- header: title left, close right, gloss
	local header, hc = Kit.panel(win, "Header", UDim2.new(1, 0, 0, 76), 100, S.HEADER)
	Kit.tag(mk("ImageLabel", {Name = "Glow", ImageTransparency = 0.6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.12, 0.5), Size = UDim2.fromOffset(420, 200), ZIndex = 2}, header), "UiRaysGlow")
	Kit.gloss(header, 0.5, 380); Kit.gloss(header, 0.82, 300)
	Kit.pad(hc, 8, 10); Kit.list(hc, H, 8, {HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween, VerticalAlignment = Enum.VerticalAlignment.Center})
	Kit.label(hc, {Name = "Title", Size = UDim2.new(0, 260, 1, 0), Text = "Shop", TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 100}, 4, 4, true)
	Kit.button(hc, "Close", UDim2.fromOffset(60, 60), 200, S.RED, "X")

	-- body: dark textured panel with a scrolling content list
	local body = Kit.fill(Kit.skin(mk("Frame", {Name = "Body", Size = UDim2.new(1, 0, 0, 100), LayoutOrder = 200}, win), S.BODY))
	local sf = Kit.tag(mk("ScrollingFrame", {Name = "Content", Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 5}, body), "UiScroll")
	Kit.pad(sf, 12, 18); Kit.list(sf, V, 10)

	Kit.sectionTitle(sf, "FeaturedTitle", "-- FEATURED --", 100, rgb(255, 236, 80), rgb(255, 196, 30))

	-- featured banner: tag + headline + timer, big numbers, old price + buy
	local feat, fc = Kit.panel(sf, "Featured", UDim2.new(1, 0, 0, 180), 200, S.BLUE)
	Kit.rays(feat, UDim2.fromScale(0.4, 0.62), 640, IMG.sunburstSoft)
	Kit.pad(fc, 10); Kit.list(fc, V, 2)
	local top = Kit.box(fc, "Top", UDim2.new(1, 0, 0, 40), 100); Kit.list(top, H, 8, {VerticalAlignment = Enum.VerticalAlignment.Center})
	local tag = Kit.skin(mk("Frame", {Name = "NewTag", Size = UDim2.fromOffset(96, 34), LayoutOrder = 100}, top), S.RAINBOW)
	Kit.label(tag, {Name = "Label", Size = UDim2.fromScale(1, 1), Text = "New!"}, 2, 4)
	Kit.fill(Kit.label(top, {Name = "Title", Size = UDim2.new(0, 10, 1, 0), RichText = true, Text = '<font color="#83FF08">DOUBLE</font> Your SPEED', LayoutOrder = 200}, 3, 2))
	Kit.label(top, {Name = "Timer", Size = UDim2.new(0, 150, 0, 30), Text = "11d 01h 30m", TextXAlignment = Enum.TextXAlignment.Right, LayoutOrder = 300}, 2, 2)
	local row = Kit.fill(Kit.box(fc, "Row", UDim2.new(1, 0, 0, 50), 200)); Kit.list(row, H, 10, {VerticalAlignment = Enum.VerticalAlignment.Bottom})
	Kit.icon(Kit.box(row, "ItemArt", UDim2.new(0, 130, 1, 0), 50), ICON.JetEngine, {scale = 1.15})
	local bigBox = Kit.fill(Kit.box(row, "BigBox", UDim2.new(0, 10, 1, 0), 100))
	Kit.label(bigBox, {Name = "Big", Size = UDim2.fromScale(1, 1), RichText = true, Text = 'x16 <font color="#FFD21E">x32</font>'}, 4, 2, true)
	local buy = Kit.box(row, "BuyColumn", UDim2.new(0, 200, 1, 0), 200); Kit.list(buy, V, 0, {VerticalAlignment = Enum.VerticalAlignment.Bottom})
	Kit.label(buy, {Name = "OldPrice", Size = UDim2.new(1, 0, 0, 30), RichText = true, Text = "<s>" .. Kit.ROBUX .. " 128</s>", TextColor3 = rgb(255, 60, 60), LayoutOrder = 100}, 2, 2)
	Kit.button(buy, "Buy", UDim2.new(1, 0, 0, 62), 200, S.GREEN, Kit.ROBUX .. " 64")

	Kit.sectionTitle(sf, "PassesTitle", "-- PASSES --", 300, rgb(255, 120, 250), rgb(190, 90, 255))

	-- item cards: unclipped slot -> clipped card (+ optional ribbon on the slot)
	local cards = Kit.box(sf, "Passes", UDim2.new(1, 0, 0, 240), 400); Kit.list(cards, H, 10)
	local defs = {
		{"Growth", S.RAINBOW, "x2 Growth", "374", ICON.AlarmClock, nil},
		{"Stars", S.PURPLE, "1 STAR", "320", ICON.StarLarge, rgb(255, 214, 40)},
		{"Speed", S.BLUE, "+1M Speed", "200", ICON.EScooter, nil, "BEST VALUE!"},
	}
	for i, d in defs do
		local slot = Kit.fill(Kit.box(cards, d[1], UDim2.new(0, 0, 1, 0), i * 100))
		local card, cc = Kit.panel(slot, "Card", UDim2.fromScale(1, 1), 0, d[2])
		Kit.rays(card, UDim2.fromScale(0.5, 0.38), 420)
		Kit.pad(cc, 9); Kit.list(cc, V, 4)
		local area = Kit.fill(Kit.box(cc, "IconArea", UDim2.new(1, 0, 0, 40), 100))
		Kit.icon(area, d[5], {tint = d[6], scale = 1.05})
		mk("ImageLabel", {Name = "Sparkle", BackgroundTransparency = 1, Image = IMG.starGlow, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.32, 0.3), Size = UDim2.fromOffset(62, 62), ZIndex = 7}, area)
		Kit.label(cc, {Name = "ItemName", Size = UDim2.new(1, 0, 0, 36), Text = d[3], LayoutOrder = 200}, 3, 3)
		local brow = Kit.box(cc, "Buttons", UDim2.new(1, 0, 0, 54), 300); Kit.pad(brow, 3); Kit.list(brow, H, 8)
		local _, gbtn = Kit.button(brow, "Gift", UDim2.new(0, 48, 1, 0), 100, S.GIFT, nil)
		Kit.icon(gbtn, Kit.ICON.gift, {scale = 0.8})
		Kit.fill((Kit.button(brow, "Buy", UDim2.new(0, 10, 1, 0), 200, S.GREEN, Kit.ROBUX .. " " .. d[4])))
		if d[7] then Kit.ribbon(slot, d[7]) end
	end

	Kit.sectionTitle(sf, "RewardsTitle", "-- DAILY REWARDS --", 500, rgb(120, 235, 255), rgb(60, 160, 255))
	Kit.progress(sf, "Progress", UDim2.new(1, 0, 0, 44), 600, 3 / 8, "3/8")

	-- reward cards: Claim (green) / Locked (silver)
	local rewards = Kit.box(sf, "Rewards", UDim2.new(1, 0, 0, 210), 700); Kit.list(rewards, H, 10)
	local days = {{"Day 1", "Uncommon Crate", "Claim", S.GREEN, ICON.UncommonCrate}, {"Day 2", "Rare Crate", "Locked", S.LOCKED, ICON.RareCrate}, {"Day 3", "Legendary Crate", "Locked", S.LOCKED, ICON.LegendaryCrate}, {"Day 4", "Divine Crate", "Locked", S.LOCKED, ICON.DivineCrate}}
	for i, d in days do
		local card, cc = Kit.panel(rewards, "Day" .. i, UDim2.new(0, 0, 1, 0), i * 100, S.PINK)
		Kit.fill(card); Kit.pad(cc, 8); Kit.list(cc, V, 2)
		Kit.label(cc, {Name = "Day", Size = UDim2.new(1, 0, 0, 34), Text = d[1], LayoutOrder = 100}, 3, 3)
		local area = Kit.fill(Kit.box(cc, "IconArea", UDim2.new(1, 0, 0, 30), 200))
		Kit.icon(area, d[5], {scale = 1.1})
		Kit.label(cc, {Name = "Reward", Size = UDim2.new(1, 0, 0, 28), Text = d[2], TextColor3 = rgb(110, 255, 110), LayoutOrder = 300}, 2, 3)
		local bslot = Kit.box(cc, "ButtonRow", UDim2.new(1, 0, 0, 52), 400); Kit.pad(bslot, 3)
		Kit.button(bslot, "Action", UDim2.fromScale(1, 1), 0, d[4], d[3])
	end
	return root
end
return buildShop
```

## Worked example: HUD and popup
Top tabs + announcement, left promo card + quest list, right timed offers + toggle, bottom currency / navigation / boosts,
and a see-through centre popup (ref 17). Each block is its own root made with `Kit.hudRoot`.

File: `classic_ui_hud.luau`
```lua
-- Worked example: a HUD (top / left / right / bottom locators) plus a centre popup, built with the kit.
-- Every block is its own root: Offset size, tagged ResponsiveViewportScale, pinned by AnchorPoint + Offset margin.
local function buildHud(Kit, gui)
	local mk, S, IMG = Kit.mk, Kit.SKIN, Kit.IMG
	local V, H = Enum.FillDirection.Vertical, Enum.FillDirection.Horizontal
	local rgb = Color3.fromRGB
	local LEFT, RIGHT, CENTER = Enum.TextXAlignment.Left, Enum.TextXAlignment.Right, Enum.HorizontalAlignment.Center
	local M = 12 -- screen-edge margin, Offset
	-- item icons: NOT RUNNABLE AS IS: put your own uploaded image ids here (ids are per creator). Function icons come from Kit.ICON.
	local ICON = {
		Crown = "rbxassetid://<your asset id>",
		Uncommon = "rbxassetid://<your asset id>", Rare = "rbxassetid://<your asset id>", Epic = "rbxassetid://<your asset id>",
		Legendary = "rbxassetid://<your asset id>", Mythic = "rbxassetid://<your asset id>", Divine = "rbxassetid://<your asset id>",
	}
	local GOLD_TINT = rgb(255, 214, 40)

	-- TOP CENTRE: two tabs + announcement line
	local top = Kit.hudRoot(gui, "Top", UDim2.fromOffset(900, 106), Vector2.new(0.5, 0), UDim2.new(0.5, 0, 0, M))
	Kit.list(top, V, 8, {HorizontalAlignment = CENTER})
	local tabs = Kit.box(top, "Tabs", UDim2.fromOffset(440, 60), 100); Kit.list(tabs, H, 12)
	for i, d in {{"Shop", S.ORANGE}, {"Plot", S.GREEN}} do
		Kit.glints(Kit.fill(Kit.button(tabs, d[1], UDim2.new(0, 10, 1, 0), i * 100, d[2], d[1])), 24)
	end
	Kit.toast(top, "Announcement", UDim2.new(1, 0, 0, 36), 200, "[From CloudMesh]: Hi everyone!")

	-- LEFT MIDDLE: promo card + quest list (text rows straight on the world, no panel)
	local left = Kit.hudRoot(gui, "Left", UDim2.fromOffset(280, 330), Vector2.new(0, 0.5), UDim2.new(0, M, 0.5, 0))
	Kit.list(left, V, 6)
	local vipSlot = Kit.box(left, "VIP", UDim2.new(1, 0, 0, 92), 100)
	local _, vc = Kit.panel(vipSlot, "Card", UDim2.fromScale(1, 1), 0, S.VIP)
	Kit.pad(vc, 6); Kit.list(vc, H, 4)
	local vipText = Kit.fill(Kit.box(vc, "Text", UDim2.new(0, 10, 1, 0), 100)); Kit.list(vipText, V, 0)
	Kit.label(vipText, {Name = "Title", Size = UDim2.new(1, 0, 0, 30), Text = "VIP", TextColor3 = GOLD_TINT, TextXAlignment = LEFT, LayoutOrder = 100}, 3, 1)
	Kit.label(vipText, {Name = "Desc", Size = UDim2.new(1, 0, 0, 48), Text = "2x Cash\nVIP chat tag\nExtra plot slot", TextXAlignment = LEFT, LayoutOrder = 200}, 2, 1)
	local vipRight = Kit.box(vc, "Right", UDim2.new(0, 96, 1, 0), 200); Kit.list(vipRight, V, 0, {VerticalAlignment = Enum.VerticalAlignment.Bottom})
	Kit.button(vipRight, "Buy", UDim2.new(1, 0, 0, 32), 100, S.GREEN, "Buy", 4)
	-- the crown overflows the card, so it sits on the unclipped slot
	Kit.icon(mk("Frame", {Name = "Crown", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 8, 0, -26), Size = UDim2.fromOffset(92, 92), ZIndex = 10}, vipSlot), ICON.Crown, {tint = GOLD_TINT})

	Kit.label(left, {Name = "QuestsTitle", Size = UDim2.new(1, 0, 0, 34), Text = "Daily Quests", LayoutOrder = 200}, 3, 2)
	for i = 1, 3 do
		local q = Kit.box(left, "Quest" .. i, UDim2.new(1, 0, 0, 56), (2 + i) * 100); Kit.list(q, V, 0)
		local r1 = Kit.box(q, "Head", UDim2.new(1, 0, 0, 28), 100); Kit.list(r1, H, 4)
		Kit.fill(Kit.label(r1, {Name = "Name", Size = UDim2.new(0, 10, 1, 0), Text = "Quest #" .. i, TextColor3 = rgb(255, 220, 40), TextXAlignment = LEFT, LayoutOrder = 100}, 3, 2))
		Kit.label(r1, {Name = "Timer", Size = UDim2.new(0, 86, 1, 0), Text = "00:00:00", TextColor3 = rgb(255, 90, 40), TextXAlignment = RIGHT, LayoutOrder = 200}, 2, 4)
		local r2 = Kit.box(q, "Body", UDim2.new(1, 0, 0, 28), 200); Kit.list(r2, H, 4, {VerticalAlignment = Enum.VerticalAlignment.Center})
		Kit.fill(Kit.label(r2, {Name = "Desc", Size = UDim2.new(0, 10, 1, 0), Text = "Quest description", TextXAlignment = LEFT, LayoutOrder = 100}, 2, 3))
		Kit.button(r2, "See", UDim2.fromOffset(78, 24), 200, S.GREEN, "See", 3)
	end

	-- RIGHT MIDDLE: timed offers + a toggle
	local right = Kit.hudRoot(gui, "Right", UDim2.fromOffset(220, 330), Vector2.new(1, 0.5), UDim2.new(1, -M, 0.5, 0))
	Kit.list(right, V, 6, {HorizontalAlignment = Enum.HorizontalAlignment.Right})
	for i, image in {ICON.Legendary, ICON.Divine} do
		local offer = Kit.box(right, "Offer" .. i, UDim2.fromOffset(120, 130), i * 100); Kit.list(offer, V, 0)
		Kit.label(offer, {Name = "Timer", Size = UDim2.new(1, 0, 0, 28), Text = "29:59", TextColor3 = rgb(255, 120, 30), LayoutOrder = 100}, 3, 2)
		local area = Kit.fill(Kit.box(offer, "IconArea", UDim2.new(1, 0, 0, 20), 200))
		mk("ImageLabel", {Name = "Rays", BackgroundTransparency = 1, Image = IMG.sunburstSoft, ImageTransparency = 0.45, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(150, 150), ZIndex = 2}, area)
		Kit.icon(area, image, {scale = 1.1})
		Kit.label(offer, {Name = "Price", Size = UDim2.new(1, 0, 0, 30), Text = Kit.ROBUX .. " 99", TextColor3 = rgb(110, 255, 60), LayoutOrder = 300}, 3, 2)
	end
	Kit.glints((Kit.button(right, "SlowMode", UDim2.fromOffset(220, 46), 300, S.RED, "Slow Mode: OFF")), 24)

	-- BOTTOM LEFT: currency + boost line
	local bl = Kit.hudRoot(gui, "BottomLeft", UDim2.fromOffset(330, 84), Vector2.new(0, 1), UDim2.new(0, M, 1, -M))
	Kit.list(bl, V, 0)
	Kit.label(bl, {Name = "Cash", Size = UDim2.new(1, 0, 0, 52), Text = "$125,000", TextColor3 = rgb(90, 255, 24), TextXAlignment = LEFT, LayoutOrder = 100}, 4, 2, true)
	Kit.label(bl, {Name = "Boost", Size = UDim2.new(1, 0, 0, 30), Text = "Friend Boost +10%", TextXAlignment = LEFT, LayoutOrder = 200}, 3, 2)

	-- BOTTOM CENTRE: main navigation
	local nav = Kit.hudRoot(gui, "BottomCenter", UDim2.fromOffset(440, 104), Vector2.new(0.5, 1), UDim2.new(0.5, 0, 1, -M))
	Kit.list(nav, H, 8)
	local navDefs = {{"Shop", S.NAV_RED, Kit.ICON.shop, "SHOP"}, {"Rebirth", S.NAV_GOLD, Kit.ICON.rebirth, "REBIRTH"}, {"Index", S.NAV_BLUE, Kit.ICON.index, "INDEX"}, {"Settings", S.NAV_GREY, Kit.ICON.settings, "SETTINGS"}}
	for i, d in navDefs do Kit.navButton(nav, d[1], UDim2.fromOffset(104, 104), i * 100, d[2], d[3], d[4]) end

	-- BOTTOM RIGHT: small boost buttons
	local br = Kit.hudRoot(gui, "BottomRight", UDim2.fromOffset(190, 58), Vector2.new(1, 1), UDim2.new(1, -M, 1, -M))
	Kit.list(br, H, 8)
	for i, d in {{"Vip", S.NAV_GOLD, ICON.Crown, GOLD_TINT}, {"Magnet", S.NAV_RED, Kit.ICON.magnet, nil}, {"Shield", S.NAV_BLUE, Kit.ICON.shield, nil}} do
		Kit.navButton(br, d[1], UDim2.fromOffset(58, 58), i * 100, d[2], d[3], "x2", {tint = d[4], labelHeight = 20})
	end

	-- CENTRE POPUP: see-through body so the world stays visible
	local pop = Kit.root(gui, "Rebirth", UDim2.fromOffset(680, 440))
	local _, _, body = Kit.window(pop, "Window", UDim2.fromScale(1, 1), 0, {title = "REBIRTH", header = S.ORANGE, body = S.POPUP, headerHeight = 70, seeThrough = true})
	local c = mk("Frame", {Name = "Content", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 5}, body)
	Kit.pad(c, 12); Kit.list(c, V, 6, {HorizontalAlignment = CENTER})
	local warn = Kit.panel(c, "Warning", UDim2.new(1, 0, 0, 54), 100, S.WARN)
	Kit.label(warn.Content, {Name = "Label", Size = UDim2.fromScale(1, 1), Text = "Rebirth resets your current progress\n[except products bought with Robux]"}, 2, 6)
	Kit.label(c, {Name = "UnlockTitle", Size = UDim2.new(1, 0, 0, 28), Text = "You will Unlock:", LayoutOrder = 200}, 3, 2)
	local unlocks = Kit.box(c, "Unlocks", UDim2.new(1, 0, 0, 100), 300); Kit.list(unlocks, H, 10, {HorizontalAlignment = CENTER})
	for i, key in {"Uncommon", "Rare", "Epic", "Legendary", "Mythic"} do
		local item = Kit.box(unlocks, key, UDim2.new(0, 90, 1, 0), i * 100); Kit.list(item, V, 0)
		Kit.label(item, {Name = "Name", Size = UDim2.new(1, 0, 0, 20), Text = "Name", LayoutOrder = 100}, 2, 2)
		local area = Kit.fill(Kit.box(item, "IconArea", UDim2.new(1, 0, 0, 20), 200))
		mk("ImageLabel", {Name = "Rays", BackgroundTransparency = 1, Image = IMG.sunburstSoft, ImageTransparency = 0.6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(110, 110), ZIndex = 2}, area)
		Kit.icon(area, ICON[key])
		Kit.label(item, {Name = "Rarity", Size = UDim2.new(1, 0, 0, 20), Text = key, TextColor3 = Kit.RARITY[key] and Kit.RARITY[key].colors[1] or rgb(255, 255, 255), LayoutOrder = 300}, 2, 2)
	end
	Kit.label(c, {Name = "RequireTitle", Size = UDim2.new(1, 0, 0, 28), Text = "Requirements:", LayoutOrder = 400}, 3, 2)
	Kit.progress(c, "Requirement", UDim2.new(1, 0, 0, 34), 500, 125 / 150, "$125K/150K", S.TRACK_WHITE)
	local actions = Kit.box(c, "Actions", UDim2.new(1, 0, 0, 56), 600); Kit.pad(actions, 3); Kit.list(actions, H, 36, {HorizontalAlignment = CENTER})
	Kit.button(actions, "Skip", UDim2.new(0, 190, 1, 0), 100, S.GIFT, "SKIP")
	Kit.button(actions, "Rebirth", UDim2.new(0, 190, 1, 0), 200, S.GREEN, "REBIRTH")
	return {top, left, right, bl, nav, br, pop}
end
return buildHud
```

## Worked example: Inventory (list screen)
A list-type screen: the grid is filled by game code at runtime, so the builder makes the window, **one hidden
`ItemTemplate`** and the detail panel. Built in the sandbox place as `StarterGui.ClassicListSample` (99 instances;
one cell = 13 instances with its motion parts). Item art is a stand-in.
- The template is a `Kit.button` (slot → `Btn` → content) with a `Kit.RARITY` skin. A hidden child takes no slot
  in the grid, so the template lives inside the `ScrollingFrame` it is cloned into.
- **One template for every rarity**: game code swaps the skin tag on the clone's `Btn` (`UiSkinCommon` →
  `UiSkinEpic`) and the sheet recolours gradient and inner border. Selected cell = tag `UiSelected` on `Btn`.
  Code never writes a colour.
- Grid: `UIGridLayout`, square Offset cells; pick the cell size so the columns fill the width:
  `(width - paddings - (n - 1) * gap) / n` (here 6 columns of 100 in 654 px).
- Run the motion prep **before** hand-over so the template carries `MotionScale` / `MotionShade` and its clones
  react like any other button.
- Checked in Edit (2026-11-26): 17 clones with six rarities by tag swap, one selected, all styled; capture
  matches the look.
- Playtest (2026-11-26, solo, mouse): cells cloned at runtime in PlayerGui are styled; a click moved
  `UiSelected` and the detail panel (name, rarity text, preview skin by tag) followed; a cloned cell went to scale
  1.06 on hover (`UIMotion`); an empty list showed `Empty`. Filling 18 cells took 8 ms.
- `UiSelected` got a thick white outline after this test (owner's pick between two versions): the gold inner
  border alone was hard to see on a bright rarity cell.

Game code for the list (runtime; a sketch of the pattern, names follow the example):
```lua
local function setSkin(obj: GuiObject, skin: string) -- "Epic", "GREEN", ... (the name after UiSkin)
	for _, t in obj:GetTags() do
		if t ~= "UiSkin" and t:sub(1, 6) == "UiSkin" then obj:RemoveTag(t) end
	end
	obj:AddTag("UiSkin" .. skin)
end

local function fill(items, list: ScrollingFrame, empty: GuiObject, onSelect)
	local template = list.ItemTemplate
	template.Visible = false
	for _, c in list:GetChildren() do
		if c:IsA("GuiObject") and c ~= template then c:Destroy() end
	end
	local selected
	for i, item in items do
		local cell = template:Clone()
		cell.Name = item.id
		cell.LayoutOrder = i * 100
		setSkin(cell.Btn, item.rarity)
		cell.Btn.IconArea.Icon.Image = item.image
		cell.Btn.Count.Text = "x" .. item.count
		cell.Btn.Activated:Connect(function()
			if selected then selected:RemoveTag("UiSelected") end
			selected = cell.Btn
			selected:AddTag("UiSelected")
			onSelect(item)
		end)
		cell.Visible = true
		cell.Parent = list
	end
	empty.Visible = #items == 0
end
```

File: `classic_ui_list.luau`
```lua
-- Worked example: an Inventory window, a list-type screen. Returns the root frame.
-- At edit time the grid holds one hidden "ItemTemplate"; game code clones it per item at runtime and sets the
-- cell's rarity and selected state by tags (see "List screens" in the note). Nothing here runs in the game.
local function buildInventory(Kit, parent)
	local mk, S, R = Kit.mk, Kit.SKIN, Kit.RARITY
	local V, H = Enum.FillDirection.Vertical, Enum.FillDirection.Horizontal
	local rgb = Color3.fromRGB
	local CRATE = "rbxassetid://<your asset id>" -- stand-in item art: your own uploaded image id (ids are per creator)

	local root = Kit.root(parent, "Inventory", UDim2.fromOffset(1000, 600))
	local _, _, body = Kit.window(root, "Window", UDim2.fromScale(1, 1), 0, {title = "Inventory", header = S.HEADER_BLUE})
	local content = mk("Frame", {Name = "Content", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 5}, body)
	Kit.pad(content, 12); Kit.list(content, H, 12)

	-- left: scrolling grid. Cells are square and Offset-sized; the canvas grows with the content.
	local itemsBox = Kit.fill(Kit.box(content, "ItemsBox", UDim2.new(0, 10, 1, 0), 100))
	local sf = Kit.tag(mk("ScrollingFrame", {Name = "Items", Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 5}, itemsBox), "UiScroll")
	Kit.pad(sf, 6, 16)
	mk("UIGridLayout", {CellSize = UDim2.fromOffset(100, 100), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder}, sf)
	-- shown by code when the list is empty
	Kit.label(itemsBox, {Name = "Empty", Size = UDim2.new(1, 0, 0, 44), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Text = "No items yet", TextColor3 = rgb(170, 166, 190), Visible = false}, 2, 4)

	-- the cell template: slot -> Btn (rarity skin) -> rays, icon, count. Hidden; a hidden child takes no grid slot.
	local slot, btn = Kit.button(sf, "ItemTemplate", UDim2.fromOffset(100, 100), 0, R.Common, nil)
	slot.Visible = false
	Kit.rays(btn, UDim2.fromScale(0.5, 0.45), 170)
	local area = mk("Frame", {Name = "IconArea", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.46), Size = UDim2.fromScale(1, 1), ZIndex = 5}, btn)
	Kit.icon(area, CRATE, {scale = 0.8})
	Kit.label(btn, {Name = "Count", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -4, 1, -3), Size = UDim2.new(0.7, 0, 0, 26), Text = "x1", TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 7}, 2, 2)

	-- right: detail of the selected item
	local _, dc = Kit.panel(content, "Detail", UDim2.new(0, 280, 1, 0), 200, S.DETAIL)
	Kit.pad(dc, 12); Kit.list(dc, V, 8)
	Kit.label(dc, {Name = "ItemName", Size = UDim2.new(1, 0, 0, 40), Text = "Item name", LayoutOrder = 100}, 3, 3)
	local preview = Kit.panel(dc, "Preview", UDim2.new(1, 0, 0, 200), 200, R.Common)
	Kit.rays(preview, UDim2.fromScale(0.5, 0.5), 340)
	Kit.icon(mk("Frame", {Name = "IconArea", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), ZIndex = 5}, preview), CRATE, {scale = 0.82})
	Kit.label(dc, {Name = "Rarity", Size = UDim2.new(1, 0, 0, 30), Text = "Common", LayoutOrder = 300}, 2, 3)
	Kit.label(dc, {Name = "Description", Size = UDim2.new(1, 0, 0, 56), Text = "Select an item.", LayoutOrder = 400}, 2, 4)
	Kit.fill(Kit.box(dc, "Spacer", UDim2.new(1, 0, 0, 0), 450))
	local buttons = Kit.box(dc, "Buttons", UDim2.new(1, 0, 0, 58), 500); Kit.pad(buttons, 3); Kit.list(buttons, H, 8)
	Kit.fill((Kit.button(buttons, "Equip", UDim2.new(0, 10, 1, 0), 100, S.GREEN, "Equip")))
	Kit.button(buttons, "Sell", UDim2.new(0, 90, 1, 0), 200, S.RED, "Sell")
	return root
end
return buildInventory
```

## Motion parameters
This style's numbers for the `UIMotion` module ([[UI Interaction and Motion]]; meaning of each value:
[[Classic Stud UI Style]] "Interaction and motion"). Unlike the kit above, this file is **runtime data that ships
with the game**: a ModuleScript next to `UIMotion`, passed as `style` to `UIMotion.start`. After building a screen
with the kit, run the edit-time `ui_motion_prep.luau` (in the reusable-modules library, `modules/UIMotion/plugins`) on it to add `MotionScale` / `MotionShade` and the
`MotionButton` tag. The sheet rounds `MotionShade` to the button's corner (`.UiBtn > #MotionShade::UICorner`;
checked in Edit on the Shop: 14 buttons prepared, no problems). Button feedback is `UIMotion`'s job: the sheet has
no `:Hover` / `:Press` rules, so one `UIScale` is never driven from two places.

File: `classic_ui_motion.luau`
```lua
-- Classic Stud UI: UIMotion style parameters (plain data, passed as `style` to UIMotion.start).
-- Character: quick and bouncy. Things overshoot when they arrive and leave without ceremony.
local Quad, Back, Sine = Enum.EasingStyle.Quad, Enum.EasingStyle.Back, Enum.EasingStyle.Sine
local Out, In, InOut = Enum.EasingDirection.Out, Enum.EasingDirection.In, Enum.EasingDirection.InOut
local WHITE, BLACK = Color3.new(1, 1, 1), Color3.new(0, 0, 0)

local function ease(time, style, dir)
	return { time = time, style = style, dir = dir }
end

return {
	button = {
		hover = { scale = 1.06, shade = { color = WHITE, transparency = 0.88 }, ease = ease(0.08, Quad, Out) },
		press = { scale = 0.92, shade = { color = BLACK, transparency = 0.8 }, ease = ease(0.05, Quad, Out) },
		release = { ease = ease(0.22, Back, Out) }, -- springs back past its target
		disabled = { shade = { color = BLACK, transparency = 0.5 }, ease = ease(0.10, Quad, Out) }, -- same as Kit.dim
	},
	show = {
		window = { from = 0.6, ease = ease(0.28, Back, Out) },
		toast = { from = 0.7, ease = ease(0.20, Back, Out) },
	},
	hide = {
		window = { to = 0.6, ease = ease(0.12, Quad, In) },
		toast = { to = 0.7, ease = ease(0.10, Quad, In) },
	},
	bump = { scale = 1.2, up = ease(0.06, Quad, Out), down = ease(0.30, Back, Out) },
	pulse = { scale = 1.07, ease = ease(0.45, Sine, InOut) },
	count = { ease = ease(0.6, Quad, Out) },
}
```

## Facts specific to this look
General GUI engine facts, capture method and image picking are in [[StarterGui UI Build Workflow]].
- A `UIGradient` under a TextLabel colours the text only, so gradient titles keep their black outline.
- A white-base texture under the surface's own gradient gives the pattern in a darker shade of that surface.
- A semi-transparent grey / bevel stud image laid over a colour (v1 of the sample) reads far too weak. Use a light
  overlay on bright surfaces and the tinted white-base texture on dark ones.
- A gloss **image** stretched into a wide header loses its angle and looks blurry. A square white Frame with a
  45° `UIGradient` whose `Transparency` has hard steps (0.006 wide ramps) draws crisp bands at any size; the frame
  is centred on the header and clipped by it.
- Item icons for samples are your own uploads (Food renders; ids are per creator).

## Changelog
- 2026-11-28: fix: skins with their own `radius` (`NAV_*`) now round the inner border too (radius - 2); before, its
  2 px corners poked past the rounded tile edge (seen by the owner in one project). Sheet = 156 rules.
- 2026-11-28: `UiSelected` white outline 4 -> 6 px: on a ~90 px hotbar slot at phone scale (0.63) 4 px drew
  ~2.5 px and the held slot did not read as selected (owner asked for a clear white frame). Live sheet edited, no rebuild.
- 2026-11-28: first real game (13 ScreenGuis rebuilt in place, all code checks pass). New skins
  `NAV_PURPLE` (nav tile) and `HEADER_RED` (red window header); Rule added: a skinned frame never
  holds a layout itself (Bg sibling or offset placement when code paths must stay).
- 2026-11-26: `UiSelected` now also draws a 4 px white outline (owner's pick; rule `.UiSelected::UIStroke`, added to
  the live sheet as one rule, no rebuild). Sheet = 144 rules. A `UiNoOuter` surface shows no outline.
- 2026-11-26: new worked example "Inventory (list screen)" (`classic_ui_list.luau`) with the runtime pattern for
  cloned cells; verified in Edit and in a playtest. Kit and sheet unchanged.
- 2026-11-25: **sheet-based rewrite** (owner decision): the kit builds structure + tags, `classic_ui_sheet.luau`
  builds the look as StyleSheets. Same helper names and arguments, except: `Kit.skin` takes only `Kit.SKIN` /
  `Kit.RARITY` entries (options `noOuter`, `noInner` replace `outer = false`), `Kit.progress`'s last argument is a
  fill skin, new `Kit.link`, `Kit.tag`, `Kit.skinTag`, tag `UiSelected`. Shop, HUD and the four conversion screens
  rebuilt and compared by capture with the earlier builds: same look, 2183 → 1325 instances in total.
- 2026-11-26: after a blind test (fresh agent, ref 06, built `StarterGui.BlindTest_Shop` with no errors): "How to
  use" now says to link to an existing sheet instead of rebuilding it, and has the motion prep step; note length
  warning with a section list.
- 2026-11-26: playtest of that sheet-built screen with `UIMotion` (solo, mouse): a Buy button went 127x27 idle →
  134x28 hover (scale 1.06, white shade) → 116x25 press (scale 0.92, black shade) → back to 127x27 with the shade
  hidden; Close button also 1.06 on hover; root `ResponsiveViewportScale` ran (0.525 at 1145x578); no errors. So
  sheet look + `UIMotion` feedback work together. Touch and gamepad not tested. `BlindTest_Shop` was then deleted
  from the sandbox place (owner decision).
- 2026-11-26: owner decision: the six samples in the sandbox place (`StarterGui.ClassicUISample`,
  `ClassicHudSample`, `ClassicConvert_*`) were replaced by the sheet-built ones under the same names. The old
  property-based kit is no longer kept anywhere in the vault.
- 2026-11-25: "Motion parameters": `classic_ui_motion.luau`, the style table for `UIMotion`.
- 2026-11-25: style-neutral parts (loading files, checking the result, engine facts, picking images) moved to
  StarterGui UI Build Workflow; code blocks marked with `File:` names for the `roblox-ui` skill's script. The style
  is opt-in ([[UI Styles]]).
- 2026-11-24: created; kit and example verified by loading both from files in the sandbox place.
- 2026-11-24: after the blind test (see Classic Stud UI Style): fixed `Kit.label` shadow + `AnchorPoint`, added
  `HEADER_BLUE`, `BAR_BLUE`, `DETAIL`, `REWARDS`, `Kit.RARITY`, `Kit.icon` (with silhouette); Node server command,
  root-size guidance, layout vs clipping escapes, capture scaling. Re-verified from files.
- 2026-11-25: HUD set from ref 17: `Kit.hudRoot`, `Kit.navButton`, `Kit.glints`, `Kit.toast`, `Kit.window`,
  skin option `alpha`, `Kit.button` `textPad`, `Kit.progress` track skin, skins `ORANGE`, `VIP`, `NAV_*`, `WARN`,
  `TRACK_WHITE`, `POPUP`; second worked example (HUD + popup), built from files in the sandbox place.
- 2026-11-25: `Kit.ICON` function icons (Creator Store placeholders) used by both examples.
- 2026-11-25: conversion test: `Kit.input`, `Kit.avatar`, `Kit.headshot`, `Kit.stars`, `ROW`, `HEADER_PURPLE`,
  `Kit.progress` `fillColors`, `Kit.window` title now fills and returns the `Right` box (`noClose`, `titleInset`).
  Shop and HUD examples rebuilt with the changed kit without errors.

## Related
- [[UI]]
- [[UI Styles]]: when this style is used
- [[Classic Stud UI Style]]: the rules this code implements
- [[Classic Stud UI Conversion Examples]]: four screens converted from other styles
- [[StarterGui UI Build Workflow]]: builder-module method, structure checks, join state
- [[UI Rules]]
- [[Studio MCP Know-how]] (Tools topic): which MCP runs what
