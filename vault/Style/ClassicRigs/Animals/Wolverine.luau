-- Wolverine (v1, 2026-11-27, Opus batch): Quadruped template. Low, broad, small bear-like weasel: dark brown,
-- a pale tan band along each side from shoulder to rump, a pale band across the forehead, small round ears,
-- short thick legs on big dark paws with long pale claws, a short bushy tail.
local claws = {}
for _, u in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(claws, { "box", { 0.12, 0.12, 0.32 }, on = "hoof", face = "front", uv = { u, -0.35 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Wolverine",
	scale = 1.0,
	palette = { base = "3A2618", band = "C99A5C", brow = "A88E6A", dark = "1E140D", snout = "5A3E2A", claw = "EEE4D2", black = "100B08", white = "FFFFFF", eye = "E8D8B8", hoof = "24170E" },
	body = { len = 3.8, w = 2.3, h = 1.6 },
	leg = { len = 1.05, thick = 0.8, depth = 0.85, hoofH = 0.38, out = 0.12, inset = 0.25, hind = { thick = 1.0, depth = 1.0, lean = 0 } },
	neck = { len = 1.2, w = 1.6, d = 1.4, angle = 55, at = 0.2 },
	head = { w = 1.75, h = 1.4, len = 1.3, pitch = 0, up = 0.25, fwd = 0.3, muzzle = { w = 1.0, h = 0.7, len = 0.65, v = -0.35, sink = 0.3, color = "snout" } },
	tail = { len = 1.3, thick = 0.75, angle = 60, at = 0.3 },
	add = {
		Body = {
			-- pale side band from shoulder to rump
			{ "box", { 3.4, 0.55, 0.14 }, on = "body", face = "right", uv = { 0, 0.1 }, sink = 0.07, color = "band", mirror = true },
		},
		Head = {
			-- pale forehead band, wrapping to the sides
			{ "box", { 1.45, 0.28, 0.14 }, on = "skull", face = "front", uv = { 0, 0.62 }, sink = 0.07, color = "brow" },
			{ "box", { 1.0, 0.28, 0.14 }, on = "skull", face = "right", uv = { 0.2, 0.62 }, sink = 0.07, color = "brow", mirror = true },
			-- eyes: pale patch, dark pupil
			{ "box", { 0.36, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.22 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.2, 0.24, 0.09 }, on = "eye", face = "front", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			-- nose
			{ "box", { 0.5, 0.3, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "black", mat = "smooth" },
			-- small round ears
			{ "box", { 0.45, 0.4, 0.35 }, on = "skull", face = "top", uv = { 0.78, -0.3 }, sink = 0.08, color = "base", name = "ear", mirror = true },
			{ "box", { 0.25, 0.22, 0.1 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.04, color = "brow", mirror = true },
		},
		Tail = {
			{ "box", { 0.95, 0.95, 0.8 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.55, color = "base", name = "brush" },
		},
		LegF = claws,
		LegB = claws,
	},
}
