-- Scorpion (v1, 2026-11-27): Insect template. Long low sand-coloured body, pincers held forward (`claw`), four leg
-- pairs, segmented tail curling up over the back (`tail`) ending in a dark smooth sting, darker plate bands.
local abd = {}
for i = 0, 2 do
	table.insert(abd, { "box", { 1.3, 0.16, 0.14 }, on = "abdomen", face = "top", uv = { 0, 0.55 - i * 0.5 }, sink = 0.07, color = "dark" })
end
return {
	archetype = "Insect",
	name = "Scorpion",
	scale = 0.9,
	palette = { base = "D9A65A", dark = "9A6630", sting = "3A2414", black = "141012", white = "F6F3EA" },
	body = { len = 1.6, w = 1.4, h = 0.7, float = 0.5 },
	head = { len = 0.8, w = 1.15, h = 0.55, up = -0.05 },
	abdomen = { len = 2.2, w = 1.6, h = 0.75, up = 0 },
	leg = { pairs = 4, up = 0.75, rise = 30, splay = 32, thick = 0.22, fan = 45, hip = 0.45, lowerColor = "dark" },
	claw = { len = 1.4, thick = 0.3, yaw = 72, size = { 1.1, 0.6, 0.65 }, clawColor = "dark" },
	tail = { segs = 5, len = 0.85, w = 0.6, h = 0.55, curl = 44, sting = { len = 0.6, t = 0.22, color = "sting" } },
	add = {
		Head = {
			{ "box", { 0.18, 0.18, 0.1 }, on = "skull", face = "top", uv = { 0.25, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.07, 0.07, 0.07 }, on = "eye", face = "top", uv = { 0.3, 0.3 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.14, 0.14, 0.1 }, on = "skull", face = "front", uv = { 0.7, 0.2 }, color = "black", mat = "smooth", mirror = true },
		},
		Abdomen = abd,
	},
}
