---
type: research
status: decided 2026-11-25, adopted (owner), after docs, a small Edit-mode trial and a full-screen trial with a playtest
feature: Roblox UI styling (StyleSheet, StyleRule, StyleLink, StyleDerive, StyleQuery)
docs checked: 2026-11-25 (pages last updated 2026-11-24)
---

# StyleSheet Evaluation

Can Roblox's built-in UI styling carry the "look" of a UI, so that a style ([[UI Styles]]) becomes a StyleSheet
applied to StarterGui instances instead of properties a builder writes onto every instance? **Decision (owner,
2026-11-25): adopted.** The working rules are in [[StarterGui UI Build Workflow]] "Look through StyleSheets" and
the first sheet-based kit is [[Classic Stud UI Kit]]; this note keeps the evidence.

Sources: `https://create.roblox.com/docs/ui/styling.md`, `.../ui/styling/editor.md`,
`.../ui/styling/compatibility.md`, `.../ui/styling/css-comparisons.md`,
`.../reference/engine/classes/StyleRule.md`. Lines marked "measured" were run in Edit in the sandbox place.

## What it is (from the docs)
- A `StyleSheet` holds `StyleRule`s. A `StyleLink` under a ScreenGui applies one sheet to that tree (one sheet per
  tree; sheets combine through `StyleDerive`).
- A rule's `Selector` picks instances by class (`Frame`), tag (`.Panel`), name (`#Close`), state (`:Hover`,
  `:Press`), query (`@PreferredInputTouch`, `@ViewportDisplaySizeSmall`, `@ReducedMotionEnabledTrue`, or a custom
  `StyleQuery` on size), with `>` child, `>>` descendant and `,` list combinators. Rules nest and their selectors
  merge.
- `::UICorner`, `::UIStroke`, `::UIGradient`, `::UIPadding`, `::UIShadow`, layouts and constraints are **phantom
  instances**: the rule creates them, no real child exists.
- **Tokens** are attributes on a sheet, used as `"$Name"`. A **theme** is a sheet of tokens; swapping the theme a
  design sheet derives from restyles everything.
- **Transitions**: `SetPropertyTransition(s)` with a `TweenInfo` makes a styled value change animate (Time,
  EasingStyle, EasingDirection, DelayTime; no repeat or reverse).
- Studio has a **Style Editor** (UI tab) to edit sheets, tokens, rules and themes by hand.
- The docs do not mark the feature as beta. The compatibility page lists which properties can be styled.

## Fit with the owner's rules
- **"UI lives in StarterGui, not generated after a player joins": fits.** The instances are real and stay in
  StarterGui; the sheet is itself an instance in the place (ReplicatedStorage); no code runs to make the look.
- **"Styles are opt-in, several styles will exist": fits well.** One structure can show two looks by changing one
  property (measured, pictures below).
- **Layout is the owner's**: fits if rules never set Size / Position. Layout stays as properties on the instances;
  the sheet carries only the look.
- **The owner hand-edits UI in Studio**: a property set on an instance beats the style (measured), so a hand edit
  always wins. A colour or font changed once in the sheet reaches every screen.
- `ResponsiveUIScale`: untouched. Its `UIScale` is a real instance; styling does not replace it.

## Trial (measured 2026-11-25, Edit mode)
A 6-instance window (Frame, texture ImageLabel, title, button + label) with only layout properties and tags set,
one design sheet (13 rules) and two theme sheets (16 tokens each). Objects: `StarterGui.StyleSheetTrial`,
`ReplicatedStorage.StyleSheetTrial`.

![[StyleSheet Evaluation - theme plain.jpg]]
![[StyleSheet Evaluation - theme classic.jpg]]

- Styles apply in Edit and show in `screen_capture`.
- Token types that worked: Color3, ColorSequence, UDim, number, boolean, string (image id), Font, TweenInfo.
- Phantom `UICorner`, `UIStroke`, `UIGradient` and `UIShadow` render. A text outline is `TextLabel::UIStroke`.
- A real tagged ImageLabel takes `Image`, `ImageTransparency`, `ScaleType`, `TileSize` and `Visible` from the
  sheet, so one theme shows the stud texture and another hides the layer.
- Theme swap: set `StyleDerive.StyleSheet` to the other theme; everything restyles.
- The instance's raw property keeps its default; the effective value is `instance:GetStyled("Prop")`.
  `IsPropertyModified` is false for styled properties and true for ones set on the instance.
  `ResetPropertyToDefault` hands a property back to the style.
- A transition plays in Edit: after adding a tag whose rule changes `BackgroundColor3`, sampled values moved
  gradually over the 0.6 s set.
- Unstyled defaults stayed normal with script-made sheets (the Style Editor's "Create Design" base sheet is not
  needed for that).

## Full-screen trial: the Classic Shop, kit-built vs sheet-built (measured 2026-11-25)
The Shop worked example ([[Classic Stud UI Kit]]) was built a second time as structure + tags + one design sheet,
beside the kit-built `StarterGui.ClassicUISample`. Objects: `StarterGui.StyleSheetTrial_Shop`,
`ReplicatedStorage.StyleSheetTrial.ClassicShop`.

| | Kit-built | Sheet-built |
|---|---|---|
| Instances in the ScreenGui | 512 | 308 (no UICorner / UIStroke, 3 UIGradients instead of 35) |
| Shared style instances | 0 | 123 (119 rules, 2 themes, 1 design sheet), once per place, not per screen |
| Builder code | kit 327 lines + sample 103 | kit 327 with 7 helpers replaced (73 lines) + sheet 94 + sample 103 (4 lines changed) |
| Look in Edit capture | reference | same to the eye (first two pictures) |
| Second look | rebuild with another kit | set `Design.Theme.StyleSheet` (third picture) |
| Hover / press feedback | none (code needed) | rules + a transition, no code |

![[StyleSheet Evaluation - shop kit classic.jpg]]
![[StyleSheet Evaluation - shop sheet classic.jpg]]
![[StyleSheet Evaluation - shop sheet soft.jpg]]

- **Code is moved, not saved**: the look leaves the helpers and becomes rules. What shrinks is the place (40 %
  fewer instances per screen) and what the owner has to touch to change a look.
- **Playtest (solo, Play mode)**: the ScreenGui cloned into PlayerGui keeps its `StyleLink` and renders the same.
  `.Btn:Hover::UIScale` / `.Btn:Press::UIScale` with a 0.08 s transition on `.Btn::UIScale` drove a button from
  160 px wide to 168 on hover, 148.8 on press, back to 168 and 160 on release / leave, with in-between sizes
  sampled (`GuiState` Idle → Hover → Press → Hover → Idle). No script was involved.
- **Hand edits on a styled instance** (Edit): a real `UICorner` added to one card replaced the styled corner on
  that card only; a real `UIStroke` added to a label was drawn (whether the styled stroke was still drawn under
  it was not separated). `GetStyled(..., "::UICorner")` keeps returning the sheet's value either way.
- **Phantom components are not in the Explorer**: the owner cannot click a card's stroke or corner to tweak it;
  the choices are the Style Editor, a different tag, or adding a real component as above.
- The trial tags, as the owner would see them in the Tags panel: `Skin` + one `Skin<NAME>` per surface, `Tex`,
  `InnerBorder`, `Text` + `Stroke0/2/3/4`, `TextShadow`, `Btn`, `Gloss`, `Rays`, `RaysGlow`, `Dim`, `Window`,
  `Scroll`, `NoOuter`, `NoInner`.
- Not covered by this trial: the HUD example, the Style Editor's handling of script-made sheets, cost with many
  screens linked to one sheet, phone size.

### Trial code
Not the kit: kept so the trial can be repeated or turned into a sheet-based kit if the owner adopts this.
`classic_sheet_kit.luau` patches the loaded kit (`load("classic_sheet_kit.luau")(load("classic_ui_kit.luau"))`);
`classic_sheet.luau` builds the sheets (`design, themes = f(Kit, folder)`), then a `StyleLink` under the ScreenGui
points at `design`. In the Shop sample only the three raw `Kit.mk` look calls change (window frame, header glow,
scrolling frame get the tags `Window`, `RaysGlow`, `Scroll` instead of look properties).

File: `classic_sheet_kit.luau`
```lua
-- StyleSheet trial: patches the Classic Stud kit so its helpers write structure + tags only.
-- The look (colours, gradients, corners, strokes, textures, fonts) comes from classic_sheet.luau.
return function(Kit)
	local mk = Kit.mk
	local CENTER = Vector2.new(0.5, 0.5)
	local NAME = {}
	for n, o in Kit.SKIN do NAME[o] = n end
	for n, o in Kit.RARITY do NAME[o] = n end
	Kit.skinTag = function(name) return "Skin" .. (name:gsub("_", "")) end

	function Kit.label(parent, props, th, p, shadow)
		local t = mk("TextLabel", {Text = "", ZIndex = 6}, parent)
		for k, v in props do t[k] = v end
		t:AddTag("Text"); t:AddTag("Stroke" .. (th or 3))
		Kit.pad(t, p or 4)
		if shadow then
			local s = t:Clone()
			s.RichText = false; s.Text = (t.Text:gsub("<[^>]+>", "")); s:AddTag("TextShadow"); s.Parent = parent
			t:FindFirstChildOfClass("UIPadding"):Destroy()
			t.Name = "Text"; t.AnchorPoint = Vector2.zero; t.Size = UDim2.fromScale(1, 1); t.Position = UDim2.fromOffset(0, -3); t.LayoutOrder = 0; t.Parent = s
		end
		return t
	end

	-- Surface: the frame + two real decor layers (a rule cannot create an ImageLabel or a Frame).
	function Kit.skin(f, o)
		f:AddTag("Skin"); f:AddTag(Kit.skinTag(assert(NAME[o], "skin must come from Kit.SKIN / Kit.RARITY")))
		mk("ImageLabel", {Name = "Texture", Size = UDim2.fromScale(1, 1), ZIndex = 1}, f):AddTag("Tex")
		mk("Frame", {Name = "InnerBorder", AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -4, 1, -4), ZIndex = 3}, f):AddTag("InnerBorder")
		return f
	end

	local oldButton = Kit.button
	function Kit.button(...)
		local slot, btn = oldButton(...)
		btn:AddTag("Btn")
		return slot, btn
	end

	function Kit.rays(panel, pos, size, image, tr, glowTr)
		local r = mk("ImageLabel", {Name = "Rays", AnchorPoint = CENTER, Position = pos, Size = UDim2.fromOffset(size, size), ZIndex = 2}, panel)
		r:AddTag("Rays"); if image then r.Image = image end; if tr then r.ImageTransparency = tr end
		local g = mk("ImageLabel", {Name = "Glow", AnchorPoint = CENTER, Position = pos, Size = UDim2.fromOffset(size * 0.6, size * 0.6), ZIndex = 2}, panel)
		g:AddTag("RaysGlow"); if glowTr then g.ImageTransparency = glowTr end
	end

	function Kit.gloss(panel, xScale, size)
		local g = mk("Frame", {Name = "Gloss", AnchorPoint = CENTER, Position = UDim2.fromScale(xScale, 0.5), Size = UDim2.fromOffset(size, size), ZIndex = 2}, panel)
		g:AddTag("Gloss")
		return g
	end

	function Kit.ribbon(slot, text, o)
		local rib = Kit.skin(mk("Frame", {Name = "Ribbon", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 10, 0, -10), Size = UDim2.fromOffset(170, 36), Rotation = 10, ZIndex = 20}, slot), o or Kit.SKIN.GOLD)
		Kit.label(rib, {Name = "Label", Size = UDim2.fromScale(1, 1), Text = text, TextColor3 = Color3.fromRGB(40, 30, 0), ZIndex = 21}, 0, 5)
		return rib
	end

	function Kit.progress(parent, name, size, order, alpha, text, trackSkin, fillSkin)
		local bar = Kit.skin(mk("Frame", {Name = name, Size = size, LayoutOrder = order or 0}, parent), trackSkin or Kit.SKIN.TRACK)
		local fill = Kit.skin(mk("Frame", {Name = "Fill", Size = UDim2.fromScale(alpha, 1), ZIndex = 2}, bar), fillSkin or Kit.SKIN.GREEN)
		fill:AddTag("NoOuter"); fill:AddTag("NoInner"); fill.Texture.ZIndex = 2
		Kit.label(bar, {Name = "Label", Size = UDim2.fromScale(1, 1), Text = text}, 3, 5)
		return bar
	end

	function Kit.dim(btn)
		local d = mk("Frame", {Name = "Dim", Size = UDim2.fromScale(1, 1), ZIndex = 8}, btn)
		d:AddTag("Dim")
		return d
	end
	return Kit
end
```

File: `classic_sheet.luau`
```lua
-- StyleSheet trial: the Classic Stud look as StyleSheets. Returns design, themes, ruleCount, selector errors.
return function(Kit, parent)
	local WHITE, BLACK = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
	local IMG, Border, Round = Kit.IMG, Enum.ApplyStrokeMode.Border, Enum.LineJoinMode.Round
	local rules = {}
	local function sheet(name) local s = Instance.new("StyleSheet"); s.Name = name; s.Parent = parent; return s end

	-- themes: same token names, different values
	local themes = {
		Theme_Classic = {Ink = Kit.INK, Font = Kit.FONT, Radius = UDim.new(0, 4), WindowRadius = UDim.new(0, 6),
			OuterOn = true, InnerOn = true, TexOn = true, GlossOn = true, RaysOn = true, TextStrokeOn = true},
		Theme_Soft = {Ink = Color3.fromRGB(34, 36, 48), Font = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.SemiBold), Radius = UDim.new(0, 14), WindowRadius = UDim.new(0, 20),
			OuterOn = false, InnerOn = false, TexOn = false, GlossOn = false, RaysOn = false, TextStrokeOn = false},
	}
	local themeSheets = {}
	for name, tokens in themes do
		local s = sheet(name); themeSheets[name] = s
		for k, v in tokens do s:SetAttribute(k, v) end
		s:SetAttribute("Fast", TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
	end

	local design = sheet("Design")
	local derive = Instance.new("StyleDerive"); derive.Name = "Theme"; derive.StyleSheet = themeSheets.Theme_Classic; derive.Parent = design
	local function rule(sel, props, prio)
		local r = Instance.new("StyleRule"); r.Name = sel; r.Selector = sel; r.Priority = prio or 0
		r:SetProperties(props); r.Parent = design
		table.insert(rules, r)
		return r
	end

	-- surfaces
	rule(".Skin", {BackgroundColor3 = WHITE, BorderSizePixel = 0, ClipsDescendants = true})
	rule(".Skin::UICorner", {CornerRadius = "$Radius"})
	rule(".Skin::UIStroke", {Thickness = 3, Color = "$Ink", ApplyStrokeMode = Border, LineJoinMode = Round, Enabled = "$OuterOn"})
	rule(".Skin::UIGradient", {Rotation = 90})
	rule(".NoOuter::UIStroke", {Enabled = false}, 20)
	rule(".Tex", {BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Tile, Image = IMG.studOverlay, TileSize = UDim2.fromOffset(104, 104), ImageTransparency = 0.55, Visible = "$TexOn"})
	rule(".Tex::UICorner", {CornerRadius = "$Radius"})
	rule(".InnerBorder", {BackgroundTransparency = 1, Visible = "$InnerOn"})
	rule(".InnerBorder::UICorner", {CornerRadius = UDim.new(0, 2)})
	rule(".InnerBorder::UIStroke", {Thickness = 2, ApplyStrokeMode = Border, LineJoinMode = Round})
	rule(".NoInner > .InnerBorder", {Visible = false}, 20)
	local function skinRules(set)
		for name, o in set do
			local tag, seq, rot = "." .. Kit.skinTag(name), Kit.seq(o.colors), o.rot or 90
			rule(tag .. "::UIGradient", {Color = seq, Rotation = rot}, 10)
			if o.outer then rule(tag .. "::UIStroke", {Color = o.outer}, 10) end
			if o.radius then
				rule(tag .. "::UICorner", {CornerRadius = UDim.new(0, o.radius)}, 10)
				rule(tag .. " > .Tex::UICorner", {CornerRadius = UDim.new(0, o.radius)}, 10)
			end
			if o.inner then rule(tag .. " > .InnerBorder::UIStroke", {Color = o.inner}, 10) else rule(tag .. " > .InnerBorder", {Visible = false}, 10) end
			if o.dark then
				-- multiply: white-base texture tinted by the same gradient
				rule(tag .. " > .Tex", {Image = IMG.inlet, TileSize = UDim2.fromOffset(22, 22), ImageTransparency = o.alpha or 0}, 10)
				rule(tag .. " > .Tex::UIGradient", {Color = seq, Rotation = rot}, 10)
				if o.alpha then rule(tag, {BackgroundTransparency = 1}, 10) end
			elseif o.alpha then
				rule(tag, {BackgroundTransparency = o.alpha}, 10)
			end
		end
	end
	skinRules(Kit.SKIN); skinRules(Kit.RARITY)

	-- text
	rule(".Text", {BackgroundTransparency = 1, FontFace = "$Font", TextColor3 = WHITE, TextScaled = true})
	rule(".Text::UIStroke", {Thickness = 3, Color = BLACK, LineJoinMode = Round, Enabled = "$TextStrokeOn"})
	rule(".Stroke2::UIStroke", {Thickness = 2}, 10)
	rule(".Stroke4::UIStroke", {Thickness = 4}, 10)
	rule(".Stroke0::UIStroke", {Enabled = false}, 20)
	rule(".TextShadow", {TextColor3 = BLACK}, 10)

	-- buttons: state feedback with a transition, no code
	rule(".Btn", {AutoButtonColor = false})
	rule(".Btn::UIScale", {Scale = 1}):SetPropertyTransition("Scale", "$Fast")
	rule(".Btn:Hover::UIScale", {Scale = 1.05}, 10)
	rule(".Btn:Press::UIScale", {Scale = 0.93}, 20)

	-- decor and containers
	local K = NumberSequenceKeypoint.new
	rule(".Gloss", {BackgroundColor3 = WHITE, BorderSizePixel = 0, Visible = "$GlossOn"})
	rule(".Gloss::UIGradient", {Rotation = 45, Transparency = NumberSequence.new({K(0, 1), K(0.397, 1), K(0.403, 0.62), K(0.497, 0.62), K(0.503, 1), K(0.557, 1), K(0.563, 0.74), K(0.597, 0.74), K(0.603, 1), K(1, 1)})})
	rule(".Rays", {BackgroundTransparency = 1, Image = IMG.sunburstBroad, ImageTransparency = 0.7, Visible = "$RaysOn"})
	rule(".RaysGlow", {BackgroundTransparency = 1, Image = IMG.glow, ImageTransparency = 0.55, Visible = "$RaysOn"})
	rule(".Dim", {BackgroundColor3 = BLACK, BackgroundTransparency = 0.5, BorderSizePixel = 0})
	rule(".Window", {BackgroundColor3 = "$Ink", BorderSizePixel = 0})
	rule(".Window::UICorner", {CornerRadius = "$WindowRadius"})
	rule(".Window::UIStroke", {Thickness = 3, Color = "$Ink", LineJoinMode = Round})
	rule(".Scroll", {BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 8, ScrollBarImageColor3 = WHITE})

	local errors = {}
	for _, r in rules do if r.SelectorError ~= "" then table.insert(errors, r.Selector .. ": " .. r.SelectorError) end end
	return design, themeSheets, #rules, errors
end
```

## Costs and limits
- **Decor layers are not phantom-able.** Only UI components can be created by a rule. Texture overlays, sunburst
  rays, gloss bands and inner borders (most of the Classic Stud look) must exist as real tagged instances. A style
  with a different layer structure still needs a different structure, so structure is only partly style-neutral.
- **The current Classic Stud kit would ignore a sheet**: it writes every property onto the instances, and a
  property set on an instance beats the style. Using sheets means rewriting the kit to set layout + tags only and
  moving the look into a sheet builder.
- **Code must read `GetStyled`**, not the property, for anything the sheet sets.
- **Code that writes a styled property takes it over** (it becomes "modified") until `ResetPropertyToDefault`.
  This matters for tween code.
- A misspelled property name in a rule fails silently; `StyleRule.SelectorError` reports selector mistakes only.
- Tokens resolve along the rule / sheet chain, not along the instance tree (docs): a per-panel colour variant
  needs its own rule per variant (`.Panel.SkinPink::UIGradient`), not a token set on the panel.
- It is a recent feature; the 2026-11-24 Roblox update digest still lists a pending Style Editor fix.

## Not tested
- The Style Editor on script-made sheets, and how hand-editing a styled UI feels to the owner (only the owner
  can judge this).
- Several screens linked to one sheet, a code tween on a styled property, touch and gamepad states.

## AI recommendation (2026-11-25, after the full-screen trial)
Adopt it as the way a style's look is carried, **if the owner is comfortable hand-editing a styled UI**. The
trial gave the same look with 40 % fewer instances, a whole-screen restyle from one property, and button feedback
without code, all within the StarterGui rule. The costs are real but bounded: decor layers stay as instances,
binding code reads `GetStyled`, and styled corners / strokes are edited in the Style Editor instead of the
Explorer. Classic Stud is not used in a game yet, so converting its kit now is cheaper than later. The owner
should first open `StarterGui.StyleSheetTrial_Shop` in Studio and try a few edits (a colour in the sheet, one
card by hand); that is the one thing this evaluation could not measure.

## Decision
- **Owner (2026-11-25): adopted; the Classic Stud kit was rewritten.** The trial objects in the sandbox place
  were removed afterwards; the trial code below is superseded by the kit and sheet in [[Classic Stud UI Kit]]
  (tags renamed with a `Ui` prefix, no `:Hover` / `:Press` rules because `UIMotion` owns button feedback, no
  second theme).

## Changelog
- 2026-11-25: owner adopted StyleSheets; decision recorded, trial objects removed.
- 2026-11-25: full-screen trial (Classic Shop kit-built vs sheet-built), playtest of hover / press transitions,
  hand-edit checks, trial code stored; recommendation updated. No owner decision yet.
- 2026-11-25: first version: docs read, Edit-mode trial, recommendation. No owner decision yet.

## Related
- [[UI]]
- [[UI Styles]]
- [[StarterGui UI Build Workflow]]
- [[Classic Stud UI Kit]]: the builder a sheet would partly replace
- [[Vide Evaluation]]: the other "how should UI be built" evaluation
