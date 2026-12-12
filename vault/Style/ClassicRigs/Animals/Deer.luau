-- Deer (v1, 2026-11-27, Opus batch): Quadruped template with knees. Red-brown stag, slender for this style:
-- long knee legs with dark hooves, upright neck with a white throat patch, branched smooth antlers, big side ears,
-- white spots on the back and sides, white rump patch and belly, short raised tail.
local spots = {}
for _, uv in { { -0.5, 0.45 }, { -0.1, 0.55 }, { 0.3, 0.4 }, { 0.6, 0.6 }, { -0.3, 0.05 }, { 0.15, 0.1 } } do
	table.insert(spots, { "box", { 0.32, 0.32, 0.14 }, on = "body", face = "right", uv = uv, sink = 0.07, color = "white", mirror = true })
end
for _, uv in { { -0.45, 0.55 }, { 0.45, 0.2 }, { -0.4, -0.25 }, { 0.4, -0.5 } } do
	table.insert(spots, { "box", { 0.32, 0.32, 0.14 }, on = "body", face = "top", uv = uv, sink = 0.07, color = "white" })
end
-- rump and belly
table.insert(spots, { "box", { 1.3, 1.2, 0.14 }, on = "body", face = "back", uv = { 0, 0.2 }, sink = 0.07, color = "white" })
table.insert(spots, { "box", { 1.1, 2.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "white" })

return {
	archetype = "Quadruped",
	name = "Deer",
	scale = 0.85,
	palette = { base = "74411D", white = "F4EDE0", antler = "D9C28F", nose = "1A1410", black = "120D0A", hoof = "2E2620", ear = "E2A9A0" },
	body = { len = 3.6, w = 1.7, h = 1.7 },
	leg = { len = 2.7, thick = 0.62, knee = true, hoofH = 0.4, hind = { thick = 1.1, depth = 1.35, lean = 12 } },
	neck = { len = 2.1, w = 1.1, d = 1.2, angle = 22, at = 0.25 },
	head = { w = 1.4, h = 1.3, len = 1.5, pitch = 15, up = 0.15, fwd = 0.3, muzzle = { w = 1.0, h = 0.8, len = 0.7, v = -0.2, sink = 0.3 } },
	tail = { len = 0.8, thick = 0.4, angle = 140, at = 0.3 },
	add = {
		Body = spots,
		Neck = {
			{ "box", { 0.7, 0.6, 0.14 }, on = "neck", face = "front", uv = { 0, 0.6 }, sink = 0.07, color = "white" },
		},
		Head = {
			{ "box", { 0.5, 0.32, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "nose", mat = "smooth" },
			{ "box", { 0.7, 0.3, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.2 }, sink = 0.07, color = "white" },
			{ "box", { 0.34, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- big ears out to the sides, pink inside
			{ "box", { 0.4, 0.55, 0.8 }, on = "skull", face = "right", uv = { -0.35, 0.55 }, sink = 0.1, rot = { 0, 0, 20 }, color = "base", name = "ear", mirror = true },
			{ "box", { 0.24, 0.35, 0.14 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.07, color = "ear", mirror = true },
			-- antlers: beam up, a forward tine, then a beam out and up with a back tine
			{ "box", { 0.24, 0.24, 1.0 }, on = "skull", face = "top", uv = { 0.6, -0.2 }, sink = 0.1, color = "antler", mat = "smooth", name = "antler1", mirror = true },
			{ "box", { 0.2, 0.2, 0.55 }, on = "antler1", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "antler", mat = "smooth", mirror = true },
			{ "box", { 0.2, 0.2, 0.45 }, on = "antler1", face = "top", uv = { 0, 0 }, sink = 0.05, color = "antler", mat = "smooth", mirror = true },
			{ "box", { 0.22, 0.22, 0.65 }, on = "antler1", face = "right", uv = { 0, 0.55 }, sink = 0.05, color = "antler", mat = "smooth", name = "antlerOut", mirror = true },
			{ "box", { 0.2, 0.2, 0.75 }, on = "antlerOut", face = "top", uv = { 0, 0 }, sink = 0.05, color = "antler", mat = "smooth", name = "antlerTip", mirror = true },
			{ "box", { 0.18, 0.18, 0.4 }, on = "antlerTip", face = "back", uv = { 0, 0.3 }, sink = 0.05, color = "antler", mat = "smooth", mirror = true },
		},
	},
}
