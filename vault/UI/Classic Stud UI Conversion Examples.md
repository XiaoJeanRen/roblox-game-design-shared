---
type: workflow
status: verified 2026-11-25 (all four builders loaded from a file and built in the sandbox place)
updated: 2026-11-25
---

# Classic Stud UI Conversion Examples

How to turn a UI from **another style** into [[Classic Stud UI Style]], using a screenshot as the only input, with
four worked conversions built with [[Classic Stud UI Kit]]. Read this when the owner gives a reference image in a
different style and asks for "the same screen in our Classic style".

## Method
(The style-neutral version of these steps, for any target style, is in [[UI Styles]].)
1. **Read the source as a layout, not as a look.** List its blocks top to bottom / left to right (header, prompt,
   input, list rows, banner, buttons, side panels), their order, rough proportions and every piece of wording.
   That is what is kept.
2. **Drop the source's skin entirely**: its colours, flat or glassy panels, fonts, borders, rounded pills, themed
   frame art (pumpkins, branches, wood). None of it carries over.
3. **Map each block to a kit piece**:
   | Source block | Kit piece |
   |---|---|
   | Window with title + close | `Kit.window` (header skin by theme, `titleInset` + an icon on the root if the source has a header icon) |
   | Extra header button | `Kit.button` in the window's `Right` box (4th return value) |
   | Plain coloured panel / section | `Kit.panel` with a bright skin |
   | Dark inset area, list container, item cell | `Kit.skin` with `TRACK` |
   | List row | `Kit.panel` with `ROW`; a gold `inner` marks the selected row |
   | Text field | `Kit.input` |
   | Round player picture | `Kit.avatar` (+ `Kit.headshot(userId)`) |
   | Any bar (XP, stats, requirement) | `Kit.progress`, fill colour by meaning |
   | Rating | `Kit.stars` |
   | Blocks around a 3D view, or HUD pieces | one `Kit.hudRoot` per block |
   | Translucent info box | `Kit.skin` with `POPUP` |
4. **Pick colours by meaning, not from the source**: confirm / buy / select / play = `GREEN`, close = `RED`,
   secondary = `GIFT` / `PINK`, locked = `LOCKED`, neutral containers dark. The header colour may echo the source's
   theme (a purple shop keeps a purple header) because it carries no meaning.
5. **Add what the style needs and the source lacks**: stud texture on every surface, double borders, heavy stroked
   text, a sunburst behind featured items, glints on the main button.
6. **Leave out what needs art the vault does not have** (themed frames, illustrations) and say so. Use the group's
   item icons or `Kit.ICON` as stand-ins.
7. Build, capture, compare with the source side by side: same blocks, same order, same wording.

## Results
| Source | Converted |
|---|---|
| ![[Classic Stud UI Conversion - gift source.webp]] | ![[Classic Stud UI Conversion - gift result.jpg]] |
| ![[Classic Stud UI Conversion - robux menu source.webp]] | ![[Classic Stud UI Conversion - robux menu result.jpg]] |
| ![[Classic Stud UI Conversion - classes source.webp]] | ![[Classic Stud UI Conversion - classes result.jpg]] |
| ![[Classic Stud UI Conversion - how to play source.webp]] | ![[Classic Stud UI Conversion - how to play result.jpg]] |

What each one exercised:
- **Send a Gift**: header icon over the header's left end, text input, scrolling list of player rows (round
  headshot with online dot, two-line name, action button), hint line.
- **Robux Menu**: extra header button, a five-step chain (cell + caption + button, arrows between), a wide rainbow
  banner with text and price on the left and overlapping item art on the right, struck-through old price.
- **Classes**: four separate roots around a 3D view (list window without a close button, detail window with a
  level badge + tabs + XP bar, stat bars, price button, corner currency), star ratings, a selected row.
- **How to play**: header-less see-through box, three picture cards with coloured-keyword captions, one big button.

## Lessons from these four
General lessons (TextScaled line breaks, overlapping edge blocks, headshot URLs) moved to
[[StarterGui UI Build Workflow]]. Specific to these builds:
- In the Classes screen the side blocks sit at Y scale 0.45 so they clear the bottom-corner currency.
- The source's 3D character, world art and photos are not UI: the centre is left empty, and picture cards use an
  item icon on a bright card with a sunburst.

## Builders
One file returning `{Gift, RobuxMenu, Classes, HowToPlay}`; each takes `(Kit, screenGui)` and returns its roots.
Run it the way the Kit note's "How to use" describes (build the sheet, `Kit.link` each ScreenGui to it).

File: `classic_ui_convert.luau`
```lua
-- Conversion examples: four screens from other UI styles rebuilt in the Classic Stud style.
-- The source layout (blocks, order, proportions, wording) is kept; every surface, text and button is the kit's.
local V, H = Enum.FillDirection.Vertical, Enum.FillDirection.Horizontal
local LEFT, RIGHT = Enum.TextXAlignment.Left, Enum.TextXAlignment.Right
local CENTER, MIDDLE = Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center
local rgb = Color3.fromRGB
local ICON = { -- item icons: NOT RUNNABLE AS IS: put your own uploaded image ids here (ids are per creator)
	Uncommon = "rbxassetid://<your asset id>", Rare = "rbxassetid://<your asset id>", Epic = "rbxassetid://<your asset id>",
	Legendary = "rbxassetid://<your asset id>", Mythic = "rbxassetid://<your asset id>", Divine = "rbxassetid://<your asset id>",
	Star = "rbxassetid://<your asset id>", Gem = "rbxassetid://<your asset id>", Trophy = "rbxassetid://<your asset id>",
	Safe = "rbxassetid://<your asset id>", Arcade = "rbxassetid://<your asset id>", Jet = "rbxassetid://<your asset id>",
}
local Convert = {}

local function content(Kit, body, pad, gap, props)
	local c = Kit.mk("Frame", {Name = "Content", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 5}, body)
	Kit.pad(c, pad); Kit.list(c, V, gap, props)
	return c
end
local function scroller(Kit, parent, pad, gap)
	local sf = Kit.tag(Kit.mk("ScrollingFrame", {Name = "Content", Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 5}, parent), "UiScroll")
	Kit.pad(sf, pad, pad + 6); Kit.list(sf, V, gap)
	return sf
end
-- icon that overlaps the left end of a window header (sits on the unclipped root)
local function headerIcon(Kit, root, image)
	return Kit.icon(Kit.mk("Frame", {Name = "HeaderIcon", BackgroundTransparency = 1, Position = UDim2.fromOffset(-16, -26), Size = UDim2.fromOffset(116, 116), ZIndex = 20}, root), image)
end

-- 1) "Send a Gift": pick a player (source: dark purple Halloween popup)
function Convert.Gift(Kit, gui)
	local S = Kit.SKIN
	local root = Kit.root(gui, "SendGift", UDim2.fromOffset(600, 580))
	local _, _, body = Kit.window(root, "Window", UDim2.fromScale(1, 1), 0, {title = "Send a Gift", header = S.HEADER_PURPLE, headerHeight = 72, titleInset = 100})
	headerIcon(Kit, root, Kit.ICON.gift)
	local c = content(Kit, body, 14, 8)
	Kit.label(c, {Name = "Prompt", Size = UDim2.new(1, 0, 0, 30), Text = "Choose a player in this server", TextXAlignment = LEFT, LayoutOrder = 100}, 3, 2)
	Kit.input(c, "Search", UDim2.new(1, 0, 0, 50), 200, "Search name or @username")
	local listPanel = Kit.fill(Kit.skin(Kit.mk("Frame", {Name = "Players", Size = UDim2.new(1, 0, 0, 100), LayoutOrder = 300}, c), S.TRACK))
	local sf = scroller(Kit, listPanel, 8, 8)
	for i, p in {{"Builder", "builderman", 156}, {"Roblox", "Roblox", 1}, {"Shedletsky", "Shedletsky", 261}} do
		local _, rc = Kit.panel(sf, "Player" .. i, UDim2.new(1, 0, 0, 76), i * 100, S.ROW)
		Kit.pad(rc, 8, 12); Kit.list(rc, H, 10, {VerticalAlignment = MIDDLE})
		Kit.avatar(rc, "Avatar", 58, 100, Kit.headshot(p[3]), true)
		local names = Kit.fill(Kit.box(rc, "Names", UDim2.new(0, 10, 1, 0), 200)); Kit.list(names, V, 0, {VerticalAlignment = MIDDLE})
		Kit.label(names, {Name = "DisplayName", Size = UDim2.new(1, 0, 0, 30), Text = p[1], TextXAlignment = LEFT, LayoutOrder = 100}, 3, 2)
		Kit.label(names, {Name = "Username", Size = UDim2.new(1, 0, 0, 22), Text = "@" .. p[2], TextColor3 = rgb(196, 190, 216), TextXAlignment = LEFT, LayoutOrder = 200}, 2, 2)
		Kit.button(rc, "Select", UDim2.fromOffset(132, 48), 300, S.GREEN, "SELECT")
	end
	Kit.label(c, {Name = "Hint", Size = UDim2.new(1, 0, 0, 26), Text = "Pick a player, then choose a gift in the shop.", LayoutOrder = 400}, 2, 3)
	return {root}
end

-- 2) "Robux Menu": a step-chain pack and an all-passes banner (source: purple checker shop)
function Convert.RobuxMenu(Kit, gui)
	local S, mk = Kit.SKIN, Kit.mk
	local root = Kit.root(gui, "RobuxMenu", UDim2.fromOffset(880, 600))
	local _, _, body, right = Kit.window(root, "Window", UDim2.fromScale(1, 1), 0, {title = "Robux Menu", header = S.HEADER_PURPLE, headerHeight = 72, titleInset = 104})
	headerIcon(Kit, root, Kit.ICON.shop)
	Kit.button(right, "SendGift", UDim2.fromOffset(200, 50), 100, S.PINK, "SEND GIFT")
	local sf = scroller(Kit, body, 12, 10)

	-- Forever Pack: five steps joined by arrows
	local _, pc = Kit.panel(sf, "ForeverPack", UDim2.new(1, 0, 0, 250), 100, S.PURPLE)
	Kit.pad(pc, 12); Kit.list(pc, V, 6)
	local top = Kit.box(pc, "Top", UDim2.new(1, 0, 0, 44), 100); Kit.list(top, H, 8, {VerticalAlignment = MIDDLE})
	Kit.fill(Kit.label(top, {Name = "Title", Size = UDim2.new(0, 10, 1, 0), Text = "FOREVER PACK", TextXAlignment = LEFT, LayoutOrder = 100}, 4, 2, true).Parent)
	Kit.label(top, {Name = "Timer", Size = UDim2.new(0, 290, 0, 36), Text = "Resets in 11:28:20", TextXAlignment = RIGHT, LayoutOrder = 200}, 3, 2)
	local chain = Kit.fill(Kit.box(pc, "Chain", UDim2.new(1, 0, 0, 50), 200)); Kit.list(chain, H, 6, {HorizontalAlignment = CENTER, VerticalAlignment = MIDDLE})
	local steps = {{"3x Uncommon", ICON.Uncommon, Kit.ROBUX .. " 30"}, {"1x Rare", ICON.Rare, "FREE"}, {"1x Epic", ICON.Epic, "FREE"}, {"1x Legendary", ICON.Legendary, "FREE"}, {"1x Mythic", ICON.Mythic, "FREE"}}
	for i, d in steps do
		if i > 1 then Kit.label(chain, {Name = "Arrow" .. i, Size = UDim2.fromOffset(26, 44), Text = ">", LayoutOrder = i * 100 - 50}, 3, 0) end
		local step = Kit.box(chain, "Step" .. i, UDim2.new(0, 124, 1, 0), i * 100); Kit.list(step, V, 6)
		local cell = Kit.fill(Kit.skin(mk("Frame", {Name = "Cell", Size = UDim2.new(1, 0, 0, 40), LayoutOrder = 100}, step), S.TRACK))
		Kit.rays(cell, UDim2.fromScale(0.5, 0.42), 150, Kit.IMG.sunburstSoft, 0.75, 0.7)
		Kit.icon(mk("Frame", {Name = "IconArea", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, -24), ZIndex = 5}, cell), d[2], {scale = 0.9})
		Kit.label(cell, {Name = "Caption", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -3), Size = UDim2.new(1, -6, 0, 24), Text = d[1], ZIndex = 7}, 2, 3)
		local bs = Kit.box(step, "ButtonRow", UDim2.new(1, 0, 0, 44), 200); Kit.pad(bs, 3)
		Kit.button(bs, "Claim", UDim2.fromScale(1, 1), 0, S.GREEN, d[3], 5)
	end

	-- Every Gamepass: wide banner, text and price left, art right
	local banner, bc = Kit.panel(sf, "EveryGamepass", UDim2.new(1, 0, 0, 236), 200, S.RAINBOW)
	Kit.rays(banner, UDim2.fromScale(0.8, 0.6), 520, Kit.IMG.sunburstSoft)
	Kit.pad(bc, 14); Kit.list(bc, H, 10)
	local textCol = Kit.fill(Kit.box(bc, "Text", UDim2.new(0, 10, 1, 0), 100)); Kit.list(textCol, V, 2)
	Kit.label(textCol, {Name = "Title", Size = UDim2.new(1, 0, 0, 46), Text = "Every Gamepass", TextColor3 = rgb(150, 255, 236), TextXAlignment = LEFT, LayoutOrder = 100}, 4, 2, true)
	Kit.label(textCol, {Name = "Desc", Size = UDim2.new(1, 0, 0, 30), Text = "Unlocks every game pass!", TextXAlignment = LEFT, LayoutOrder = 200}, 3, 2)
	Kit.fill(Kit.box(textCol, "Spacer", UDim2.new(1, 0, 0, 4), 300))
	local buyRow = Kit.box(textCol, "BuyRow", UDim2.new(1, 0, 0, 66), 400); Kit.pad(buyRow, 3)
	Kit.button(buyRow, "Buy", UDim2.new(0, 260, 1, 0), 0, S.GREEN, "Only " .. Kit.ROBUX .. " 800")
	Kit.label(textCol, {Name = "OldPrice", Size = UDim2.new(0, 260, 0, 26), RichText = true, Text = "<s>" .. Kit.ROBUX .. " 1,768</s>", TextColor3 = rgb(255, 60, 60), LayoutOrder = 500}, 2, 2)
	local art = Kit.box(bc, "Art", UDim2.new(0, 300, 1, 0), 200)
	Kit.label(art, {Name = "Count", AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.fromOffset(170, 36), Text = "6 PASSES", TextXAlignment = RIGHT, ZIndex = 9}, 3, 2)
	for i, d in {{ICON.Legendary, 0.3, 0.62, 150}, {ICON.Divine, 0.72, 0.66, 150}, {ICON.Trophy, 0.5, 0.56, 170}} do
		local a = mk("Frame", {Name = "Item" .. i, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(d[2], d[3]), Size = UDim2.fromOffset(d[4], d[4]), ZIndex = 5 + i}, art)
		Kit.icon(a, d[1])
	end
	return {root}
end

-- 3) "Classes": list left, detail right, price bottom, currency corner (source: flat brown panels around a 3D character)
function Convert.Classes(Kit, gui)
	local S, mk = Kit.SKIN, Kit.mk
	local M = 16
	-- LEFT: class list
	-- side blocks sit a little above centre so they clear the bottom-corner currency
	local left = Kit.hudRoot(gui, "ClassList", UDim2.fromOffset(400, 560), Vector2.new(0, 0.5), UDim2.new(0, M, 0.45, 0))
	local _, _, lbody = Kit.window(left, "Window", UDim2.fromScale(1, 1), 0, {title = "Classes", header = S.ORANGE, headerHeight = 64, titleInset = 76, noClose = true})
	Kit.icon(mk("Frame", {Name = "HeaderIcon", BackgroundTransparency = 1, Position = UDim2.fromOffset(4, -4), Size = UDim2.fromOffset(72, 72), ZIndex = 20}, left), ICON.Gem, {tint = rgb(90, 200, 255)})
	local lc = content(Kit, lbody, 10, 8)
	for i, d in {{"Runner", 2, 156}, {"Fishman", 2, 1}, {"Fisherman", 2, 261}, {"Hauler", 3, 156}} do
		local row, rc = Kit.panel(lc, d[1], UDim2.new(1, 0, 0, 40), i * 100, S.ROW)
		if i == 1 then row:AddTag("UiSelected") end -- gold inner border = selected
		Kit.fill(row); Kit.pad(rc, 8); Kit.list(rc, H, 10, {VerticalAlignment = MIDDLE})
		local portrait = Kit.skin(mk("Frame", {Name = "Portrait", Size = UDim2.fromOffset(88, 88), LayoutOrder = 100}, rc), S.DETAIL)
		mk("ImageLabel", {Name = "Image", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Image = Kit.headshot(d[3]), ZIndex = 5}, portrait)
		local info = Kit.fill(Kit.box(rc, "Info", UDim2.new(0, 10, 1, 0), 200)); Kit.list(info, V, 2, {VerticalAlignment = MIDDLE})
		Kit.stars(info, "Stars", 30, 100, d[2], 5, ICON.Star)
		Kit.label(info, {Name = "ClassName", Size = UDim2.new(1, 0, 0, 36), Text = d[1], TextXAlignment = LEFT, LayoutOrder = 200}, 3, 2)
	end

	-- RIGHT: close, detail window, stat bars
	local right = Kit.hudRoot(gui, "ClassDetail", UDim2.fromOffset(380, 560), Vector2.new(1, 0.5), UDim2.new(1, -M, 0.45, 0))
	Kit.list(right, V, 10, {HorizontalAlignment = Enum.HorizontalAlignment.Right})
	Kit.button(right, "Close", UDim2.fromOffset(96, 52), 100, S.RED, "X")
	local dwin, _, dbody, dright = Kit.window(right, "Detail", UDim2.new(1, 0, 0, 300), 200, {title = "Runner", header = S.ORANGE, headerHeight = 60, noClose = true})
	local badge = Kit.skin(mk("Frame", {Name = "Level", Size = UDim2.fromOffset(110, 40), LayoutOrder = 100}, dright), S.BLUE)
	Kit.label(badge, {Name = "Label", Size = UDim2.fromScale(1, 1), Text = "Lvl. 1"}, 3, 4)
	local dc = content(Kit, dbody, 10, 8)
	local tabs = Kit.box(dc, "Tabs", UDim2.new(1, 0, 0, 46), 100); Kit.pad(tabs, 3); Kit.list(tabs, H, 8)
	for i = 1, 3 do Kit.fill(Kit.button(tabs, "Level" .. i, UDim2.new(0, 10, 1, 0), i * 100, (i == 1) and S.GIFT or S.LOCKED, "Level " .. i, 5)) end
	Kit.fill(Kit.label(dc, {Name = "Perk", Size = UDim2.new(1, 0, 0, 40), RichText = true, Text = '<font color="#6CFF5A">Level 1</font> Walk\n20% faster.', LayoutOrder = 200}, 3, 4))
	Kit.progress(dc, "XP", UDim2.new(1, 0, 0, 36), 300, 0, "0/50 XP")
	local stats, sc = Kit.panel(right, "Stats", UDim2.new(1, 0, 0, 100), 300, S.BODY)
	Kit.fill(stats); Kit.pad(sc, 10); Kit.list(sc, V, 6)
	for i, d in {{"Speed", 0.85, S.BLUE.colors}, {"Health", 0.22, S.GREEN.colors}, {"Loot", 0.28, S.RED.colors}} do
		Kit.fill(Kit.progress(sc, d[1], UDim2.new(1, 0, 0, 20), i * 100, d[2], d[1], nil, d[3]))
	end

	-- BOTTOM CENTRE: price button with the currency icon
	local buy = Kit.hudRoot(gui, "ClassBuy", UDim2.fromOffset(290, 70), Vector2.new(0.5, 1), UDim2.new(0.5, 0, 1, -M))
	local _, bbtn = Kit.button(buy, "Buy", UDim2.fromScale(1, 1), 0, S.BAR_BLUE, "750")
	Kit.icon(mk("Frame", {Name = "IconArea", BackgroundTransparency = 1, Position = UDim2.fromOffset(10, 6), Size = UDim2.fromOffset(58, 58), ZIndex = 8}, bbtn), ICON.Gem, {tint = rgb(60, 180, 255)})

	-- BOTTOM LEFT: currency + add button
	local cur = Kit.hudRoot(gui, "Currency", UDim2.fromOffset(300, 56), Vector2.new(0, 1), UDim2.new(0, M, 1, -M))
	Kit.list(cur, H, 8, {VerticalAlignment = MIDDLE})
	Kit.icon(Kit.box(cur, "Icon", UDim2.fromOffset(52, 52), 100), ICON.Gem, {tint = rgb(60, 180, 255)})
	Kit.label(cur, {Name = "Amount", Size = UDim2.fromOffset(150, 50), Text = "1,507", TextXAlignment = LEFT, LayoutOrder = 200}, 4, 2, true)
	Kit.button(cur, "Add", UDim2.fromOffset(42, 42), 300, S.GREEN, "+", 3)
	return {left, right, buy, cur}
end

-- 4) "How to play": three picture cards with captions and one big button (source: flat translucent box)
function Convert.HowToPlay(Kit, gui)
	local S, mk = Kit.SKIN, Kit.mk
	local root = Kit.root(gui, "HowToPlay", UDim2.fromOffset(840, 520))
	local box = Kit.skin(mk("Frame", {Name = "Box", Size = UDim2.fromScale(1, 1)}, root), S.POPUP)
	local c = content(Kit, box, 16, 12, {HorizontalAlignment = CENTER})
	local cards = Kit.fill(Kit.box(c, "Cards", UDim2.new(1, 0, 0, 100), 100)); Kit.list(cards, H, 14)
	local defs = {
		-- no manual line breaks: with TextScaled a "\n" plus auto-wrap splits lines in odd places
		{"Lake", S.BLUE, ICON.Safe, '<i>Drain</i> the <font color="#5AB4FF">LAKE</font> to find your <font color="#FFE23C">PHONE</font> at the bottom!'},
		{"Upgrades", S.GREEN, ICON.Arcade, '<i>Grab</i> <font color="#83FF08">UPGRADES</font> at the <font color="#5AB4FF">COMPUTER</font> to drain faster!'},
		{"Danger", S.RED, ICON.Jet, '<font color="#FF5A5A"><i>WATCH OUT</i></font> Something might be <font color="#FFB02E">HIDING</font> down there...'},
	}
	for i, d in defs do
		local col = Kit.fill(Kit.box(cards, d[1], UDim2.new(0, 10, 1, 0), i * 100)); Kit.list(col, V, 8, {HorizontalAlignment = CENTER})
		local pic = Kit.skin(mk("Frame", {Name = "Picture", Size = UDim2.fromOffset(240, 240), LayoutOrder = 100}, col), d[2])
		Kit.rays(pic, UDim2.fromScale(0.5, 0.5), 360)
		Kit.icon(mk("Frame", {Name = "IconArea", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 5}, pic), d[3], {scale = 0.78})
		Kit.fill(Kit.label(col, {Name = "Caption", Size = UDim2.new(1, 0, 0, 40), RichText = true, Text = d[4], LayoutOrder = 200}, 3, 2))
	end
	local play = Kit.box(c, "PlayRow", UDim2.new(0, 330, 0, 96), 200); Kit.pad(play, 3)
	Kit.glints((Kit.button(play, "Play", UDim2.fromScale(1, 1), 0, S.GREEN, "PLAY")), 30)
	return {root}
end

return Convert
```

## Changelog
- 2026-11-25: created from four conversions in the sandbox place (`StarterGui.ClassicConvert_*`).
- 2026-11-25: owner decision: the four builds stay in the sandbox place "UI and Classic Design" as live examples
  (`StarterGui.ClassicConvert_Gift`, `_RobuxMenu`, `_Classes`, `_HowToPlay`, all `Enabled = false`; enable one to
  look at it, then turn it off again).
- 2026-11-25: ported to the sheet-based kit (4 lines changed: the scroller takes the `UiScroll` tag, the selected
  row takes `UiSelected` instead of an ad hoc skin). Rebuilt beside the earlier builds and compared by capture:
  same look.
- 2026-11-26: owner decision: the four live examples in the sandbox place are now the sheet-built ones (same
  names, linked to `ReplicatedStorage.UIStyles.ClassicStud.Design`).

## Related
- [[UI]]
- [[UI Styles]]: the style-neutral conversion method
- [[Classic Stud UI Style]]: the look every conversion ends in
- [[Classic Stud UI Kit]]: the helpers used here
- [[UI Rules]]
