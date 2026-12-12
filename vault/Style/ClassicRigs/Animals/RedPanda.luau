-- RedPanda (v1, 2026-11-27, Opus batch): Quadruped template. Small, low and round: rust-red body, black legs and
-- belly, big wide rust head with a white face mask (white muzzle, cheek patches and eyebrow spots) crossed by dark
-- tear marks under the eyes, white ears with dark centres, and a long thick bushy tail with light rings.
local tail = {}
for _, y in { -1.0, -0.45, 0.1, 0.65 } do
	table.insert(tail, { "box", { 0.92, 0.26, 0.92 }, { 0, y, 0 }, "light", rel = "tail" })
end
table.insert(tail, { "box", { 0.7, 0.36, 0.7 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.14, color = "tear" })

return {
	archetype = "Quadruped",
	name = "RedPanda",
	scale = 0.8,
	palette = { base = "B8461C", light = "F0C08A", white = "F4F0E8", black = "1E1614", tear = "6A2810", nose = "141010", hoof = "120E0C", legc = "2A1E1A" },
	body = { len = 2.7, w = 1.6, h = 1.4 },
	leg = { len = 0.85, thick = 0.55, depth = 0.6, hoofH = 0.25, color = "legc", inset = 0.2 },
	neck = { len = 1.0, w = 1.15, d = 1.2, angle = 75, at = 0.15 },
	head = { w = 1.9, h = 1.45, len = 1.2, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 0.8, h = 0.5, len = 0.5, v = -0.5, sink = 0.25, color = "white" } },
	tail = { len = 2.9, thick = 0.82, angle = 95, at = 0.3 },
	add = {
		Body = {
			{ "box", { 0.6, 1.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.07, color = "black" },
		},
		Neck = {
			{ "box", { 0.8, 0.7, 0.14 }, on = "neck", face = "front", uv = { 0, -0.2 }, sink = 0.07, color = "black" },
		},
		Head = {
			-- white mask: cheek patches and eyebrow spots
			{ "box", { 0.42, 0.5, 0.12 }, on = "skull", face = "front", uv = { 0.74, -0.35 }, sink = 0.06, color = "white", mirror = true },
			{ "box", { 0.3, 0.2, 0.12 }, on = "skull", face = "front", uv = { 0.42, 0.72 }, sink = 0.06, color = "white", mirror = true },
			-- eyes and the dark tear marks running down from them
			{ "box", { 0.26, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.45, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.16, 0.6, 0.12 }, on = "skull", face = "front", uv = { 0.5, -0.32 }, sink = 0.05, color = "tear", mirror = true },
			-- nose and mouth
			{ "box", { 0.3, 0.2, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, sink = 0.05, color = "nose", mat = "smooth" },
			{ "box", { 0.07, 0.2, 0.07 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.02, color = "nose", mat = "smooth" },
			-- white ears with dark centres
			{ "box", { 0.55, 0.22, 0.5 }, on = "skull", face = "top", uv = { 0.66, -0.3 }, sink = 0.08, color = "white", name = "ear", mirror = true },
			{ "box", { 0.33, 0.3, 0.1 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.04, color = "tear", mirror = true },
		},
		Tail = tail,
	},
}
