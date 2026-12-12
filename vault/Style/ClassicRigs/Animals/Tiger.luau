-- Tiger (v1, 2026-11-27, Opus batch): Quadruped template. Long low orange cat (no mane): black stripes down the
-- back and sides and on the head, white muzzle, cheek ruffs and belly, pink nose, small round ears, long tail
-- ringed in black with a black tip.
local body = {
	{ "box", { 1.3, 3.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "white" },
}
-- side stripes (upper part of the side, clear of the belly) and matching stripes across the back
for i, u in { -0.7, -0.38, -0.05, 0.28, 0.6 } do
	local h = (i % 2 == 0) and 0.95 or 1.2
	table.insert(body, { "box", { 0.26, h, 0.14 }, on = "body", face = "right", uv = { u, 0.3 }, sink = 0.07, color = "black", mirror = true })
	table.insert(body, { "box", { 1.4, 0.26, 0.14 }, on = "body", face = "top", uv = { 0, -u }, sink = 0.07, color = "black" })
end

local tail = {}
for _, y in { -0.75, -0.25, 0.25 } do
	table.insert(tail, { "box", { 0.4, 0.18, 0.4 }, { 0, y, 0 }, "black", rel = "tail" })
end

return {
	archetype = "Quadruped",
	name = "Tiger",
	scale = 0.95,
	palette = { base = "E2761C", black = "15100C", white = "F5EFE4", nose = "D9868A", white2 = "FFFFFF", hoof = "F5EFE4" },
	body = { len = 4.9, w = 2.1, h = 1.95 },
	leg = { len = 1.8, thick = 0.9, depth = 1.0, hoofH = 0.4 },
	neck = { len = 1.4, w = 1.6, d = 1.6, angle = 50, at = 0.25 },
	head = { w = 2.0, h = 1.7, len = 1.7, pitch = 0, up = 0.2, fwd = 0.35, muzzle = { w = 1.3, h = 0.85, len = 0.7, v = -0.4, sink = 0.3, color = "white" } },
	tail = { len = 2.6, thick = 0.32, angle = 60, at = 0.3, tuft = { thick = 0.36, len = 0.45, color = "black" } },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.24, 0.9, 0.14 }, on = "neck", face = "right", uv = { 0, 0.2 }, sink = 0.07, color = "black", mirror = true },
		},
		Head = {
			{ "box", { 0.5, 0.32, 0.18 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, sink = 0.05, color = "nose", mat = "smooth" },
			{ "box", { 0.1, 0.28, 0.06 }, on = "muzzle", face = "front", uv = { 0, -0.2 }, color = "black", mat = "smooth" },
			{ "box", { 0.4, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.42 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.13, 0.13, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white2", mat = "smooth", mirror = true },
			-- white cheek ruffs
			{ "box", { 0.9, 0.7, 0.2 }, on = "skull", face = "right", uv = { 0.45, -0.45 }, sink = 0.05, color = "white", mirror = true },
			-- forehead and head-top stripes
			{ "box", { 0.14, 0.5, 0.14 }, on = "skull", face = "front", uv = { 0, 0.7 }, sink = 0.07, color = "black" },
			{ "box", { 0.14, 0.35, 0.14 }, on = "skull", face = "front", uv = { 0.25, 0.75 }, sink = 0.07, color = "black", mirror = true },
			{ "box", { 1.2, 0.2, 0.14 }, on = "skull", face = "top", uv = { 0, -0.1 }, sink = 0.07, color = "black" },
			{ "box", { 0.9, 0.2, 0.14 }, on = "skull", face = "top", uv = { 0, -0.55 }, sink = 0.07, color = "black" },
			-- side-of-head stripes
			{ "box", { 0.2, 0.6, 0.14 }, on = "skull", face = "right", uv = { -0.2, 0.3 }, sink = 0.07, color = "black", mirror = true },
			-- small round ears with white insides
			{ "box", { 0.55, 0.45, 0.4 }, on = "skull", face = "top", uv = { 0.6, 0.45 }, sink = 0.1, color = "base", name = "ear", mirror = true },
			{ "box", { 0.3, 0.25, 0.14 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "white", mirror = true },
		},
		Tail = tail,
	},
}
