-- GiantSloth (v1, 2026-11-27, Opus batch): Quadruped template. Prehistoric ground sloth: huge tall tan-brown body
-- heavier at the rump, shaggy darker fringe hanging along the sides and a shoulder ruff, small head with a dark
-- blunt muzzle, thick limbs, enormous curved cream claws on the front feet (two-box chains bent down), thick short tail.
local body, claws, hclaws = {}, {}, {}

-- shaggy fringe along the lower body sides: staggered lengths hang just below the belly
for i, u in { -0.8, -0.48, -0.16, 0.16, 0.48, 0.8 } do
	local h = (i % 2 == 0) and 1.1 or 0.85
	table.insert(body, { "box", { 0.55, h, 0.26 }, on = "body", face = "right", uv = { u, -0.95 + h * 0.12 }, sink = 0.1, color = "shag", mirror = true })
end
-- shaggy tufts higher up the flanks (staggered against the fringe)
for _, u in { -0.64, -0.32, 0, 0.32, 0.64 } do
	table.insert(body, { "box", { 0.45, 0.8, 0.23 }, on = "body", face = "right", uv = { u, -0.15 }, sink = 0.08, color = "shag", mirror = true })
end
for _, u in { -0.48, 0.16, 0.8 } do
	table.insert(body, { "box", { 0.4, 0.6, 0.25 }, on = "body", face = "right", uv = { u, 0.5 }, sink = 0.08, color = "shag", mirror = true })
end
-- shoulder ruff and a fur ridge down the back
table.insert(body, { "box", { 3.0, 1.3, 0.5 }, on = "body", face = "top", uv = { 0, 0.55 }, sink = 0.1, color = "shag", name = "ruff" })
for _, v in { 0.1, -0.3, -0.7 } do
	table.insert(body, { "box", { 0.5, 0.5, 0.5 }, on = "body", face = "top", uv = { 0, v }, sink = 0.25, rot = { 45, 0, 0 }, color = "shag" })
end
-- pale belly
table.insert(body, { "box", { 1.8, 2.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" })

-- huge curved front claws: a forward box on the foot, a second bent down from its far end
for i, u in { -0.55, 0, 0.55 } do
	local nm = "claw" .. i
	table.insert(claws, { "box", { 0.24, 0.3, 0.75 }, on = "hoof", face = "front", uv = { u, 0.45 }, sink = 0.05, color = "claw", mat = "smooth", name = nm })
	table.insert(claws, { "box", { 0.2, 0.3, 0.3 }, on = nm, face = "bottom", uv = { 0, 0.75 }, sink = 0.1, rot = { 20, 0, 0 }, color = "claw", mat = "smooth" })
end
for _, u in { -0.45, 0.45 } do
	table.insert(hclaws, { "box", { 0.22, 0.25, 0.35 }, on = "hoof", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "GiantSloth",
	scale = 1.42,
	palette = { base = "8C6238", shag = "5A3B20", belly = "B08A5E", snout = "3A281A", black = "100C0A", white = "FFFFFF", claw = "EFE3C8", hoof = "4A3220" },
	body = { len = 4.4, w = 3.3, h = 3.4, rump = true },
	leg = { len = 1.6, thick = 1.4, depth = 1.5, hoofH = 0.5, out = 0.12, inset = 0.2, hind = { thick = 1.12, depth = 1.15, lean = 0 } },
	neck = { len = 1.5, w = 1.7, d = 1.6, angle = 68, at = 0.15 },
	head = { w = 1.6, h = 1.3, len = 1.4, pitch = 8, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.1, h = 0.8, len = 0.55, v = -0.35, sink = 0.25, color = "snout" } },
	tail = { len = 1.6, thick = 1.2, angle = 130, at = 0.28 },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.5, 0.3, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.4 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.4, 0.3, 0.3 }, on = "skull", face = "top", uv = { 0.66, -0.4 }, sink = 0.08, color = "shag", mirror = true },
			-- fur cap on the crown
			{ "box", { 1.1, 0.8, 0.22 }, on = "skull", face = "top", uv = { 0, -0.2 }, sink = 0.08, color = "shag" },
		},
		LegF = claws,
		LegB = hclaws,
	},
}
