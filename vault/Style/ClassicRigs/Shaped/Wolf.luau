-- Wolf (shaped pilot, 2026-11-27): Animals/Wolf.luau with the shaping pass. Quadruped template.
-- Species notes: long digitigrade legs - front nearly straight with a slight brace, hind bent (haunch forward, hock
-- back), compact paws; deep heavy chest, belly rising toward the narrow loins; thick neck hidden in a shaggy ruff,
-- head carried level over the chest; long muzzle narrowing to a black nose; tall pointed ears; bushy tail hanging
-- down and a little back, dark tip. Differs from the fox: heavier chest, ruff, longer and thicker legs, smaller
-- ears, tail hanging down.
local ruff = {
	-- shaggy neck ruff: a wider block around the neck base, with triangle tufts on its sides
	{ "box", { 1.66, 1.0, 1.75 }, { 0, -0.2, 0.05 }, "base", rel = "neck", name = "ruff", bevel = 0.12 },
	{ "box", { 1.1, 1.2, 0.2 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.14, color = "pale" },
}
for _, v in { -0.35, 0.35 } do
	table.insert(ruff, { "box", { 0.9, 0.55, 0.55 }, on = "ruff", face = "right", uv = { 0, v }, sink = 0.275, rot = { 0, 0, 45 }, color = "base", mirror = true })
end
table.insert(ruff, { "box", { 0.55, 0.55, 0.9 }, on = "ruff", face = "bottom", uv = { 0, 0.2 }, sink = 0.275, rot = { 45, 0, 0 }, color = "pale" })

return {
	archetype = "Quadruped",
	name = "Wolf",
	scale = 1.0,
	bevel = 0.12,
	palette = { base = "57514C", pale = "DCD4C6", dark = "2E2A27", black = "14110F", white = "FFFFFF", amber = "E0A030", hoof = "4A4540" },
	body = { len = 4.6, w = 1.9, h = 1.9, tuck = 0.7 },
	leg = { len = 1.95, thick = 0.78, depth = 0.85, hoofH = 0.38, knee = true, kneeAt = 0.5, out = 0.14, inset = 0.4,
		shape = { taper = 0.58, flare = 1.4, shoulder = 0.48, lean = -5, shinLean = 3, shinTaper = 0.85, hoofSlope = 0.8 },
		hind = { thick = 1.0, depth = 1.05, lean = 15, hock = 17 } },
	neck = { len = 1.4, w = 1.2, d = 1.3, angle = 30, at = 0.28, inset = 0.08, taper = 0.85 },
	head = { w = 1.75, h = 1.5, len = 1.7, pitch = 0, up = 0.25, fwd = 0.35,
		muzzle = { w = 1.0, h = 0.75, len = 1.4, v = -0.4, sink = 0.25, color = "pale", taper = { 0.8, { 1, 0.75 } } } },
	tail = { len = 2.4, thick = 0.75, angle = 24, at = 0.32, segments = 3, curve = 5, taper = 0.65, tuft = { thick = 0.52, len = 0.5, color = "dark" } },
	add = {
		Body = {
			-- dark saddle on the back, pale chest; belly panel on the front part of the underside (the rear rises)
			{ "box", { 1.3, 2.6, 0.14 }, on = "body", face = "top", uv = { 0, 0.1 }, sink = 0.07, color = "dark" },
			{ "box", { 1.1, 1.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.45 }, sink = 0.07, color = "pale" },
			-- deep chest: a block proud of the front, hanging a little below the belly line
			{ "box", { 2.0, 1.8, 0.5 }, on = "body", face = "front", uv = { 0, -0.15 }, sink = 0.3, color = "base", name = "chest", bevel = 0.12 },
			{ "box", { 1.2, 1.1, 0.14 }, on = "chest", face = "front", uv = { 0, -0.2 }, sink = 0.07, color = "pale" },
		},
		Neck = ruff,
		Head = {
			{ "box", { 0.5, 0.34, 0.18 }, on = "muzzle", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.6, 0.08, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.5 }, sink = 0.0, color = "dark", mat = "smooth" },
			{ "box", { 0.38, 0.36, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.4 }, color = "amber", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.16, 0.26, 0.09 }, on = "eye", face = "front", uv = { 0.1, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true },
			-- grey brow above the pale muzzle top
			{ "box", { 0.45, 0.12, 0.16 }, on = "skull", face = "front", uv = { 0.55, 0.85 }, sink = 0.05, color = "dark", mirror = true },
			-- tall pointed ears, upright, with a dark back
			{ "box", { 0.62, 0.4, 1.05 }, on = "skull", face = "top", uv = { 0.55, -0.3 }, sink = 0.1, color = "base", name = "ear", mirror = true,
				taper = { 0.15, 0.4, axis = "y" } },
			{ "box", { 0.32, 0.5, 0.14 }, on = "ear", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "dark", mirror = true },
			-- pale cheeks
			{ "box", { 0.9, 0.55, 0.14 }, on = "skull", face = "right", uv = { 0.45, -0.5 }, sink = 0.07, color = "pale", mirror = true },
		},
	},
}
