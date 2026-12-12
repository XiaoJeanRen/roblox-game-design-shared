-- Llama (shaped, 2026-11-28 rollout): Animals/Llama.luau with the shaping pass. Quadruped template.
-- Joints and ends: long legs, cream wool thigh plates on the body side, slim tan shins on two-toed pads (blunt
-- slope); front nearly straight, hind lightly bent; light body, belly rising a little to the rear; tall straight
-- upright neck tapering to a small head; muzzle narrowing to a split upper lip; short fluffy tail held out.
-- Reads as itself: tall upright woolly neck (much taller than the alpaca, no hump unlike the camel); tall
-- banana ears curving in; colourful woven blanket with tassels over the back; cream wool over tan legs and face.
local blanket = {
	{ "box", { 1.7, 1.7, 0.18 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.08, color = "red", name = "blanketTop" },
	{ "box", { 1.4, 0.2, 0.12 }, on = "blanketTop", face = "top", uv = { 0, 0.5 }, sink = 0.04, color = "yellow" },
	{ "box", { 1.4, 0.2, 0.12 }, on = "blanketTop", face = "top", uv = { 0, 0 }, sink = 0.04, color = "teal" },
	{ "box", { 1.4, 0.2, 0.12 }, on = "blanketTop", face = "top", uv = { 0, -0.5 }, sink = 0.04, color = "yellow" },
	{ "box", { 1.7, 1.0, 0.18 }, on = "body", face = "right", uv = { 0, 0.45 }, sink = 0.08, color = "red", name = "blanketSide", mirror = true },
	{ "box", { 1.5, 0.16, 0.12 }, on = "blanketSide", face = "right", uv = { 0, 0.35 }, sink = 0.04, color = "teal", mirror = true },
	{ "box", { 1.5, 0.16, 0.12 }, on = "blanketSide", face = "right", uv = { 0, -0.2 }, sink = 0.04, color = "yellow", mirror = true },
}
-- tassels under the side panel
for _, u in { -0.75, -0.25, 0.25, 0.75 } do
	table.insert(blanket, { "box", { 0.16, 0.3, 0.16 }, on = "blanketSide", face = "bottom", uv = { u, 0 }, sink = 0.05, color = "yellow", mirror = true })
end

local pad = { { "box", { 0.07, 0.2, 0.14 }, on = "hoof", face = "front", uv = { 0, 0 }, sink = 0.1, color = "dark", mat = "smooth" } }

return {
	archetype = "Quadruped",
	name = "Llama",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "C29E6C", wool = "E8D8B8", red = "C22E2A", yellow = "F0BE2C", teal = "1E8478", dark = "2A1E16",
		black = "120D0A", white = "FFFFFF", hoof = "3A2E24", ear = "8E6E48" },
	body = { len = 3.4, w = 2.0, h = 1.9, color = "wool", tuck = 0.85 },
	leg = { len = 2.1, thick = 0.62, depth = 0.7, hoofH = 0.32, knee = true, kneeAt = 0.55, out = 0.06, inset = 0.3, color = "wool", shinColor = "base",
		shape = { taper = 0.58, flare = 1.35, shoulder = 0.38, lean = -2, shinLean = 2, shinTaper = 0.8, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.1, lean = 10, hock = 12 } },
	neck = { len = 3.0, w = 1.0, d = 1.15, angle = 4, at = 0.3, inset = 0.02, taper = 0.82, color = "wool" },
	head = { w = 1.1, h = 1.0, len = 1.3, pitch = 0, color = "base", up = 0.25, fwd = 0.25,
		muzzle = { w = 0.8, h = 0.66, len = 0.6, v = -0.3, sink = 0.3, taper = { 0.82, { 1, 0.8 } } } },
	tail = { len = 0.75, thick = 0.5, angle = 115, at = 0.3, segments = 2, curve = 22, taper = 0.75, color = "wool" },
	add = {
		Body = blanket,
		Neck = {
			-- woolly ruff where the neck meets the body
			{ "box", { 1.2, 0.8, 0.28 }, on = "neck", face = "front", uv = { 0, -0.55 }, sink = 0.12, color = "wool" },
		},
		Head = {
			-- wool cap on the head top
			{ "box", { 0.8, 0.5, 0.25 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.08, color = "wool" },
			{ "box", { 0.3, 0.22, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.06, color = "dark", mat = "smooth" },
			-- split upper lip
			{ "box", { 0.08, 0.34, 0.12 }, on = "muzzle", face = "front", uv = { 0, -0.35 }, sink = 0.05, color = "dark", mat = "smooth" },
			{ "box", { 0.34, 0.36, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
			-- tall banana ears leaning out, dark inside, tips curving back in
			{ "box", { 0.28, 0.24, 0.9 }, on = "skull", face = "top", uv = { 0.62, -0.4 }, sink = 0.1, rot = { 0, 0, -12 }, color = "base", name = "ear", mirror = true },
			{ "box", { 0.16, 0.6, 0.08 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.02, color = "ear", mirror = true },
			{ "box", { 0.24, 0.2, 0.4 }, on = "ear", face = "top", uv = { -0.2, 0 }, sink = 0.15, rot = { 0, 0, 30 }, color = "base", mirror = true,
				taper = { 0.5, 0.6, axis = "y" } },
		},
		ShinF = pad,
		ShinB = pad,
	},
}
