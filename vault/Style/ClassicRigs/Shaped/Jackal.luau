-- Jackal (shaped, 2026-11-28 rollout): Animals/Jackal.luau with the shaping pass. Quadruped template.
-- Species notes: slim and leggy dog - digitigrade legs, front nearly straight with a slight brace, hind bent;
-- light body with a clear tuck; slim neck, head carried over the chest; long narrow muzzle tapering to a black
-- nose; very large pointed ears; bushy tail hanging down and back with a black tip.
-- Reads as itself by: the black saddle with silver flecks wrapping over the back, tan sides and legs, pale belly /
-- throat, huge pointed ears (maned wolf: stilt legs, red; hyena: hump and spots).
local body = {
	-- black saddle wrapping over the back and upper sides
	{ "box", { 1.58, 0.62, 3.0 }, { 0, 0.47, 0.2 }, "saddle", rel = "body", name = "saddle", bevel = 0.1 },
	{ "box", { 1.0, 1.5, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.45 }, sink = 0.07, color = "pale" },
	{ "box", { 1.0, 0.9, 0.14 }, on = "body", face = "front", uv = { 0, -0.3 }, sink = 0.07, color = "pale" },
}
local row = 0
for v = -0.7, 0.71, 0.35 do
	row += 1
	local us = (row % 2 == 1) and { -0.45, 0.2 } or { -0.15, 0.5 }
	for _, u in us do
		table.insert(body, { "box", { 0.22, 0.22, 0.1 }, on = "saddle", face = "top", uv = { u, v }, sink = 0.05, color = "silver" })
	end
end

return {
	archetype = "Quadruped",
	name = "Jackal",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "B0763A", saddle = "1C1815", silver = "8E877C", pale = "EADBBE", black = "120F0D", white = "FFFFFF", amber = "D89A2A", hoof = "5A3A1E" },
	body = { len = 3.9, w = 1.5, h = 1.5, tuck = 0.8 },
	leg = { len = 2.2, thick = 0.52, depth = 0.58, hoofH = 0.3, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.35,
		shape = { taper = 0.55, flare = 1.4, shoulder = 0.45, lean = -4, shinLean = 3, shinTaper = 0.8, hoofSlope = 0.8 },
		hind = { thick = 1.05, depth = 1.05, lean = 14, hock = 16 } },
	neck = { len = 1.2, w = 0.9, d = 1.0, angle = 28, at = 0.3, inset = 0.08, taper = 0.85 },
	head = { w = 1.45, h = 1.2, len = 1.35, pitch = 0, up = 0.25, fwd = 0.35,
		muzzle = { w = 0.72, h = 0.56, len = 1.4, v = -0.42, sink = 0.25, taper = { 0.6, { 1, 0.65 } } } },
	tail = { len = 2.2, thick = 0.62, angle = 44, at = 0.32, segments = 3, curve = 8, taper = 0.85, tuft = { thick = 0.6, len = 0.5, color = "black" } },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.7, 1.0, 0.2 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.13, color = "pale" },
		},
		Head = {
			{ "box", { 0.34, 0.26, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.55, 0.95, 0.2 }, on = "muzzle", face = "bottom", uv = { 0, 0.1 }, sink = 0.07, color = "pale" },
			{ "box", { 0.34, 0.32, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.4 }, color = "amber", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.24, 0.09 }, on = "eye", face = "front", uv = { 0.1, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true },
			-- very large pointed ears: tapered to a point, pale inside
			{ "box", { 0.78, 0.4, 1.2 }, on = "skull", face = "top", uv = { 0.52, -0.25 }, sink = 0.1, color = "base", name = "ear", mirror = true,
				taper = { 0.15, 0.4, axis = "y" } },
			{ "box", { 0.42, 0.6, 0.12 }, on = "ear", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "pale", mirror = true,
				taper = { 0.25, 1, axis = "y" } },
			{ "box", { 0.6, 0.45, 0.14 }, on = "skull", face = "front", uv = { 0.68, -0.6 }, sink = 0.07, color = "pale", mirror = true },
		},
		Tail = {
			-- bushy middle over the second piece
			{ "box", { 0.85, 0.95, 0.85 }, { 0, 0, 0 }, "base", rel = "tail2", bevel = 0.12 },
		},
	},
}
