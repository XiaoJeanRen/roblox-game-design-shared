-- Pangolin (v1, 2026-11-27, Opus batch): Quadruped template. Dark brown body covered in lighter brown scale plates
-- (a loop of staggered rows on the back and sides, tilted a little and spaced so the dark gaps read as overlaps),
-- small pale scale-free head with a narrow pointed snout, very long thick tail ringed with scale bands, short pale
-- legs with pale claws, pale belly.
local body, tail, claws = {}, {}, {}

-- back: staggered rows of tilted plates (v = forward on the top face)
local row = 0
for v = -0.85, 0.86, 0.34 do
	row += 1
	local us = (row % 2 == 1) and { -0.55, 0, 0.55 } or { -0.28, 0.28 }
	for _, u in us do
		table.insert(body, { "box", { 0.34, 0.32, 0.2 }, on = "body", face = "top", uv = { u, v }, sink = 0.1, rot = { 20, 0, 0 }, color = "scale" })
	end
end
-- sides: three staggered rows (u = forward on side faces)
for r, v in { 0.5, 0.0, -0.48 } do
	local start = (r % 2 == 1) and -0.8 or -0.65
	for u = start, 0.82, 0.34 do
		table.insert(body, { "box", { 0.32, 0.26, 0.2 }, on = "body", face = "right", uv = { u, v }, sink = 0.06, color = "scale", mirror = true })
	end
end
-- pale belly
table.insert(body, { "box", { 0.7, 1.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.03 }, sink = 0.07, color = "skin" })

-- tail: scale bands with dark gaps, getting smaller toward the tip (tail local y runs toward the body)
for i, y in { -1.45, -1.05, -0.65, -0.25, 0.15, 0.55, 0.95, 1.35 } do
	local s = 0.97 + i * 0.015
	table.insert(tail, { "box", { s, 0.22, s }, { 0, y, 0 }, "scale", rel = "tail" })
end
table.insert(tail, { "box", { 0.6, 0.4, 0.6 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.12, color = "scale" })

for _, u in { -0.5, 0.0, 0.5 } do
	table.insert(claws, { "box", { 0.1, 0.12, 0.2 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Pangolin",
	scale = 0.9,
	palette = { base = "35200F", scale = "8A5A30", skin = "A07C62", claw = "F0E6D4", black = "141010", white = "FFFFFF", nose = "3A2A24" },
	body = { len = 3.0, w = 1.6, h = 1.4 },
	leg = { len = 0.55, thick = 0.5, depth = 0.58, hoofH = 0.25, color = "skin", hoof = "skin", out = 0.12, inset = 0.2 },
	neck = { len = 0.9, w = 1.1, d = 1.1, angle = 95, at = 0.1 },
	head = { w = 0.9, h = 0.8, len = 0.8, pitch = 12, up = 0.15, fwd = 0.3, color = "skin", muzzle = { w = 0.44, h = 0.4, len = 0.85, v = -0.3, sink = 0.2 } },
	tail = { len = 3.2, thick = 0.85, angle = 84, at = 0.25 },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.7, 0.5, 0.16 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.06, color = "scale" },
			{ "box", { 0.7, 0.5, 0.14 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "skin" },
		},
		Head = {
			{ "box", { 0.18, 0.14, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "nose", mat = "smooth" },
			{ "box", { 0.2, 0.2, 0.1 }, on = "skull", face = "front", uv = { 0.68, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
			-- one scale plate on the back of the head top
			{ "box", { 0.6, 0.34, 0.16 }, on = "skull", face = "top", uv = { 0, -0.5 }, sink = 0.06, color = "scale" },
		},
		Tail = tail,
		LegF = claws,
		LegB = claws,
	},
}
