---
type: workflow
status: in use in one game (since 2026-12-03); not formally registered. Kit, sheet and Shop / HUD / Index samples built in the sandbox place and approved by the owner. Still open: blind test, relink test, motion parameters
updated: 2026-12-12
---

# Dark Candy UI Kit

Edit-time Luau that builds [[Dark Candy UI Style]] (in use in one game since 2026-12-03; **not formally registered** in [[UI Styles]]) in two
parts, the same way as [[Classic Stud UI Kit]] (general rules: [[StarterGui UI Build Workflow]] "Look through
StyleSheets"):
- **`dark_candy_ui_kit.luau`**: helpers that build the **structure**: layout, content and tags. No look properties.
- **`dark_candy_ui_sheet.luau`**: builds the **look** as StyleSheets in `ReplicatedStorage.UIStyles.DarkCandy`
  (`Tokens` + `Design`, 277 rules).

Both are builders: run them in Edit, never at runtime, and never run a screen builder again on UI the owner has
started editing. Running the sheet builder again refills the sheets and resets anything tuned by hand.

## How to use
1. Get the code as files and load it in Edit: [[StarterGui UI Build Workflow]] "Loading builder files from disk".
2. Build:
   ```lua
   local Kit = load("dark_candy_ui_kit.luau")
   local design, ruleCount, errors = load("dark_candy_ui_sheet.luau")(Kit)   -- errors must be empty
   local buildShop = load("dark_candy_ui_sample.luau")
   local gui = Kit.mk("ScreenGui", {Name = "ShopGui", IgnoreGuiInset = true,
       ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets, ResetOnSpawn = false,
       ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, game.StarterGui)
   Kit.link(gui, design)
   buildShop(Kit, gui)
   ```
   If `ReplicatedStorage.UIStyles.DarkCandy.Design` already exists and you added no skin, link to it instead of
   rebuilding.

## What differs from the Classic kit
- **A colour is one hue number.** `Kit.cardSkin(h)`, `Kit.buttonSkin(h, o)` and `Kit.bannerSkin(h)` turn a hue
  (0-360) into a whole skin: the edge gradient, the glow tint, the outline width and the corner radius. A new
  colour is one line in `Kit.SKIN` (`CARD_TEAL = Kit.cardSkin(175)`), then run the sheet builder again.
- **A raised surface is two layers** (a skin with `drop`): the skinned frame is the **black backing** (outline +
  hard shadow), and its child `Face` (tag `UiFace`, `drop` px shorter) carries the gradient and its own round
  corners. So the shadow under the face has a constant pixel thickness and the face keeps all four round corners.
  The first version drew the shadow as a black band inside one gradient: that squared off the bottom corners
  (owner review 2026-11-27). No `Texture` and no `InnerBorder` child (this style has neither).
- **Two-direction shading is native: an inset `UIShadow`** (owner's idea, 2026-11-27). The face's background is
  the pale centre colour; the sheet adds an inset `UIShadow` on the face whose child `UIGradient` holds the
  saturated edge colours top to bottom (`.UiSkinGREEN > .UiFace::UIShadow` and `...::UIShadow::UIGradient`). The
  shadow falls off from all four sides toward the centre, which is what a one-direction `UIGradient` cannot do.
  **No image and no decor instance**: a skin's `inset = {pale colour, BlurRadius, Spread, Offset}` is the whole
  recipe, with scales relative to the face so it fits any size. Dark surfaces (body, cell, track) have no inset.
  The earlier method (a stretched radial glow image, two layers on cards) is gone.
- Content that sits directly in a skinned frame needs a ZIndex above 1 so it draws over `Face`. The bottom lip is
  a hard step inside the face's gradient, and content needs bottom padding of `drop` px plus its own margin so it
  stays above the shadow.
- **`Kit.window` has no header.** It returns `window, nil, body, right`: the title label overlaps the top-left
  corner, `Right` (holding Close) overlaps the top-right. The root needs top padding (36 px in the sample) so they
  are not cut, and the body's content needs top padding (40 px) so it does not sit under the title.
- **`Kit.tab`**: dark tile with icon and label, placed outside the window on its left; `UiSelected` = white outline.
- **`Kit.sectionTitle(parent, name, text, order, sub)`**: plain white, optional smaller second line (the Classic
  version takes two gradient colours instead).
- **Rarity is text, not a cell colour**: `Kit.RARITY` skins are all the dark cell; `Kit.tint(label, Kit.RARITY_TINT[name])` tints the number (a tag: a
  gradient fill and a same-hue stroke from the sheet; 17 tints in `Kit.TINT`). Before 2026-11-28 `Kit.RARITY_TEXT[name]` gave
  `{fill, stroke}` for the number label (content colours, written on the instance).
- Shared with Classic: `mk`, `seq`, `pad`, `list`, `fill`, `box`, `root`, `hudRoot`, `tag`, `link`, `label`,
  `skin`, `panel`, `button`, `icon`, `progress`, `dim`, the tags `UiSkin` + `UiSkin<NAME>`, `UiText`, `UiStroke0-5`,
  `UiTextShadow`, `UiBtn`, `UiWindowClear`, `UiScroll`, `UiIcon`, `UiSilhouette`, `UiSelected`, `UiNoOuter`,
  `UiDim`, and the meaning names `GREEN`, `RED`, `GIFT`, `LOCKED`, `BLUE`, `GOLD`, `BODY`, `TRACK`, `ROW`, `DETAIL`.
- The sheet hides the Classic decor tags (`UiTex`, `UiInner`, `UiGloss`, `UiRays`, `UiGlint`...), so a Classic
  screen relinked to this sheet loses its decoration. Skin names Classic has and this kit lacks (`HEADER`,
  `PURPLE`, `RAINBOW`, `NAV_*`...) get no colour here: **the relink test in [[UI Styles]] has not been run.** The
  other direction (a Dark Candy screen linked to the Classic sheet) would lack texture and inner border layers.

## Kit
File: `dark_candy_ui_kit.luau`
```lua
-- Dark Candy UI Kit: edit-time helpers that build the STRUCTURE of the style as real instances (layout, content, tags).
-- The LOOK is not here: dark_candy_ui_sheet.luau builds it as StyleSheets, linked per ScreenGui with Kit.link.
-- Helper names, arguments and Ui* tags follow classic_ui_kit.luau where the same piece exists.
local CS = game:GetService("CollectionService")
local Kit = {}

-- Icons: the style's own set (drawn with the Dark Candy Icons method). shop = Basket Front Handle, index = Book, settings = Gear,
-- clover = the version without a stem.
-- NOT RUNNABLE AS IS: upload your own copy of each icon and put its IMAGE id here; ids are per creator.
Kit.ICON = {
	shop = "rbxassetid://<your asset id>", rebirth = "rbxassetid://<your asset id>", index = "rbxassetid://<your asset id>",
	settings = "rbxassetid://<your asset id>", magnet = "rbxassetid://<your asset id>", shield = "rbxassetid://<your asset id>",
	gift = "rbxassetid://<your asset id>", coin = "rbxassetid://<your asset id>", gem = "rbxassetid://<your asset id>",
	clock = "rbxassetid://<your asset id>", lightning = "rbxassetid://<your asset id>", chest = "rbxassetid://<your asset id>",
	potion = "rbxassetid://<your asset id>", crown = "rbxassetid://<your asset id>", clover = "rbxassetid://<your asset id>",
	backpack = "rbxassetid://<your asset id>", dice = "rbxassetid://<your asset id>", arrowUp = "rbxassetid://<your asset id>",
	cart = "rbxassetid://<your asset id>", trophy = "rbxassetid://<your asset id>", star = "rbxassetid://<your asset id>",
	egg = "rbxassetid://<your asset id>", fish = "rbxassetid://<your asset id>", bomb = "rbxassetid://<your asset id>",
	skull = "rbxassetid://<your asset id>", rocket = "rbxassetid://<your asset id>", heart = "rbxassetid://<your asset id>",
	key = "rbxassetid://<your asset id>", sword = "rbxassetid://<your asset id>", bell = "rbxassetid://<your asset id>",
	fire = "rbxassetid://<your asset id>", cloud = "rbxassetid://<your asset id>", medal = "rbxassetid://<your asset id>",
	muscle = "rbxassetid://<your asset id>", paw = "rbxassetid://<your asset id>", wand = "rbxassetid://<your asset id>",
}
local rgb, WHITE, BLACK = Color3.fromRGB, Color3.new(1, 1, 1), Color3.new(0, 0, 0)
Kit.INK = BLACK
Kit.FONT = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy)
Kit.ROBUX = utf8.char(0xE002)

-- Colour recipe: one hue in, a whole surface out. Value stays at 1; only saturation moves (see the Style note).
-- A surface = a black backing frame (outline + hard shadow) holding a "Face" that is "drop" px shorter, so the black
-- shows under it with all four of the Face's corners still round.
-- A coloured Face is shaded in two directions with native objects only: its background is the PALE centre colour,
-- and an inset UIShadow (a styled component, no instance) lays the saturated EDGE colours over it from all four
-- sides. The shadow carries a vertical gradient ("keys"), so top, sides and bottom can differ.
-- A skin entry: keys = {time, colour} of the edge colours, top to bottom; drop = px of hard shadow under the face
-- (one outline width); inset = {pale colour, BlurRadius, Spread, Offset, face keys?} of the inset shadow (scales
-- are relative to the face, so one entry fits any size; face keys = a left-to-right gradient for the face instead
-- of the flat pale colour); stroke and radius (px) when they differ from the sheet's default.
-- A skin without "inset" (dark cells) has a plain face with "keys" as its gradient.
local function hsv(h, s, v) return Color3.fromHSV((h % 360) / 360, s, v) end
Kit.hsv = hsv
local function warm(h) return h <= 30 or h >= 350 end -- red and orange carry a little more saturation
-- Pale centre colour: the hue pulled toward the nearest of yellow / cyan / magenta, at low saturation (never white).
-- k = how far it is pulled (0.65 on a card: sky 212 -> 190; 0.25 on a button: green 92 -> 84).
function Kit.glowColor(h, s, k)
	local bd = 999
	for _, t in {60, 180, 300} do
		local d = (t - h + 540) % 360 - 180
		if math.abs(d) < math.abs(bd) then bd = d end
	end
	return hsv(h + math.clamp(bd * (k or 0.65), -22, 22), s or 0.3, 1)
end
-- Card: edges at S ~0.65 falling to ~0.28 in the centre across the whole half-width; the top edge a little more
-- saturated, the bottom edge shifted toward the darker neighbour hue and slightly darker.
function Kit.cardSkin(h, s)
	s = s or (warm(h) and 0.88 or 0.82)
	return {
		keys = {{0, hsv(h + 4, s + 0.05, 1)}, {0.16, hsv(h, s - 0.03, 1)}, {0.78, hsv(h, s, 1)},
			{0.95, hsv(h + 8, math.min(s + 0.1, 1), 0.97)}, {1, hsv(h + 10, math.min(s + 0.15, 1), 0.84)}},
		inset = {Kit.glowColor(h, 0.26), UDim.new(0.4, 0), UDim2.fromScale(0.1, 0.12), UDim2.new()},
		drop = 7, stroke = 7,
	}
end
-- Button: palest a third of the way down, fully saturated along the bottom (the inset shadow is shifted up, so it
-- is thicker at the bottom), slightly darker in the last few px (soft: a hard step reads as a grey line).
-- o = {v? (value, 1), pale? (saturation of the centre, 0.5; higher = weaker glow)}
function Kit.buttonSkin(h, o)
	o = o or {}
	local v = o.v or 1
	return {
		keys = {{0, hsv(h, 0.93, v)}, {0.5, hsv(h, 0.88, v)}, {0.88, hsv(h, 1, v)}, {0.94, hsv(h, 1, 0.98 * v)}, {1, hsv(h, 1, 0.9 * v)}},
		inset = {Kit.glowColor(h, o.pale or 0.5, 0.25), UDim.new(0.63, 0), UDim2.new(0, 10, 0.2, 0), UDim2.fromScale(0, -0.26)},
		drop = 3.5, stroke = 3.5, radius = 4,
	}
end
Kit.cardKeys = function(h, s) return Kit.cardSkin(h, s).keys end -- kept for older builders
Kit.buttonKeys = function(h) return Kit.buttonSkin(h).keys end
-- Wide banner / row (measured on refs 07 and 13; gold, green and violet give the same numbers, the hue does not move).
-- A wide surface is shaded differently in each direction: across, S 0.75 at the side edges falls in a straight line
-- to ~0.3 in the middle over the whole half-width (the face's own horizontal gradient, inset[5]); down, the top edge
-- is mildly saturated and the bottom third climbs to full saturation (the inset shadow, pushed out of the sides by a
-- negative X spread and thicker at the bottom). The top and bottom bands have the same pixel depth on a 140 px row
-- and a 240 px banner in the references, so blur, Y spread and offset are px here, not scale. The last 7 % is a lip.
function Kit.bannerKeys(h)
	return {{0, hsv(h, 1, 1)}, {0.93, hsv(h, 1, 1)}, {1, hsv(h, 1, 0.8)}}
end
function Kit.bannerSkin(h)
	return {
		keys = Kit.bannerKeys(h),
		inset = {hsv(h, 0.29, 1), UDim.new(0, 42), UDim2.new(-0.13, 0, 0, 48), UDim2.fromOffset(0, -14),
			{{0, hsv(h, 0.75, 1)}, {0.5, hsv(h, 0.29, 1)}, {1, hsv(h, 0.75, 1)}}},
		drop = 7, stroke = 7,
	}
end

local NAVY = rgb(25, 27, 40)
local CELL_KEYS = {{0, rgb(31, 35, 45)}, {0.3, rgb(39, 42, 59)}, {1, rgb(27, 31, 45)}}
-- Skins. Meaning names (GREEN buy, RED close, GIFT, LOCKED, BLUE, BODY, TRACK, ROW) match the Classic kit.
Kit.SKIN = {
	-- buttons
	GREEN = Kit.buttonSkin(92), -- buy / claim
	RED = Kit.buttonSkin(358), -- close
	GIFT = Kit.buttonSkin(329, {v = 0.97, pale = 0.62}), -- small square next to a price
	BLUE = Kit.buttonSkin(209), -- neutral action
	GOLD = Kit.buttonSkin(45),
	LOCKED = {keys = {{0, rgb(111, 111, 111)}, {0.37, rgb(147, 147, 147)}, {0.94, rgb(89, 89, 89)}, {1, rgb(74, 74, 74)}}, drop = 3.5, stroke = 3.5, radius = 4},
	-- dark stage
	BODY = {colors = {NAVY, NAVY}, stroke = 6, radius = 10},
	DETAIL = {colors = {rgb(31, 34, 48), rgb(27, 31, 45)}},
	CELL = {keys = CELL_KEYS, drop = 4}, -- item cell, value cell, tab tile, item slot
	ROW = {keys = CELL_KEYS, drop = 4},
	-- progress bar (ref 44): near-black track, a little lighter at the bottom, outline 4 px and 8 px under it;
	-- the fill runs teal -> blue from left to right and is flat from top to bottom
	TRACK = {keys = {{0, rgb(15, 16, 23)}, {0.5, rgb(15, 16, 23)}, {1, rgb(26, 27, 33)}}, drop = 4, radius = 999},
	BAR = {keys = {{0, rgb(0, 245, 198)}, {1, rgb(0, 123, 250)}}, rot = 0, radius = 999},
	TEAL = {colors = {rgb(0, 226, 207), rgb(0, 226, 207)}, radius = 999}, -- progress fill
	BADGE = {colors = {rgb(254, 53, 55), rgb(239, 0, 3)}, radius = 999, stroke = 3}, -- round count badge
	-- shop cards (colour only separates offers)
	CARD_RED = Kit.cardSkin(0), CARD_ORANGE = Kit.cardSkin(22), CARD_GOLD = Kit.cardSkin(45),
	CARD_GREEN = Kit.cardSkin(95), CARD_BLUE = Kit.cardSkin(212), CARD_INDIGO = Kit.cardSkin(234),
	CARD_VIOLET = Kit.cardSkin(262), CARD_PINK = Kit.cardSkin(329),
	-- wide banners and rows
	BANNER_GOLD = Kit.bannerSkin(45), BANNER_GREEN = Kit.bannerSkin(92),
	BANNER_VIOLET = Kit.bannerSkin(262), BANNER_BLUE = Kit.bannerSkin(209),
}
-- Rarity: cells stay dark in this style; rarity is the tint of the number text (fill, stroke).
Kit.RARITY = {
	Common = {keys = CELL_KEYS, drop = 4}, Uncommon = {keys = CELL_KEYS, drop = 4}, Rare = {keys = CELL_KEYS, drop = 4},
	Epic = {keys = CELL_KEYS, drop = 4}, Legendary = {keys = CELL_KEYS, drop = 4}, Mythic = {keys = CELL_KEYS, drop = 4},
}
-- Text tints (measured on refs 37-43). Coloured text is never one flat colour: the fill is a top-to-bottom gradient
-- of one hue (pale at the top, more saturated at the bottom; a few tints drift toward the cooler neighbour hue),
-- and the stroke is the same hue, dark (V ~0.25-0.3), never black. An entry = {top, 40 %, bottom, stroke}.
-- Use: Kit.tint(label, "GOLD"). The sheet turns the tag into a UIGradient and a stroke colour.
Kit.TINT = {
	GREY = {rgb(240, 240, 240), rgb(221, 231, 236), rgb(206, 215, 221), rgb(51, 55, 57)},
	LIME = {rgb(212, 255, 199), rgb(187, 255, 170), rgb(154, 255, 126), rgb(55, 78, 52)},
	MINT = {rgb(169, 243, 198), rgb(149, 235, 182), rgb(109, 224, 153), rgb(49, 76, 61)},
	SKY = {rgb(177, 235, 246), rgb(160, 223, 249), rgb(129, 202, 252), rgb(56, 73, 76)},
	LAVENDER = {rgb(225, 208, 255), rgb(207, 173, 255), rgb(183, 135, 255), rgb(68, 59, 84)},
	PEACH = {rgb(255, 199, 171), rgb(255, 183, 149), rgb(255, 159, 114), rgb(71, 50, 41)},
	GOLD = {rgb(255, 239, 170), rgb(255, 233, 150), rgb(255, 223, 110), rgb(78, 73, 47)},
	AQUA = {rgb(148, 255, 217), rgb(100, 255, 198), rgb(73, 232, 231), rgb(34, 78, 69)},
	ORCHID = {rgb(237, 176, 253), rgb(228, 146, 254), rgb(193, 119, 255), rgb(62, 43, 70)},
	RED = {rgb(255, 140, 140), rgb(255, 91, 91), rgb(207, 54, 54), rgb(78, 35, 33)},
	ICE = {rgb(202, 237, 255), rgb(169, 227, 255), rgb(144, 186, 255), rgb(45, 57, 63)},
	PINK = {rgb(255, 190, 238), rgb(255, 162, 231), rgb(255, 111, 211), rgb(78, 44, 63)},
	VIOLET = {rgb(183, 153, 255), rgb(162, 116, 255), rgb(132, 90, 233), rgb(43, 33, 65)},
	TEAL = {rgb(145, 255, 235), rgb(99, 255, 229), rgb(72, 230, 240), rgb(30, 65, 61)},
	PURPLE = {rgb(225, 167, 252), rgb(210, 132, 254), rgb(167, 91, 226), rgb(52, 33, 64)},
	GREEN = {rgb(147, 255, 181), rgb(102, 255, 155), rgb(71, 226, 131), rgb(27, 63, 41)},
	JACKPOT = {rgb(255, 242, 160), rgb(255, 232, 117), rgb(255, 177, 54), rgb(62, 25, 8)}, -- the big announcement number (ref 39)
}
-- Rarity is shown by the tint of the number text; the cell stays dark.
Kit.RARITY_TINT = {Common = "GREY", Uncommon = "MINT", Rare = "SKY", Epic = "LAVENDER", Legendary = "PEACH", Mythic = "GOLD"}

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
function Kit.seqAt(keys)
	local kp = {}
	for i, k in keys do kp[i] = ColorSequenceKeypoint.new(k[1], k[2]) end
	return ColorSequence.new(kp)
end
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
function Kit.hudRoot(parent, name, size, anchor, position)
	local root, sc = Kit.root(parent, name, size)
	root.AnchorPoint = anchor; root.Position = position
	return root, sc
end

-- Tags link the structure to the StyleSheet. Below this line a helper writes layout, content and tags only.
local CENTER = Vector2.new(0.5, 0.5)
local SKIN_NAME = {}
for _, set in {Kit.SKIN, Kit.RARITY} do
	for n, o in set do SKIN_NAME[o] = n end
end
function Kit.skinTag(name) return "UiSkin" .. (name:gsub("_", "")) end
local function tag(o, ...)
	for _, t in {...} do o:AddTag(t) end
	return o
end
Kit.tag = tag

function Kit.link(gui, design)
	local link = gui:FindFirstChildOfClass("StyleLink") or mk("StyleLink", {}, gui)
	link.StyleSheet = design
	return link
end

-- Text in the style's font with its stroke (th = stroke thickness 0-5, p = padding px).
-- shadow = true adds a black copy 3px lower (the bottom-heavy outline). With shadow the returned label is named
-- "Text" inside the outer label that keeps Name / Size / LayoutOrder.
function Kit.label(parent, props, th, p, shadow)
	local t = mk("TextLabel", {Text = "", ZIndex = 6}, parent)
	for k, v in props do t[k] = v end
	tag(t, "UiText", "UiStroke" .. (th or 3))
	Kit.pad(t, p or 4)
	if shadow then
		local s = t:Clone()
		s.RichText = false; s.Text = (t.Text:gsub("<[^>]+>", "")); s:AddTag("UiTextShadow"); s.Parent = parent
		t:FindFirstChildOfClass("UIPadding"):Destroy()
		t.Name = "Text"; t.AnchorPoint = Vector2.zero; t.Size = UDim2.fromScale(1, 1); t.Position = UDim2.fromOffset(0, -3); t.LayoutOrder = 0; t.Parent = s
	end
	return t
end

-- Tint a label made by Kit.label (pass the label it returned). name = a key of Kit.TINT. Game code changes a tint
-- by swapping the tag, never by writing TextColor3 (a written colour beats the sheet).
function Kit.tintTag(name) return "UiTint" .. name:sub(1, 1) .. name:sub(2):lower() end
function Kit.tint(label, name)
	assert(Kit.TINT[name], "Kit.tint: unknown tint " .. tostring(name))
	label:AddTag(Kit.tintTag(name))
	local outer = label.Parent -- the black lower copy of a label made with shadow = true takes the stroke colour
	if outer and outer:HasTag("UiTextShadow") then outer:AddTag(Kit.tintTag(name) .. "Shadow") end
	return label
end

-- A surface. This style has no texture, no inner border and no inner line.
-- A skin with "drop" (every raised surface) is built in two layers: the skinned frame is the black backing (outline
-- and hard shadow), and its child "Face" (tag UiFace, drop px shorter) carries the gradient and its own round
-- corners, so the shadow shows under a face whose bottom corners stay round. The face's size is structure (written
-- here); its colours, corner and inset shadow come from the sheet. A skin without "drop" is the frame alone.
-- o = an entry of Kit.SKIN / Kit.RARITY. New colours are added there, so the sheet gets rules.
function Kit.skin(f, o, opts)
	local name = assert(SKIN_NAME[o], "Kit.skin: use an entry of Kit.SKIN / Kit.RARITY; add new colours there")
	tag(f, "UiSkin", Kit.skinTag(name))
	if opts and opts.noOuter then f:AddTag("UiNoOuter") end
	if o.drop then
		tag(mk("Frame", {Name = "Face", Size = UDim2.new(1, 0, 1, -o.drop), ZIndex = 1}, f), "UiFace")
	end
	return f
end

-- Skinned frame + transparent "Content" child (layout and padding go on Content).
function Kit.panel(parent, name, size, order, o)
	local f = Kit.skin(mk("Frame", {Name = name, Size = size, LayoutOrder = order or 0}, parent), o)
	local content = mk("Frame", {Name = "Content", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 5}, f)
	return f, content
end

-- Slot frame (Size, LayoutOrder) holding "Btn" with a "Label" child, per UI Rules.
-- The label fills the coloured part: a price reads at about two thirds of the button's height (Style note, "Button
-- proportions"). "Label" is the black lower copy (the heavier bottom outline); the white text is "Label.Text".
-- textPad = px between the text and the button's edge (default 3). flat = true: no cast shadow.
function Kit.button(parent, name, size, order, o, text, textPad, flat)
	local slot = Kit.box(parent, name, size, order)
	local btn = Kit.skin(tag(mk("TextButton", {Name = "Btn", AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Text = "", ZIndex = 3}, slot), "UiBtn"), o)
	-- A coloured button casts a soft shadow on the surface under it: tag UiCast, drawn by a styled UIShadow (no instance).
	-- flat = true leaves it out (a button that overlaps an edge or sits on the dark body, where it shows as a smudge)
	if o.inset and not flat then btn:AddTag("UiCast") end
	if text then
		Kit.label(btn, {Name = "Label", Size = UDim2.new(1, 0, 1, -(o.drop or 0)), Text = text}, 3, textPad or 3, true)
	end
	return slot, btn
end

-- Icon centred in its area (square, Fit). o = {tint?, scale?, silhouette?}
function Kit.icon(area, image, o)
	o = o or {}
	local icon = tag(mk("ImageLabel", {Name = "Icon", Image = image, AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(o.scale or 1, o.scale or 1), ZIndex = 6}, area), "UiIcon")
	if o.silhouette then icon:AddTag("UiSilhouette") elseif o.tint then icon.ImageColor3 = o.tint end
	mk("UIAspectRatioConstraint", {AspectRatio = 1}, icon)
	return icon
end

-- Section title: centred white line, optional smaller line under it. Returns the holder frame.
function Kit.sectionTitle(parent, name, text, order, sub)
	local f = Kit.box(parent, name, UDim2.new(1, 0, 0, sub and 62 or 40), order)
	Kit.list(f, Enum.FillDirection.Vertical, 0)
	Kit.label(f, {Name = "Title", Size = UDim2.new(1, 0, 0, 40), Text = text, LayoutOrder = 100}, 3, 4)
	if sub then Kit.label(f, {Name = "Sub", Size = UDim2.new(1, 0, 0, 22), Text = sub, LayoutOrder = 200}, 2, 2) end
	return f
end

-- Progress bar: dark capsule track + a teal -> blue fill + a large centred number. alpha = 0..1.
-- The number is about 60 % of the bar's height (textPad = px around it, default 5; less on a small bar).
function Kit.progress(parent, name, size, order, alpha, text, trackSkin, fill, textPad)
	local t = trackSkin or Kit.SKIN.TRACK
	local d = t.drop or 0
	local bar = Kit.skin(mk("Frame", {Name = name, Size = size, LayoutOrder = order or 0}, parent), t)
	Kit.skin(mk("Frame", {Name = "Fill", Size = UDim2.new(alpha, 0, 1, -d), ZIndex = 2}, bar), fill or Kit.SKIN.BAR, {noOuter = true})
	Kit.label(bar, {Name = "Label", Size = UDim2.new(1, 0, 1, -d), Text = text}, 3, textPad or 5, true)
	return bar
end

-- Icon + bar (ref 44): a large icon overlapping one end of a progress bar; the icon is about 1.6 x the bar's height.
-- slot -> "Btn" (clear) -> "Bar" + "Icon". o = {iconSide? ("Left" default / "Right"), barHeight? (px, default 52 % of the slot),
-- caption? (a small white line above the bar, starting beside the icon: needs a slot tall enough to leave room above the bar)}
function Kit.iconBar(parent, name, size, order, image, alpha, text, o)
	o = o or {}
	local slot = Kit.box(parent, name, size, order)
	local btn = tag(mk("TextButton", {Name = "Btn", AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Text = "", ZIndex = 3}, slot), "UiBtn", "UiClear")
	local h = size.Y.Offset
	local barH = o.barHeight or math.floor(h * 0.52)
	local right = o.iconSide == "Right"
	local inset = math.floor(h * 0.42) -- the bar starts under the icon's middle
	local bar = Kit.progress(btn, "Bar", UDim2.new(1, -inset, 0, barH), 0, alpha, text, nil, nil, 4)
	bar.AnchorPoint = Vector2.new(right and 0 or 1, 0.5); bar.Position = UDim2.fromScale(right and 0 or 1, 0.56)
	local label = bar:FindFirstChild("Label") -- keep the number clear of the icon
	label.Size = UDim2.new(1, -math.floor(h * 0.5), 1, -4); label.AnchorPoint = Vector2.new(right and 0 or 1, 0); label.Position = UDim2.fromScale(right and 0 or 1, 0)
	local area = mk("Frame", {Name = "IconArea", BackgroundTransparency = 1, AnchorPoint = Vector2.new(right and 1 or 0, 0.5), Position = UDim2.fromScale(right and 1 or 0, 0.5), Size = UDim2.fromOffset(h, h), ZIndex = 8}, btn)
	Kit.icon(area, image, {scale = 1.12}).ZIndex = 9
	if o.caption then
		local top = math.floor(h * 0.56 - barH / 2) -- px above the bar
		Kit.label(btn, {Name = "Caption", AnchorPoint = Vector2.new(right and 1 or 0, 1), Position = UDim2.new(right and 1 or 0, right and -h or h, 0, top - 1),
			Size = UDim2.new(1, -h, 0, math.min(top, 26)), Text = o.caption, TextXAlignment = right and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left, ZIndex = 7}, 2, 2)
	end
	return slot, btn, bar
end

-- Side tab: dark square tile with an icon and a label on its lower edge. Sits outside the window.
-- selected = white outline (tag UiSelected; game code adds / removes the tag).
function Kit.tab(parent, name, size, order, image, text, selected)
	local slot, btn = Kit.button(parent, name, size, order, Kit.SKIN.CELL, nil)
	if selected then btn:AddTag("UiSelected") end
	local area = mk("Frame", {Name = "IconArea", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 6), Size = UDim2.new(1, -16, 1, -34), ZIndex = 5}, btn)
	Kit.icon(area, image)
	Kit.label(btn, {Name = "Label", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -8), Size = UDim2.new(1, -4, 0, 26), Text = text, ZIndex = 7}, 3, 2)
	return slot, btn
end

-- Window: a dark body with NO header. The title overlaps the top-left corner and the close button the top-right.
-- Returns window, nil, body, right (same positions as the Classic kit, which returns a header second).
-- o = {title, body? (skin), titleWidth?, titleHeight?, noClose?}. Add more top-edge buttons to "Right" (LayoutOrder < 900).
function Kit.window(parent, name, size, order, o)
	o = o or {}
	local win = tag(mk("Frame", {Name = name, Size = size, LayoutOrder = order or 0}, parent), "UiWindowClear")
	local body = Kit.skin(mk("Frame", {Name = "Body", Size = UDim2.fromScale(1, 1), ZIndex = 1}, win), o.body or Kit.SKIN.BODY)
	Kit.label(win, {Name = "Title", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset(-10, 2), Size = UDim2.fromOffset(o.titleWidth or 240, o.titleHeight or 62),
		Text = o.title or name, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 20}, 5, 2, true)
	local right = mk("Frame", {Name = "Right", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 12, 0, 6), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 58), ZIndex = 20}, win)
	Kit.list(right, Enum.FillDirection.Horizontal, 8, {VerticalAlignment = Enum.VerticalAlignment.Center, HorizontalAlignment = Enum.HorizontalAlignment.Right})
	if not o.noClose then Kit.button(right, "Close", UDim2.fromOffset(58, 58), 900, Kit.SKIN.RED, "X", 6, true) end
	return win, nil, body, right
end

-- HUD icon button: NO tile behind it (HUD pieces never sit on a panel). slot -> "Btn" (clear) -> "Icon" + "Label".
-- The label overlaps the lower edge of the icon. labelH = label height in px (about a quarter of the slot; default 34).
function Kit.iconButton(parent, name, size, order, image, text, labelH)
	local slot = Kit.box(parent, name, size, order)
	local btn = tag(mk("TextButton", {Name = "Btn", AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Text = "", ZIndex = 3}, slot), "UiBtn", "UiClear")
	Kit.icon(btn, image, {scale = 1.12}) -- the set's icons fill 70-90 % of their image
	if text then
		Kit.label(btn, {Name = "Label", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 6), Size = UDim2.new(1, 24, 0, labelH or 34), Text = text, ZIndex = 7}, 3, 2, true)
	end
	return slot, btn
end

-- Round red count badge on the top-right corner of a button (the only sticker this style allows besides "NEW").
function Kit.badge(parent, text, size)
	local b = Kit.skin(mk("Frame", {Name = "Badge", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 4, 0, -2), Size = UDim2.fromOffset(size or 36, size or 36), ZIndex = 8}, parent), Kit.SKIN.BADGE)
	Kit.label(b, {Name = "Label", Size = UDim2.fromScale(1, 1), Text = text, ZIndex = 9}, 2, 5)
	return b
end

-- Thin white streak that fades out at both ends (beside the latest result on the HUD).
function Kit.streak(parent, name, size, order)
	return tag(mk("Frame", {Name = name, Size = size, LayoutOrder = order or 0}, parent), "UiStreak")
end

-- Item cell (index, backpack): a dark cell with the name on top, a big icon and a tinted number at the bottom right.
-- slot -> "Btn" (CELL) -> "IconArea" / "Icon", "Title", "Odds". o = {image, title, odds, tint? (key of Kit.TINT), selected?, unknown?}
-- States are tags, so game code changes a clone's look without writing colours: UiSelected on Btn (white outline),
-- UiSilhouette on Icon (black shape, with the title "???"), the tint tag on Odds (swap it with Kit.tint).
function Kit.itemCell(parent, name, size, order, o)
	local slot, btn = Kit.button(parent, name, size, order, Kit.SKIN.CELL, nil)
	if o.selected then btn:AddTag("UiSelected") end
	local area = mk("Frame", {Name = "IconArea", BackgroundTransparency = 1, AnchorPoint = CENTER, Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(1, -8, 1, -12), ZIndex = 5}, btn) -- the art fills the cell; name and number overlap it
	Kit.icon(area, o.image, {silhouette = o.unknown})
	Kit.label(btn, {Name = "Title", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 3), Size = UDim2.new(1, -6, 0, 24), Text = o.unknown and "???" or o.title, ZIndex = 7}, 3, 2)
	local odds = Kit.label(btn, {Name = "Odds", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -5, 1, -6), Size = UDim2.new(1, -10, 0, 30), Text = o.odds or "", TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 7}, 3, 2, true)
	if o.tint then Kit.tint(odds, o.tint) end
	return slot, btn
end

-- Dim an inactive tab / button.
function Kit.dim(btn)
	return tag(mk("Frame", {Name = "Dim", Size = UDim2.fromScale(1, 1), ZIndex = 8}, btn), "UiDim")
end

return Kit
```

## Sheet (the look)
File: `dark_candy_ui_sheet.luau`
```lua
-- Dark Candy UI: the look, as StyleSheets (edit-time builder; the sheets are instances that stay in the place).
-- Builds ReplicatedStorage.UIStyles.DarkCandy = {Tokens, Design} and returns design, ruleCount, selectorErrors.
-- Run it again after changing Kit.SKIN or a rule: existing sheets are refilled, so StyleLinks keep pointing at them.
return function(Kit, parent)
	local rgb, WHITE, BLACK = Color3.fromRGB, Color3.new(1, 1, 1), Color3.new(0, 0, 0)
	local Border, Round = Enum.ApplyStrokeMode.Border, Enum.LineJoinMode.Round
	if not parent then
		local RS = game:GetService("ReplicatedStorage")
		parent = RS:FindFirstChild("UIStyles") or Kit.mk("Folder", {Name = "UIStyles"}, RS)
	end
	local folder = parent:FindFirstChild("DarkCandy") or Kit.mk("Folder", {Name = "DarkCandy"}, parent)
	local function sheet(name)
		local s = folder:FindFirstChild(name) or Kit.mk("StyleSheet", {Name = name}, folder)
		s:ClearAllChildren()
		for k in s:GetAttributes() do s:SetAttribute(k, nil) end
		return s
	end

	-- tokens: the values most likely to be tuned by hand (Style Editor)
	local tokens = sheet("Tokens")
	for k, v in {Ink = Kit.INK, Font = Kit.FONT, TextColor = WHITE, Radius = UDim.new(0, 8)} do tokens:SetAttribute(k, v) end
	local design = sheet("Design")
	Kit.mk("StyleDerive", {Name = "Tokens", StyleSheet = tokens}, design)

	local rules = {}
	local function rule(sel, props, prio)
		local r = Instance.new("StyleRule"); r.Name = sel; r.Selector = sel; r.Priority = prio or 0
		r:SetProperties(props); r.Parent = design
		table.insert(rules, r)
		return r
	end

	-- surfaces: one-hue gradient (with its lip and shadow band) + black outline. No texture, no inner border.
	rule(".UiSkin", {BackgroundColor3 = WHITE, BorderSizePixel = 0})
	rule(".UiSkin::UICorner", {CornerRadius = "$Radius"})
	rule(".UiSkin::UIStroke", {Thickness = 4, Color = "$Ink", ApplyStrokeMode = Border, LineJoinMode = Round})
	rule(".UiSkin::UIGradient", {Rotation = 90})
	rule(".UiNoOuter::UIStroke", {Enabled = false}, 20)
	rule(".UiSelected::UIStroke", {Color = WHITE}, 15) -- selected cell / tab: white outline
	rule(".UiBtn > #MotionShade::UICorner", {CornerRadius = "$Radius"})
	-- face of a raised surface: the gradient with its own corners, on the black backing frame
	rule(".UiFace", {BackgroundColor3 = WHITE, BorderSizePixel = 0})
	rule(".UiFace::UICorner", {CornerRadius = "$Radius"})
	rule(".UiFace::UIGradient", {Rotation = 90})
	-- soft shadow a button casts (reference: the surface is ~30 % darker right under the outline, gone 7-8 px lower)
	rule(".UiCast::UIShadow", {Color = BLACK, Transparency = 0.68, BlurRadius = UDim.new(0, 9), Offset = UDim2.fromOffset(0, 6), Spread = UDim2.fromOffset(-8, 0)})
	-- decor layers of other styles (a screen built with another kit and relinked here): hidden
	for _, t in {"UiTex", "UiInner", "UiGloss", "UiGlossImage", "UiRays", "UiRaysGlow", "UiGlint"} do rule("." .. t, {Visible = false}) end
	for _, set in {Kit.SKIN, Kit.RARITY} do
		for name, o in set do
			local t = "." .. Kit.skinTag(name)
			local color = o.keys and Kit.seqAt(o.keys) or Kit.seq(o.colors)
			if o.drop then -- raised: black backing, the gradient goes on the face
				rule(t, {BackgroundColor3 = BLACK}, 10)
				rule(t .. "::UIGradient", {Color = ColorSequence.new(WHITE)}, 10)
				if o.inset then -- two-direction shading: pale face + inset shadow carrying the edge colours
					local i = o.inset
					rule(t .. " > .UiFace::UIGradient", {Color = i[5] and Kit.seqAt(i[5]) or ColorSequence.new(i[1]), Rotation = i[5] and 0 or 90}, 10)
					rule(t .. " > .UiFace::UIShadow", {Inset = true, Color = WHITE, BlurRadius = i[2], Spread = i[3], Offset = i[4]}, 10)
					rule(t .. " > .UiFace::UIShadow::UIGradient", {Color = color, Rotation = 90}, 10)
				else
					rule(t .. " > .UiFace::UIGradient", {Color = color, Rotation = o.rot or 90}, 10)
				end
			else
				rule(t .. "::UIGradient", {Color = color, Rotation = o.rot or 90}, 10)
			end
			if o.stroke then rule(t .. "::UIStroke", {Thickness = o.stroke}, 10) end
			if o.radius then
				local r = {CornerRadius = UDim.new(0, o.radius)}
				rule(t .. "::UICorner", r, 10); rule(t .. " > #MotionShade::UICorner", r, 10)
				if o.drop then rule(t .. " > .UiFace::UICorner", r, 10) end
			end
			if o.alpha then rule(t, {BackgroundTransparency = o.alpha}, 10) end
		end
	end

	-- text: white, heavy, black stroke
	rule(".UiText", {BackgroundTransparency = 1, FontFace = "$Font", TextColor3 = "$TextColor", TextScaled = true})
	rule(".UiText::UIStroke", {Thickness = 3, Color = BLACK, LineJoinMode = Round})
	-- a TextBox (code entry, search): the style's font; put it inside a TRACK-skinned frame (added 2026-12-07)
	rule(".UiInput", {BackgroundTransparency = 1, FontFace = "$Font", TextColor3 = "$TextColor", TextScaled = true,
		PlaceholderColor3 = Color3.fromRGB(150, 146, 170)})
	rule(".UiInput::UIStroke", {Thickness = 2, Color = BLACK, LineJoinMode = Round})
	for th = 1, 5 do rule(".UiStroke" .. th .. "::UIStroke", {Thickness = th}, 10) end
	rule(".UiStroke0::UIStroke", {Enabled = false}, 20)
	rule(".UiTextShadow", {TextColor3 = BLACK}, 10)
	rule(".UiWrap", {TextScaled = false, TextWrapped = true}, 10) -- wrapped lines at the label's own TextSize (with AutomaticSize Y)
	-- tints: a gradient fill (pale top -> saturated bottom) and a dark stroke of the same hue. A TextScaled glyph
	-- covers about the middle 60 % of its label, so the gradient's ends are held outside that band.
	for name, c in Kit.TINT do
		local t = "." .. Kit.tintTag(name)
		rule(t .. "::UIGradient", {Color = Kit.seqAt({{0, c[1]}, {0.22, c[1]}, {0.48, c[2]}, {0.8, c[3]}, {1, c[3]}}), Rotation = 90}, 10)
		rule(t .. "::UIStroke", {Color = c[4]}, 10)
		rule(t .. "Shadow", {TextColor3 = c[4]}, 20)
		rule(t .. "Shadow::UIStroke", {Color = c[4]}, 10)
	end

	-- buttons and containers
	rule(".UiBtn", {AutoButtonColor = false})
	rule(".UiWindow", {BackgroundColor3 = BLACK, BorderSizePixel = 0})
	rule(".UiWindow::UICorner", {CornerRadius = UDim.new(0, 10)})
	rule(".UiWindowClear", {BackgroundTransparency = 1})
	rule(".UiClear", {BackgroundTransparency = 1}) -- HUD icon button: no tile
	rule(".UiStreak", {BackgroundColor3 = WHITE, BorderSizePixel = 0})
	rule(".UiStreak::UICorner", {CornerRadius = UDim.new(1, 0)})
	rule(".UiStreak::UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1)})})
	rule(".UiScroll", {BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 6, ScrollBarImageColor3 = WHITE, ScrollBarImageTransparency = 0.7})
	rule(".UiDim", {BackgroundColor3 = BLACK, BackgroundTransparency = 0.5, BorderSizePixel = 0})
	rule(".UiDim::UICorner", {CornerRadius = "$Radius"})

	-- images
	rule(".UiIcon", {BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit})
	rule(".UiSilhouette", {ImageColor3 = BLACK}, 10)

	local errors = {}
	for _, r in rules do if r.SelectorError ~= "" then table.insert(errors, r.Selector .. ": " .. r.SelectorError) end end
	return design, #rules, errors
end
```

## Worked example: Shop window
Side tabs on the left, window with a gold featured banner (dark item cells, old price, buy), a section of three
pass cards whose icons overflow the top edge, and a section of wide boost rows. Root 1090 x 620. Wording, prices and
icons are stand-ins.

![[Dark Candy UI Style - sample top.jpg]]
![[Dark Candy UI Style - sample scrolled.jpg]]

File: `dark_candy_ui_sample.luau`
```lua
-- Worked example: a Shop window built with the Dark Candy kit. Returns the root frame.
-- Wording, prices and icons are stand-ins.
local function buildShop(Kit, parent)
	local mk, S = Kit.mk, Kit.SKIN
	local V, H = Enum.FillDirection.Vertical, Enum.FillDirection.Horizontal
	local Left, Center = Enum.TextXAlignment.Left, Enum.VerticalAlignment.Center
	local rgb = Color3.fromRGB
	local ICON = Kit.ICON

	local root = Kit.root(parent, "Shop", UDim2.fromOffset(1090, 620))
	mk("UIPadding", {PaddingTop = UDim.new(0, 36), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 22)}, root)
	Kit.list(root, H, 14)

	-- side tabs: dark tiles outside the window, on its left
	local tabs = Kit.box(root, "SideTabs", UDim2.new(0, 92, 1, 0), 100)
	mk("UIPadding", {PaddingTop = UDim.new(0, 64)}, tabs); Kit.list(tabs, V, 12)
	Kit.tab(tabs, "Shop", UDim2.new(1, 0, 0, 92), 100, Kit.ICON.shop, "Shop", true)
	Kit.tab(tabs, "Boosts", UDim2.new(1, 0, 0, 92), 200, Kit.ICON.shield, "Boosts")
	Kit.tab(tabs, "Gifts", UDim2.new(1, 0, 0, 92), 300, Kit.ICON.gift, "Gifts")

	-- window: dark body, title and close on its corners
	local win, _, body = Kit.window(root, "Window", UDim2.new(0, 10, 1, 0), 200, {title = "Shop"})
	Kit.fill(win)
	local sf = Kit.tag(mk("ScrollingFrame", {Name = "Content", Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 5}, body), "UiScroll")
	mk("UIPadding", {PaddingTop = UDim.new(0, 40), PaddingBottom = UDim.new(0, 16), PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 22)}, sf)
	Kit.list(sf, V, 16)

	-- featured banner: title, dark item cells, old price + buy
	local feat, fc = Kit.panel(sf, "Featured", UDim2.new(1, 0, 0, 176), 100, S.BANNER_GOLD)
	mk("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 20), PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16)}, fc)
	Kit.list(fc, V, 4)
	Kit.label(fc, {Name = "Title", Size = UDim2.new(1, 0, 0, 42), Text = "Starter Pack", LayoutOrder = 100}, 4, 3, true)
	local row = Kit.fill(Kit.box(fc, "Row", UDim2.new(1, 0, 0, 50), 200)); Kit.list(row, H, 12, {VerticalAlignment = Center})
	for i, d in {{ICON.chest, "x3"}, {ICON.potion, "x2"}, {ICON.gem, "x1"}, {ICON.crown, "x1"}} do
		local cell, cc = Kit.panel(row, "Item" .. i, UDim2.fromOffset(94, 94), i * 100, S.CELL)
		mk("UIPadding", {PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 14), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)}, cc)
		Kit.icon(cc, d[1])
		Kit.label(cell, {Name = "Count", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -4, 1, -8), Size = UDim2.fromOffset(60, 28), Text = d[2], TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 7}, 3, 2)
	end
	Kit.fill(Kit.box(row, "Spacer", UDim2.new(0, 10, 1, 0), 800))
	local buy = Kit.box(row, "BuyColumn", UDim2.new(0, 220, 1, 0), 900); Kit.list(buy, V, 2, {VerticalAlignment = Enum.VerticalAlignment.Bottom})
	Kit.label(buy, {Name = "OldPrice", Size = UDim2.new(1, 0, 0, 30), RichText = true, Text = "<s>" .. Kit.ROBUX .. " 499</s>", TextColor3 = rgb(255, 60, 60), LayoutOrder = 100}, 2, 2)
	Kit.button(buy, "Buy", UDim2.new(1, 0, 0, 60), 200, S.GREEN, Kit.ROBUX .. "99")

	Kit.sectionTitle(sf, "PassesTitle", "Passes", 200, "Permanent upgrades")

	-- pass cards: unclipped slot -> card; the icon overflows the card's top edge
	local cards = Kit.box(sf, "Passes", UDim2.new(1, 0, 0, 300), 300); Kit.list(cards, H, 16)
	local defs = {
		{"FastHatch", S.CARD_BLUE, "Fast Hatch", "Hatch twice as fast!", "299", ICON.clock},
		{"AutoCollect", S.CARD_VIOLET, "Auto Collect", "Loot comes to you!", "199", Kit.ICON.magnet},
		{"TurboBoost", S.CARD_ORANGE, "Turbo Boost", "Move 50% faster!", "129", ICON.lightning},
	}
	for i, d in defs do
		local slot = Kit.fill(Kit.box(cards, d[1], UDim2.new(0, 0, 1, 0), i * 100))
		mk("UIPadding", {PaddingTop = UDim.new(0, 44)}, slot)
		local _, cc = Kit.panel(slot, "Card", UDim2.fromScale(1, 1), 0, d[2])
		mk("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 21), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}, cc)
		Kit.list(cc, V, 2)
		local area = Kit.fill(Kit.box(cc, "IconArea", UDim2.new(1, 0, 0, 40), 100))
		local icon = Kit.icon(area, d[6], {scale = 1.9})
		icon.AnchorPoint = Vector2.new(0.5, 1); icon.Position = UDim2.new(0.5, 0, 1, 8)
		Kit.label(cc, {Name = "ItemName", Size = UDim2.new(1, 0, 0, 38), Text = d[3], LayoutOrder = 200}, 3, 3, true)
		Kit.label(cc, {Name = "Desc", Size = UDim2.new(1, 0, 0, 26), Text = d[4], LayoutOrder = 300}, 2, 3)
		-- button row (Style note, "Button proportions"): 60 px buttons, side margin about 9 % of the card, gap about
		-- 18 % of the button height, gift slightly narrower than tall
		local brow = Kit.box(cc, "Buttons", UDim2.new(1, 0, 0, 68), 400)
		mk("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14)}, brow); Kit.list(brow, H, 18)
		Kit.fill((Kit.button(brow, "Buy", UDim2.new(0, 10, 1, 0), 100, S.GREEN, Kit.ROBUX .. d[5])))
		local _, gbtn = Kit.button(brow, "Gift", UDim2.new(0, 52, 1, 0), 200, S.GIFT, nil)
		local garea = Kit.box(gbtn, "IconArea", UDim2.fromScale(1, 1), 0)
		garea.ZIndex = 5
		mk("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 9), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, garea)
		Kit.icon(garea, Kit.ICON.gift)
	end

	Kit.sectionTitle(sf, "BoostsTitle", "Boosts", 400, "Use them from your backpack")

	-- boost rows: icon, title + one line, owned count + buy + gift
	local rows = {
		{"LuckBoost", S.BANNER_GREEN, "Luck Boost", "+1 luck for 3 minutes", "25", ICON.clover, 1},
		{"SuperLuck", S.BANNER_VIOLET, "Super Luck Boost", "+2 luck for 3 minutes", "35", ICON.potion, 0},
	}
	for i, d in rows do
		local _, rc = Kit.panel(sf, d[1], UDim2.new(1, 0, 0, 124), 400 + i * 100, d[2])
		mk("UIPadding", {PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 18), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 16)}, rc)
		Kit.list(rc, H, 14, {VerticalAlignment = Center})
		Kit.icon(Kit.box(rc, "IconArea", UDim2.new(0, 96, 1, 0), 100), d[6], {scale = 1.1})
		local text = Kit.fill(Kit.box(rc, "Text", UDim2.new(0, 10, 1, 0), 200)); Kit.list(text, V, 0, {VerticalAlignment = Center})
		Kit.label(text, {Name = "Title", Size = UDim2.new(1, 0, 0, 44), Text = d[3], TextXAlignment = Left, LayoutOrder = 100}, 4, 3, true)
		Kit.label(text, {Name = "Desc", Size = UDim2.new(1, 0, 0, 30), Text = d[4], TextXAlignment = Left, LayoutOrder = 200}, 3, 3)
		local right = Kit.box(rc, "BuyColumn", UDim2.new(0, 230, 1, 0), 300); Kit.list(right, V, 2, {VerticalAlignment = Center})
		Kit.label(right, {Name = "Owned", Size = UDim2.new(1, 0, 0, 26), Text = "You own: " .. d[7], LayoutOrder = 100}, 2, 2)
		local brow = Kit.box(right, "Buttons", UDim2.new(1, 0, 0, 56), 200); Kit.list(brow, H, 17)
		Kit.fill((Kit.button(brow, "Buy", UDim2.new(0, 10, 1, 0), 100, S.GREEN, Kit.ROBUX .. d[5])))
		local _, gbtn = Kit.button(brow, "Gift", UDim2.new(0, 48, 1, 0), 200, S.GIFT, nil)
		local garea = Kit.box(gbtn, "IconArea", UDim2.fromScale(1, 1), 0)
		garea.ZIndex = 5
		mk("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 9), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, garea)
		Kit.icon(garea, Kit.ICON.gift)
	end
	return root
end
return buildShop
```

## Worked example: HUD
Four roots, one per screen spot: bottom centre (three icon buttons without a tile, the main one about 30 % larger,
a red count badge), right edge (a Shop button, then two icon bars: the icon overlaps the end of a teal → blue
progress bar with a large number; a button without a progress gets no bar), left edge (currency as icon + large
stroked number, then stat chips), top centre (latest result between two white streaks, tinted by rarity with
`Kit.tint`). Built with `Kit.iconButton`, `Kit.badge`, `Kit.streak`, `Kit.iconBar` and `Kit.tint`. Wording, numbers and placement are stand-ins:
where HUD blocks sit is the owner's call per project. Built 2026-11-28 as `StarterGui.DarkCandyHudSample`
(111 instances, kept `Enabled = false`); Edit capture only, waiting for the owner's review. The first version had
a small flat-teal bar under every right-edge button: the owner found it ordinary (2026-11-28).

![[Dark Candy UI Style - hud sample.jpg]]

```lua
local gui = Kit.mk("ScreenGui", {Name = "HudGui", IgnoreGuiInset = true,
    ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets, ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, game.StarterGui)
Kit.link(gui, design)
load("dark_candy_ui_hud_sample.luau")(Kit, gui)
```

File: `dark_candy_ui_hud_sample.luau`
```lua
-- Worked example: a HUD built with the Dark Candy kit. Returns {BottomCenter, Right, Left, TopCenter}.
-- One root per screen spot (Offset size, tagged scale, AnchorPoint = the spot, Offset edge margin).
-- HUD pieces never sit on a panel: icons, stroked text, capsule bars. Wording, numbers and placement are stand-ins.
local function buildHud(Kit, parent)
	local mk, S, ICON = Kit.mk, Kit.SKIN, Kit.ICON
	local V, H = Enum.FillDirection.Vertical, Enum.FillDirection.Horizontal
	local Left = Enum.TextXAlignment.Left
	local VA, HA = Enum.VerticalAlignment, Enum.HorizontalAlignment
	local roots = {}

	-- bottom centre: three action buttons, the main one in the middle and about 30 % larger
	local bottom = Kit.hudRoot(parent, "BottomCenter", UDim2.fromOffset(470, 180), Vector2.new(0.5, 1), UDim2.new(0.5, 0, 1, -18))
	mk("UIPadding", {PaddingBottom = UDim.new(0, 8)}, bottom)
	Kit.list(bottom, H, 30, {VerticalAlignment = VA.Bottom, HorizontalAlignment = HA.Center})
	local _, bag = Kit.iconButton(bottom, "Backpack", UDim2.fromOffset(120, 120), 100, ICON.backpack, "Backpack", 32)
	Kit.badge(bag, "3")
	Kit.iconButton(bottom, "Roll", UDim2.fromOffset(160, 160), 200, ICON.dice, "Roll", 44)
	Kit.iconButton(bottom, "Upgrade", UDim2.fromOffset(120, 120), 300, ICON.arrowUp, "Upgrade", 32)
	roots.BottomCenter = bottom

	-- right edge: a shop button, then icon + bar pairs (ref 44) for the two things that have a progress.
	-- The icon sits at the screen edge and overlaps the bar's end; a button without a progress gets no bar.
	local right = Kit.hudRoot(parent, "Right", UDim2.fromOffset(210, 320), Vector2.new(1, 0.5), UDim2.new(1, -18, 0.45, 0))
	Kit.list(right, V, 16, {VerticalAlignment = VA.Center, HorizontalAlignment = HA.Right})
	Kit.iconButton(right, "Shop", UDim2.fromOffset(92, 92), 100, ICON.cart, "Shop", 28)
	Kit.iconBar(right, "Rebirth", UDim2.fromOffset(210, 88), 200, ICON.rebirth, 0.6, "6/10", {iconSide = "Right"})
	Kit.iconBar(right, "Index", UDim2.fromOffset(210, 88), 300, ICON.index, 0.93, "70/75", {iconSide = "Right"})
	roots.Right = right

	-- left edge: currency as an icon and a large stroked number (no panel), then small stat chips
	local left = Kit.hudRoot(parent, "Left", UDim2.fromOffset(250, 230), Vector2.new(0, 0.5), UDim2.new(0, 18, 0.45, 0))
	Kit.list(left, V, 6, {VerticalAlignment = VA.Center})
	for i, d in {{"Coins", ICON.coin, "14.0K"}, {"Gems", ICON.gem, "128"}} do
		local row = Kit.box(left, d[1], UDim2.new(1, 0, 0, 62), i * 100)
		Kit.list(row, H, 8, {VerticalAlignment = VA.Center})
		Kit.icon(Kit.box(row, "IconArea", UDim2.fromOffset(60, 60), 100), d[2])
		Kit.fill(Kit.label(row, {Name = "Value", Size = UDim2.new(0, 10, 0, 50), Text = d[3], TextXAlignment = Left, LayoutOrder = 200}, 4, 2, true).Parent)
	end
	local chips = Kit.box(left, "Stats", UDim2.new(1, 0, 0, 78), 300)
	mk("UIPadding", {PaddingTop = UDim.new(0, 8)}, chips)
	Kit.list(chips, H, 12, {VerticalAlignment = VA.Top})
	Kit.iconButton(chips, "Luck", UDim2.fromOffset(64, 64), 100, ICON.clover, "x2.1", 26)
	Kit.iconButton(chips, "Speed", UDim2.fromOffset(64, 64), 200, ICON.clock, "3.00s", 26)
	roots.Left = left

	-- top centre: the latest result, a thin white streak on each side. Rarity = the tint of the number (Kit.tint).
	local top = Kit.hudRoot(parent, "TopCenter", UDim2.fromOffset(560, 92), Vector2.new(0.5, 0), UDim2.new(0.5, 0, 0, 16))
	Kit.list(top, V, 0, {HorizontalAlignment = HA.Center})
	local line = Kit.box(top, "Result", UDim2.new(1, 0, 0, 56), 100)
	Kit.list(line, H, 14, {VerticalAlignment = VA.Center, HorizontalAlignment = HA.Center})
	Kit.streak(line, "StreakLeft", UDim2.fromOffset(130, 5), 100)
	Kit.tint(Kit.label(line, {Name = "Odds", Size = UDim2.fromOffset(230, 56), Text = "1 / 415", LayoutOrder = 200}, 4, 2, true), Kit.RARITY_TINT.Rare)
	Kit.streak(line, "StreakRight", UDim2.fromOffset(130, 5), 300)
	Kit.label(top, {Name = "ItemName", Size = UDim2.new(1, 0, 0, 32), Text = "Frost Slime", LayoutOrder = 200}, 3, 2)
	roots.TopCenter = top
	return roots
end
return buildHud
```

## Worked example: Index (list screen)
Side tabs, a window whose left side is a scrolling grid of item cells with an icon bar under it, and whose right
side is a detail panel plus a rewards panel with a grey (unavailable) Claim button. Root 1160 x 640. Layout after
ref 06. Built 2026-11-28 as `StarterGui.DarkCandyListSample` (382 instances, kept `Enabled = false`); Edit
capture only; look approved by the owner 2026-11-28. Item art is a stand-in (the style's function icons): real item art
is a different family (3D renders with the outline).

![[Dark Candy UI Style - list sample.jpg]]

- **One template, many looks**: the grid holds a hidden `CellTemplate` (`Kit.itemCell`). Game code clones it and
  changes the clone by tags only: `UiSelected` on `Btn` (white outline), `UiSilhouette` on `Icon` (not found yet,
  with the title `???`), and the tint tag on `Odds` (`Kit.tint`). Not run in a playtest for this style; the same
  mechanism was measured for the Classic kit ([[StarterGui UI Build Workflow]]).
- The cell's art fills the cell; the name overlaps its top and the number its bottom right, as in the references.
- `Kit.iconBar` with a `caption` is the "Unlocks needed" bar of ref 44.

File: `dark_candy_ui_list_sample.luau`
```lua
-- Worked example: an Index window (a list screen) built with the Dark Candy kit. Returns the root frame.
-- Side tabs, a scrolling grid of item cells (name, icon, tinted odds; selected = white outline; unknown = black
-- silhouette named "???"), an icon bar under the grid, and a detail column on the right.
-- Game code fills the grid by cloning "CellTemplate" and swapping tags (Kit.itemCell lists them).
-- Wording, numbers and item art are stand-ins (the items are the style's function icons).
local function buildIndex(Kit, parent)
	local mk, S, ICON = Kit.mk, Kit.SKIN, Kit.ICON
	local V, H = Enum.FillDirection.Vertical, Enum.FillDirection.Horizontal
	local VA, HA = Enum.VerticalAlignment, Enum.HorizontalAlignment
	local Left = Enum.TextXAlignment.Left

	local root = Kit.root(parent, "Index", UDim2.fromOffset(1160, 640))
	mk("UIPadding", {PaddingTop = UDim.new(0, 36), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 22)}, root)
	Kit.list(root, H, 14)

	-- side tabs: one per collection
	local tabs = Kit.box(root, "SideTabs", UDim2.new(0, 92, 1, 0), 100)
	mk("UIPadding", {PaddingTop = UDim.new(0, 10)}, tabs); Kit.list(tabs, V, 12)
	for i, d in {{"Basic", ICON.egg, true}, {"Big", ICON.paw}, {"Shiny", ICON.star}, {"Dark", ICON.skull}} do
		Kit.tab(tabs, d[1], UDim2.new(1, 0, 0, 92), i * 100, d[2], d[1], d[3])
	end

	local win, _, body = Kit.window(root, "Window", UDim2.new(0, 10, 1, 0), 200, {title = "Index"})
	Kit.fill(win)
	local content = mk("Frame", {Name = "Content", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 5}, body)
	mk("UIPadding", {PaddingTop = UDim.new(0, 30), PaddingBottom = UDim.new(0, 18), PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18)}, content)
	Kit.list(content, H, 16)

	-- left column: the grid, then the progress toward the reward
	local leftCol = Kit.fill(Kit.box(content, "Main", UDim2.new(0, 10, 1, 0), 100)); Kit.list(leftCol, V, 12)
	local gridPanel, gc = Kit.panel(leftCol, "GridPanel", UDim2.new(1, 0, 0, 10), 100, S.DETAIL)
	Kit.fill(gridPanel)
	mk("UIPadding", {PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 6)}, gc)
	local sf = Kit.tag(mk("ScrollingFrame", {Name = "Cells", Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 5}, gc), "UiScroll")
	mk("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 12)}, sf)
	local CELL = UDim2.fromOffset(116, 122)
	mk("UIGridLayout", {CellSize = CELL, CellPadding = UDim2.fromOffset(12, 12), SortOrder = Enum.SortOrder.LayoutOrder}, sf)
	local items = {
		{"Eggy", ICON.egg, "1/3", "GREY"}, {"Finn", ICON.fish, "1/5", "GREY"}, {"Boomer", ICON.bomb, "1/8", "LIME"},
		{"Brew", ICON.potion, "1/11", "LIME"}, {"Shard", ICON.gem, "1/35", "MINT"}, {"Regal", ICON.crown, "1/57", "MINT"},
		{"Bones", ICON.skull, "1/103", "SKY"}, {"Zoom", ICON.rocket, "1/160", "SKY"}, {"Twinkle", ICON.star, "1/263", "SKY", true},
		{"Lovey", ICON.heart, "1/415", "SKY"}, {"Champ", ICON.trophy, "1/719", "LAVENDER"}, {"Latch", ICON.key, "1/1.26K", "LAVENDER", true},
		{"Slash", ICON.sword, "1/2.39K", "LAVENDER", true}, {"Guard", ICON.shield, "1/4.27K", "PEACH", true}, {"Ding", ICON.bell, "1/7.77K", "PEACH", true},
		{"Blaze", ICON.fire, "1/13.9K", "PEACH", true}, {"Puff", ICON.cloud, "1/21.5K", "PEACH", true}, {"Hero", ICON.medal, "1/86.1K", "GOLD", true},
		{"Flex", ICON.muscle, "1/102K", "GOLD", true}, {"Spark", ICON.wand, "1/538K", "AQUA", true},
	}
	for i, d in items do
		Kit.itemCell(sf, d[1], CELL, i * 100, {title = d[1], image = d[2], odds = d[3], tint = d[4], unknown = d[5], selected = i == 1})
	end
	-- the template game code clones (hidden; a grid layout skips invisible children)
	local template = Kit.itemCell(sf, "CellTemplate", CELL, 0, {title = "Name", image = "", odds = "1/1"})
	template.Visible = false

	Kit.iconBar(leftCol, "Unlocks", UDim2.new(1, 0, 0, 92), 200, ICON.index, 10 / 15, "10/15", {barHeight = 48, caption = "Unlocks needed:"})

	-- right column: the selected item, then the reward for the next milestone
	local rightCol = Kit.box(content, "Side", UDim2.new(0, 290, 1, 0), 200); Kit.list(rightCol, V, 14)
	local _, dc = Kit.panel(rightCol, "Detail", UDim2.new(1, 0, 0, 10), 100, S.DETAIL)
	Kit.fill(dc.Parent)
	mk("UIPadding", {PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}, dc)
	Kit.list(dc, V, 2, {HorizontalAlignment = HA.Center})
	Kit.icon(Kit.fill(Kit.box(dc, "IconArea", UDim2.new(1, 0, 0, 40), 100)), ICON.egg)
	Kit.label(dc, {Name = "ItemName", Size = UDim2.new(1, 0, 0, 38), Text = "Eggy", LayoutOrder = 200}, 3, 3, true)
	Kit.tint(Kit.label(dc, {Name = "Odds", Size = UDim2.new(1, 0, 0, 34), Text = "1 / 3", LayoutOrder = 300}, 3, 2, true), "GREY")
	local stats = Kit.box(dc, "Stats", UDim2.new(1, 0, 0, 40), 400)
	Kit.list(stats, H, 18, {VerticalAlignment = VA.Center, HorizontalAlignment = HA.Center})
	for i, d in {{"Power", ICON.muscle, "4"}, {"Health", ICON.heart, "10"}} do
		local st = Kit.box(stats, d[1], UDim2.fromOffset(92, 38), i * 100); Kit.list(st, H, 6, {VerticalAlignment = VA.Center})
		Kit.icon(Kit.box(st, "IconArea", UDim2.fromOffset(38, 38), 100), d[2])
		Kit.label(st, {Name = "Value", Size = UDim2.fromOffset(48, 34), Text = d[3], TextXAlignment = Left, LayoutOrder = 200}, 3, 2)
	end

	local _, rc = Kit.panel(rightCol, "Rewards", UDim2.new(1, 0, 0, 196), 200, S.DETAIL)
	mk("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14)}, rc)
	Kit.list(rc, V, 6, {HorizontalAlignment = HA.Center})
	Kit.label(rc, {Name = "Title", Size = UDim2.new(1, 0, 0, 24), Text = "Rewards:", TextXAlignment = Left, LayoutOrder = 100}, 2, 2)
	local rrow = Kit.box(rc, "Items", UDim2.new(1, 0, 0, 76), 200); Kit.list(rrow, H, 12, {HorizontalAlignment = HA.Center})
	for i, d in {{ICON.potion, "x1"}, {ICON.clover, "+5%"}, {ICON.coin, "+5%"}} do
		local cell, cc = Kit.panel(rrow, "Item" .. i, UDim2.fromOffset(76, 76), i * 100, S.CELL)
		mk("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7)}, cc)
		Kit.icon(cc, d[1])
		Kit.label(cell, {Name = "Count", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -3, 1, -6), Size = UDim2.fromOffset(64, 24), Text = d[2], TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 7}, 3, 2)
	end
	-- not reached yet: the grey (unavailable) button; game code swaps the skin tag to GREEN when it can be claimed
	Kit.button(rc, "Claim", UDim2.new(1, -20, 0, 52), 300, S.LOCKED, "Claim", 5)
	return root
end
return buildIndex
```

## Facts specific to this look
- A tint on a label made with `shadow = true` is written on the returned white copy, never in the `props`: there
  it lands on the outer black copy too, and a written colour beats the sheet's black.
- Built in the sandbox place on 2026-11-27 as `StarterGui.DarkCandyShopSample` (292 instances, no real UICorner /
  UIStroke / UIGradient: all of the look comes from the sheet). Structure check passed (Offset root, tagged scale
  with Min / Max, ScreenGui settings).
- The gradient bands are fractions of the surface's height, so a lip is thicker on a taller surface. That is why
  buttons, cards, banners and cells each have their own key set; a new shape far outside those sizes needs its own.
- Free Creator Store function icons differ in how much empty margin they carry (the magnet came out small beside
  the others): the game's own icon set should share one frame size and fill 85-90 % of it.

- Surfaces follow [[Dark Candy UI Style]] "Surfaces are shaded in two directions" and "Button proportions".
  Measured on a Studio capture against ref 16 (saturation): card side edges 61-64 (reference 60-65), centre
  27-32 (23-29), top edge 70 (69), bottom edge 75 (78); green button top row 92 → 65 at the centre (84 → 62),
  lower row 94 → 85 (100 → 86).
- Inset shadow values that gave this: card `BlurRadius 0.4` (of the shorter side), `Spread (0.1, 0.12)`, edge
  colours at S 0.82 over a pale centre at S 0.26; button `BlurRadius 0.63`, `Spread (10 px, 0.2)`,
  `Offset (0, -0.26)` (shifted up, so the saturated band is thicker at the bottom), edge S 0.88-1 over a centre
  at S 0.5. At the very edge a blurred inset shadow is only about half strength: the edge colours are written more
  saturated than the edge should look, and `Spread` pushes the full-strength zone inward.
- **Banners and rows** (measured on refs 07 and 13, 2026-11-27): a wide surface needs a different falloff in each
  direction, which one inset shadow cannot give. So `bannerSkin` uses two things: the face's own **horizontal**
  gradient (S 0.75 → 0.29 → 0.75, the 5th `inset` field) and an inset shadow for top and bottom only (X spread
  -0.13 pushes it out of the sides; blur 42 px, Y spread 48 px, offset -14 px, in px because the bands keep their
  depth on rows and tall banners alike). Test surface against the reference row, centre column top to bottom:
  71 57 41 31 33 49 77 90 (reference 67 57 41 31 31 50 73 87); side edge 87 83 78 74 75 81 92 96 (90 83 77 74 75
  79 92 100).
- **Soft shadow under a coloured button**: `Kit.button` tags the `Btn` with `UiCast`, and the sheet draws a
  `UIShadow` from it (`.UiCast::UIShadow`: black, Transparency 0.68, BlurRadius 9 px, Offset 6 px down, Spread
  -8 px in X so it does not show beside the outline). No instance, soft on every side, follows the corners.
  Measured: value 77 → 91 over 7 px under the buy button (reference 77 → 96). Left out for a skin without glow
  and with `flat = true` (the window's Close button): on the dark body it shows as a smudge. The first version
  was a 9 px frame with a transparency gradient: the owner found it too visible and too square (2026-11-27).
- Not matched yet: the reference card darkens toward its bottom **corners and side edges** only (value ~80 at
  the sides, ~97 in the middle of the bottom edge); the kit darkens the whole bottom edge evenly.
- Not built: banners checked against a reference (their glow
  values are a guess), own Robux / gift icons (the gift icon is a Creator Store stand-in).

## Changelog
- 2026-12-12: status updated: in use in one game since 2026-12-03, not formally registered; open items listed.
- 2026-12-08: sheet rule `.UiWrap` (TextScaled off, TextWrapped on, priority 10): text that wraps at a fixed TextSize
  and grows with AutomaticSize Y (paragraphs, bullet lines; `.UiText` alone always scales).
- 2026-11-28: Index list sample (`dark_candy_ui_list_sample.luau`). Kit: `itemCell`, `caption` option on
  `iconBar`, 15 more `Kit.ICON` entries. No sheet change (linked to the existing `Design`).
- 2026-11-28: owner's review of the HUD sample (text not studied, bars too ordinary). `Kit.TINT` + `Kit.tint`
  (gradient text with a same-hue stroke; replaces `Kit.RARITY_TEXT`), `Kit.RARITY_TINT`; `TRACK` is now a raised
  capsule, new fill skin `BAR` (teal → blue, left to right), `Kit.progress` draws a large number, new
  `Kit.iconBar` (icon overlapping the bar's end, ref 44). HUD sample: right column = Shop button + two icon bars.
  Sheet rebuilt (277 rules, no selector errors) and HUD sample rebuilt from these files; owner review pending.
- 2026-11-28: HUD sample (`dark_candy_ui_hud_sample.luau`). Kit: `iconButton`, `badge`, `streak`, skin `BADGE`,
  six more `Kit.ICON` entries, `textPad` argument on `progress`. Sheet: `.UiClear`, `.UiStreak` (203 rules, no
  selector errors). Sheet rebuilt in the sandbox place; the Shop sample was not rebuilt.
- 2026-11-27: `Kit.ICON.shop` = the front-handle basket (owner's pick); the live sample's Shop tab switched in place.
- 2026-11-27: `Kit.ICON` and the sample builder use only own icons (basket added for the Shop tab); a rebuild
  now gives the same icons as the live sample. The edited builder was not re-run.
- 2026-11-27: the live Shop sample now shows only own icons (set v5 / v6), switched **in place** on the instances:
  tabs Cash / Shield / Gift, cards Clock / Magnet / Lightning (icon scale 1.9), featured cells Chest / Potion /
  Gem / Crown, rows Clover (no stem) / Potion. (The builder files were updated to the same ids the same day.)
- 2026-11-27: `Kit.ICON.gift` points at the set v5 gift (image id of the uploaded gift icon); the sample's six gift labels
  were switched in place. The other `Kit.ICON` entries are still Creator Store placeholders.
- 2026-11-27: `Kit.ICON.gift` is now the style's own gift icon (uploaded with the owner's go-ahead;
  ids are per creator). Sample rebuilt (292 instances).
- 2026-11-27: `bannerSkin` rebuilt from measurements of refs 07 / 13 (horizontal face gradient + top / bottom
  inset shadow). Sheet rebuilt; the sample was not rebuilt.
- 2026-11-27: two-direction shading moved from a glow image to an inset `UIShadow` with a gradient (skin field
  `inset` replaces `glow`; `Shade` / `Glow` instances and `Kit.IMG` removed). Sheet and sample rebuilt.
- 2026-11-27: the soft shadow under buttons is now a styled `UIShadow` (tag `UiCast`) instead of a `SoftShade`
  frame. Sheet and sample rebuilt.
- 2026-11-27: `SoftShade` under coloured buttons (`flat` argument leaves it out). Sheet and sample rebuilt.
- 2026-11-27: card glow = two stacked layers on a flatter base, measured against ref 16. Sheet and sample rebuilt.
- 2026-11-27: button lip changed from a hard 3 px step to a soft fade over the last 6 % (owner: the hard step
  read as a grey line). Sheet rebuilt; the sample was not rebuilt.
- 2026-11-27: surfaces rebuilt as backing + `Face` (skin field `drop` replaces `band`), after the owner saw the
  bottom corners squared off by the in-gradient shadow band. Sheet and sample rebuilt.
- 2026-11-27: glow layer (`Shade` / `Glow`), `cardSkin` / `buttonSkin` / `bannerSkin`, button outline 3.5 and
  radius 4, card outline 7, price label filling the button with a lower black copy, button row proportions in the
  sample. Sheet and sample rebuilt in the sandbox place.
- 2026-11-27: created with the first Shop sample.

## Related
- [[UI]]
- [[Dark Candy UI Style]]: the look this kit builds
- [[UI Styles]]: the style list and how a style is added
- [[StarterGui UI Build Workflow]]: the method, loading files, checking the result
- [[Classic Stud UI Kit]]: the kit this one mirrors
