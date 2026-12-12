-- Ram (v1, 2026-11-27, Opus batch): Quadruped template. Bighorn ram: stocky tan-brown body with a big white rump
-- patch and pale belly, dark socks, thick neck, white muzzle, and huge smooth horns that rise from the skull top,
-- curl back, down behind the cheek and forward again: a chain of stepped boxes on each side, thinning to the tip.
local horn = {
	-- up from the outer back corner of the skull top, out and back, down behind the cheek, forward beside it, tip up
	{ "box", { 0.75, 0.75, 0.5 }, on = "skull", face = "top", uv = { 0.66, -0.4 }, sink = 0.1, color = "horn", mat = "smooth", name = "h1", mirror = true },
	{ "box", { 0.9, 0.78, 0.6 }, on = "h1", face = "right", uv = { -0.3, 0.2 }, sink = 0.12, color = "horn", mat = "smooth", name = "h2", mirror = true },
	{ "box", { 0.66, 0.66, 1.0 }, on = "h2", face = "bottom", uv = { 0, -0.35 }, sink = 0.12, color = "horn", mat = "smooth", name = "h3", mirror = true },
	{ "box", { 0.6, 0.58, 0.8 }, on = "h3", face = "front", uv = { 0, -0.5 }, sink = 0.12, color = "horn", mat = "smooth", name = "h4", mirror = true },
	{ "box", { 0.44, 0.44, 0.45 }, on = "h4", face = "front", uv = { 0, 0.4 }, sink = 0.1, color = "horn", mat = "smooth", name = "h5", mirror = true },
	-- growth ridges around the horn (darker bands)
	{ "box", { 0.68, 0.14, 0.86 }, on = "h2", face = "top", uv = { 0, 0.4 }, sink = 0.82, color = "ridge", mat = "smooth", mirror = true },
	{ "box", { 0.74, 0.14, 0.74 }, on = "h3", face = "right", uv = { 0, 0.1 }, sink = 0.7, color = "ridge", mat = "smooth", mirror = true },
}

local head = {
	{ "box", { 0.3, 0.2, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "nose", mat = "smooth" },
	{ "box", { 0.26, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.66, 0.5 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
}
for _, p in horn do table.insert(head, p) end

return {
	archetype = "Quadruped",
	name = "Ram",
	scale = 0.9,
	palette = { base = "8A6038", white = "F2ECE0", pale = "D9C6A6", dark = "3E2A1C", horn = "CDB68C", ridge = "86704A",
		black = "141010", nose = "3A2C26", hoof = "1E1612" },
	body = { len = 3.5, w = 2.1, h = 1.9, chest = true },
	leg = { len = 1.4, thick = 0.62, depth = 0.7, hoofH = 0.35, sock = { h = 0.55, color = "dark" } },
	neck = { len = 1.2, w = 1.4, d = 1.5, angle = 40, at = 0.3 },
	head = { w = 1.45, h = 1.3, len = 1.4, pitch = 15, up = 0.2, fwd = 0.3, muzzle = { w = 0.95, h = 0.75, len = 0.7, v = -0.3, sink = 0.3, color = "white" } },
	tail = { len = 0.6, thick = 0.34, angle = 25, at = 0.3, color = "dark" },
	add = {
		Body = {
			-- white rump patch on the back end, pale belly
			{ "box", { 1.8, 1.4, 0.14 }, on = "body", face = "back", uv = { 0, -0.05 }, sink = 0.07, color = "white" },
			{ "box", { 0.9, 1.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.07, color = "pale" },
		},
		Head = head,
	},
}
