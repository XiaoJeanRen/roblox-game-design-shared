-- Platybelodon (shaped, 2026-11-28 rollout): Animals/Platybelodon.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a long flat lower jaw sticking straight forward like a shovel, widest at the tip, with two flat
-- ivory shovel tusks across its front edge; a short flat trunk lying on top of the shovel; no curved tusks; small
-- side ears; dusty brown, elephant-like body.
-- Joints and ends: pillar legs, nearly straight, a small hind bend, round feet with pale nails; very short neck, the
-- head right on the chest; thin tail in two pieces with a dark tuft.
local nails = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.32, 0.26, 0.12 }, on = "hoof", face = "front", uv = { u, 0.12 }, sink = 0.08, color = "nail", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Platybelodon",
	scale = 1.0,
	bevel = 0.14,
	palette = { base = "5C4836", dark = "3A2C22", tooth = "E2D6B8", black = "120E0A", white = "FFFFFF", hoof = "4A3C30", nail = "B8AA8C" },
	body = { len = 4.4, w = 2.8, h = 2.6, tuck = 0.9 },
	-- graviportal pillars (owner rule 2026-11-28): thick ~0.46 x body width, near-straight columns, vertical
	leg = { len = 1.8, thick = 1.3, depth = 1.3, hoofH = 0.38, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.3,
		shape = { taper = 0.9, flare = 1.12, shoulder = 0.45, lean = 0, shinLean = 0, shinTaper = 0.97, hoofSlope = 0.85 },
		hind = { thick = 1.0, depth = 1.0, lean = 2, hock = 2 } },
	neck = { len = 1.0, w = 2.2, d = 2.0, angle = 75, at = 0.25, inset = 0.05, taper = 0.95 },
	head = { w = 2.4, h = 2.1, len = 1.8, pitch = 0, up = 0.2, fwd = 0.2 },
	tail = { len = 1.4, thick = 0.26, angle = 18, at = 0.3, segments = 2, curve = -6, taper = 0.7, tuft = { thick = 0.4, len = 0.4, color = "dark" } },
	add = {
		Body = {
			-- slight rise over the shoulders
			{ "box", { 2.2, 1.8, 0.4 }, on = "body", face = "top", uv = { 0, 0.4 }, sink = 0.1, color = "base", bevel = 0.12,
				taper = { 0.85, { 0.9, 0.4 }, axis = "y" } },
		},
		Head = {
			-- the shovel: long flat lower jaw straight forward from the bottom of the face, narrower at the skull
			{ "box", { 2.0, 0.42, 2.4 }, on = "skull", face = "front", uv = { 0, -0.75 }, sink = 0.15, color = "base", name = "jaw", bevel = 0.1,
				taper = { 0.72, 1, axis = "z" } },
			-- flat ivory shovel tusks across the jaw tip: a plate on top and the cutting edge in front
			{ "box", { 0.8, 0.55, 0.14 }, on = "jaw", face = "top", uv = { 0.48, 0.75 }, sink = 0.07, color = "tooth", mat = "smooth", mirror = true },
			{ "box", { 0.8, 0.3, 0.22 }, on = "jaw", face = "front", uv = { 0.48, 0.15 }, sink = 0.05, color = "tooth", mat = "smooth", mirror = true },
			-- short flat trunk lying on top of the shovel, thinning to the tip
			{ "box", { 1.1, 1.6, 0.45 }, on = "jaw", face = "top", uv = { 0, -0.2 }, sink = 0.05, color = "dark", name = "trunk", bevel = 0.1,
				taper = { 0.8, { 1, 0.7 }, axis = "-z" } },
			{ "box", { 0.14, 0.12, 0.08 }, on = "trunk", face = "front", uv = { 0.4, -0.2 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			-- eyes on the skull front above the trunk
			{ "box", { 0.36, 0.36, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- small side ears, narrowing to the lobe
			{ "box", { 0.85, 1.0, 0.18 }, on = "skull", face = "right", uv = { -0.4, 0.2 }, sink = 0.04, color = "dark", mirror = true,
				taper = { 1, { 1, 0.6 }, axis = "-y" } },
		},
		ShinF = nails,
		ShinB = nails,
	},
}
