-- Badger (v1, 2026-11-27, Opus batch): Quadruped template. Low wide warm-grey body, black legs, belly and throat,
-- white wedge head with two bold black stripes running over the skull and down through the eyes, black nose,
-- small black ears with white tips, long white front claws and a short grey tail.
local claws = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.14, 0.14, 0.24 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Badger",
	scale = 0.9,
	palette = { base = "6B635A", black = "161414", white = "F4F1EA", claw = "E8E0D0", hoof = "161414", dark = "4A443E", eye = "4A2A18" },
	body = { len = 3.6, w = 2.5, h = 1.45 },
	leg = { len = 0.65, thick = 0.7, depth = 0.75, hoofH = 0.25, out = 0.15, inset = 0.25, color = "black" },
	neck = { len = 1.0, w = 1.4, d = 1.2, angle = 85, at = 0.1, color = "black" },
	head = { w = 1.75, h = 1.25, len = 1.25, pitch = 10, up = 0.2, fwd = 0.3, color = "white",
		muzzle = { w = 0.8, h = 0.55, len = 0.75, v = -0.35, sink = 0.25 } },
	tail = { len = 0.9, thick = 0.55, angle = 115, at = 0.3 },
	add = {
		Body = {
			{ "box", { 1.8, 2.8, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "black" },
			-- darker grizzled saddle on the back
			{ "box", { 1.6, 2.2, 0.14 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.07, color = "dark" },
		},
		Head = {
			-- two black stripes: over the skull top and down the face through the eyes
			{ "box", { 0.38, 1.33, 0.12 }, on = "skull", face = "top", uv = { 0.45, 0 }, sink = 0.06, color = "black", mirror = true },
			{ "box", { 0.38, 1.05, 0.12 }, on = "skull", face = "front", uv = { 0.45, 0.02 }, sink = 0.06, color = "black", name = "stripe", mirror = true },
			{ "box", { 0.24, 0.26, 0.1 }, on = "stripe", face = "front", uv = { 0, 0.1 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- nose
			{ "box", { 0.42, 0.28, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.35 }, sink = 0.05, color = "black", mat = "smooth" },
			-- small black ears with white tips
			{ "box", { 0.36, 0.28, 0.3 }, on = "skull", face = "top", uv = { 0.74, -0.65 }, sink = 0.08, color = "black", name = "ear", mirror = true },
			{ "box", { 0.4, 0.32, 0.1 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.04, color = "white", mirror = true },
		},
		LegF = claws,
		Tail = {},
	},
}
