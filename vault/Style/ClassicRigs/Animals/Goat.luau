-- Goat (v1, 2026-11-27, Opus batch): Quadruped template. White billy goat, slim and leggy for this style: tan
-- socks and saddle, backward-curving smooth horns, tan chin beard, floppy side ears, short raised tail.
local horn = {
	{ "box", { 0.24, 0.26, 0.75 }, on = "skull", face = "top", uv = { 0.5, 0.05 }, sink = 0.12, rot = { 30, 0, 0 }, color = "horn", mat = "smooth", name = "horn1", mirror = true },
	{ "box", { 0.2, 0.2, 0.65 }, on = "horn1", face = "top", uv = { 0, -0.3 }, sink = 0.12, rot = { 50, 0, 0 }, color = "horn", mat = "smooth", name = "horn2", mirror = true },
}

return {
	archetype = "Quadruped",
	name = "Goat",
	scale = 0.8,
	palette = { base = "F2EEE6", tan = "B98A52", horn = "6E604C", nose = "2A201A", black = "120D0A", white = "FFFFFF", hoof = "3A3029", ear = "E8B9A8" },
	body = { len = 3.5, w = 1.8, h = 1.8 },
	leg = { len = 2.1, thick = 0.68, depth = 0.76, hoofH = 0.38, sock = { h = 0.8, color = "tan" } },
	neck = { len = 1.95, w = 1.0, d = 1.1, angle = 22, at = 0.3 },
	head = { w = 1.3, h = 1.2, len = 1.45, pitch = 12, up = 0.2, fwd = 0.3, muzzle = { w = 1.0, h = 0.85, len = 0.75, v = -0.25, sink = 0.3 } },
	tail = { len = 0.7, thick = 0.4, angle = 150, at = 0.3, color = "tan" },
	add = {
		Body = {
			-- tan saddle along the back
			{ "box", { 0.85, 2.2, 0.14 }, on = "body", face = "top", uv = { 0, -0.05 }, sink = 0.07, color = "tan" },
		},
		Head = (function()
			local t = {
				{ "box", { 0.46, 0.3, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "nose", mat = "smooth" },
				{ "box", { 0.34, 0.42, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
				{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
				-- chin beard hanging under the muzzle
				{ "box", { 0.38, 0.4, 0.85 }, on = "muzzle", face = "bottom", uv = { 0, 0.35 }, sink = 0.1, color = "tan" },
				-- floppy ears sticking out sideways and a little down
				{ "box", { 0.7, 0.32, 0.75 }, on = "skull", face = "right", uv = { -0.25, 0.25 }, sink = 0.1, rot = { 0, 0, -20 }, color = "base", name = "ear", mirror = true },
				{ "box", { 0.4, 0.18, 0.14 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.07, color = "ear", mirror = true },
			}
			for _, p in horn do table.insert(t, p) end
			return t
		end)(),
	},
}
