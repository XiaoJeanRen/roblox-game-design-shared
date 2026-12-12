-- Numbat (v1, 2026-11-27, Opus batch): Quadruped template. Small, low marsupial: rusty-red front half, the rear
-- half black crossed by bold white bands over the back, a long pointed snout, a dark stripe through the eye with
-- a white line under it, small pointed ears, and a long bushy bottle-brush tail held up.
local body = {
	-- black rear half
	{ "box", { 1.28, 1.18, 1.8 }, { 0, 0, 0.86 }, "dark", rel = "body", name = "rear" },
	-- pale belly under the front half
	{ "box", { 0.6, 1.0, 0.12 }, on = "body", face = "bottom", uv = { 0, 0.35 }, sink = 0.06, color = "cream" },
}
-- white bands over the back and down the sides
for _, z in { 0.2, 0.7, 1.2 } do
	table.insert(body, { "box", { 1.36, 0.75, 0.18 }, { 0, 0.26, z }, "white", rel = "body" })
end

local head = {
	-- pointed snout tip with a black nose
	{ "box", { 0.34, 0.3, 0.4 }, on = "muzzle", face = "front", uv = { 0, -0.15 }, sink = 0.1, color = "base", name = "tip" },
	{ "box", { 0.22, 0.18, 0.1 }, on = "tip", face = "front", uv = { 0, 0.2 }, sink = 0.04, color = "black", mat = "smooth" },
	-- eyes: white patch, black pupil
	{ "box", { 0.26, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.3 }, color = "white", name = "ring", mirror = true },
	{ "box", { 0.16, 0.18, 0.09 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- dark eye stripe along the side of the face, white line below it
	{ "box", { 1.0, 0.18, 0.12 }, on = "skull", face = "right", uv = { -0.05, 0.3 }, sink = 0.06, color = "black", mirror = true },
	{ "box", { 0.9, 0.12, 0.12 }, on = "skull", face = "right", uv = { 0, 0.02 }, sink = 0.06, color = "white", mirror = true },
	-- small pointed ears
	{ "box", { 0.38, 0.14, 0.38 }, on = "skull", face = "top", uv = { 0.6, -0.45 }, sink = 0.19, rot = { 0, 0, 45 }, color = "base", mirror = true },
}

-- bottle-brush tail: alternating wide and narrow tufts along it
local tail = {}
for i, y in { -0.85, -0.45, -0.05, 0.35, 0.75 } do
	local wide = (i % 2 == 1)
	table.insert(tail, { "box", { wide and 0.85 or 0.7, 0.42, wide and 0.85 or 0.7 }, { 0, y, 0 }, wide and "brush" or "dark", rel = "tail" })
end

return {
	archetype = "Quadruped",
	name = "Numbat",
	scale = 0.8,
	palette = { base = "9C4420", dark = "1E1612", white = "F4EEE2", cream = "E8C8A0", brush = "5A4A40", black = "0A0806", hoof = "2A1E18" },
	body = { len = 3.4, w = 1.2, h = 1.1 },
	leg = { len = 0.75, thick = 0.42, depth = 0.48, hoofH = 0.24, out = 0.1, inset = 0.2, hind = { thick = 1.05, depth = 1.05, lean = 0 } },
	neck = { len = 0.85, w = 0.85, d = 0.85, angle = 70, at = 0.15 },
	head = { w = 1.0, h = 0.85, len = 0.85, pitch = 12, up = 0.2, fwd = 0.3, muzzle = { w = 0.56, h = 0.46, len = 0.8, v = -0.3, sink = 0.2 } },
	tail = { len = 2.2, thick = 0.4, angle = 125, at = 0.3, color = "dark" },
	add = {
		Body = body,
		Head = head,
		Tail = tail,
	},
}
