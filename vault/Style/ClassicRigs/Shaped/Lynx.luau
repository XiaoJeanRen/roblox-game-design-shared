-- Lynx (shaped, 2026-11-28 rollout): Animals/Lynx.luau with the shaping pass. Quadruped template.
-- Species notes: short compact body on long legs, front nearly straight with a slight brace, hind bent and long;
-- huge wide snowshoe paws with toes; short neck, wide head carried over the chest; short blunt muzzle; very short
-- bobtail sticking out back with a black tip.
-- Reads as itself by: pointed ears with long black tufts, cream cheek ruffs flaring down to points with a black
-- bar, the oversized paws, the stub tail.
local body = {
	{ "box", { 1.2, 1.7, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "cream" },
}
-- staggered spots on the sides (clear of the belly) and the back
for i, u in { -0.62, -0.22, 0.18, 0.58 } do
	local dv = (i % 2 == 0) and 0.12 or -0.12
	table.insert(body, { "box", { 0.3, 0.26, 0.14 }, on = "body", face = "right", uv = { u, 0.45 + dv }, sink = 0.07, color = "spot", mirror = true })
	table.insert(body, { "box", { 0.26, 0.24, 0.14 }, on = "body", face = "right", uv = { u + 0.2, -0.05 - dv }, sink = 0.07, color = "spot", mirror = true })
	table.insert(body, { "box", { 0.26, 0.26, 0.14 }, on = "body", face = "top", uv = { 0.45 + dv, -u }, sink = 0.07, color = "spot", mirror = true })
end

-- snowshoe paw: a wide flat pad under the template paw, with toes on its front
local paws = {
	{ "box", { 1.1, 0.34, 1.16 }, { 0, -0.055, -0.1 }, "base", rel = "hoof", name = "pad", bevel = 0.12 },
}
for _, u in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(paws, { "box", { 0.2, 0.18, 0.14 }, on = "pad", face = "front", uv = { u, 0.0 }, sink = 0.07, color = "cream" })
end
-- spots on the thigh sides
local legs = {
	{ "box", { 0.2, 0.2, 0.1 }, on = "leg", face = "right", uv = { 0.1, 0.3 }, sink = 0.05, color = "spot" },
}

return {
	archetype = "Quadruped",
	name = "Lynx",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "B4844E", cream = "EEE2C8", spot = "5A3C22", black = "141010", nose = "C47A70", eye = "B8B030", hoof = "B4844E", white = "FFFFFF" },
	body = { len = 3.3, w = 1.85, h = 1.7, tuck = 0.85 },
	leg = { len = 2.0, thick = 0.78, depth = 0.82, hoofH = 0.45, knee = true, kneeAt = 0.5, out = 0.12, inset = 0.35,
		shape = { taper = 0.62, flare = 1.38, shoulder = 0.45, lean = -4, shinLean = 3, shinTaper = 0.9, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 15, hock = 17 } },
	neck = { len = 1.0, w = 1.1, d = 1.1, angle = 26, at = 0.28, inset = 0.08, taper = 0.88 },
	head = { w = 1.9, h = 1.55, len = 1.45, pitch = 0, up = 0.25, fwd = 0.35,
		muzzle = { w = 1.0, h = 0.68, len = 0.5, v = -0.45, sink = 0.25, color = "cream", taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 0.8, thick = 0.5, angle = 100, at = 0.3, tuft = { thick = 0.54, len = 0.3, color = "black" } },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.7, 0.7, 0.18 }, on = "neck", face = "front", uv = { 0, 0 }, sink = 0.11, color = "cream" },
		},
		Head = {
			{ "box", { 0.38, 0.26, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.22 }, sink = 0.06, color = "nose", mat = "smooth" },
			{ "box", { 0.1, 0.24, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.35 }, sink = 0.03, color = "black", mat = "smooth" },
			{ "box", { 0.42, 0.36, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.3 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.3, 0.09 }, on = "eye", face = "front", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "pupil", face = "front", uv = { -0.3, 0.6 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- forehead marks
			{ "box", { 0.12, 0.4, 0.12 }, on = "skull", face = "front", uv = { 0.15, 0.72 }, sink = 0.06, color = "spot", mirror = true },
			-- cream cheek ruffs: wide at the cheek, narrowing to a point below the jaw, with a black bar
			{ "box", { 0.75, 1.4, 0.75 }, on = "skull", face = "right", uv = { 0.1, -0.7 }, sink = 0.3, color = "cream", name = "ruff", mirror = true,
				taper = { 0.35, 0.35, axis = "-y" } },
			{ "box", { 0.5, 0.14, 0.12 }, on = "ruff", face = "right", uv = { 0, 0.45 }, sink = 0.08, color = "black", mirror = true },
			-- pointed ears with long black tufts
			{ "box", { 0.6, 0.36, 0.8 }, on = "skull", face = "top", uv = { 0.55, -0.3 }, sink = 0.08, color = "base", name = "ear", mirror = true,
				taper = { 0.25, 0.5, axis = "y" } },
			{ "box", { 0.3, 0.12, 0.4 }, on = "ear", face = "front", uv = { 0, -0.3 }, sink = 0.08, color = "cream", mirror = true },
			{ "box", { 0.12, 0.12, 0.6 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", mirror = true },
		},
		LegF = legs,
		LegB = legs,
		ShinF = paws,
		ShinB = paws,
	},
}
