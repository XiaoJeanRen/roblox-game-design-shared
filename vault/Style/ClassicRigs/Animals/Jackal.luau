-- Jackal (v1, 2026-11-27, Opus batch): Quadruped template. Black-backed jackal: slim and leggy, lighter than the
-- Wolf and Fox, tan sides and legs, a black saddle with silver flecks wrapping over the back, pale belly and
-- throat, very large pointed ears, a narrow long muzzle with a black nose, bushy tail with a black tip.
local body = {
	-- black saddle wrapping over the back and upper sides
	{ "box", { 1.58, 0.6, 3.0 }, { 0, 0.48, 0.2 }, "saddle", rel = "body", name = "saddle" },
	{ "box", { 1.1, 2.9, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.05 }, sink = 0.07, color = "pale" },
	{ "box", { 1.0, 0.9, 0.14 }, on = "body", face = "front", uv = { 0, -0.3 }, sink = 0.07, color = "pale" },
}
-- silver flecks on the saddle top, staggered
local row = 0
for v = -0.7, 0.71, 0.35 do
	row += 1
	local us = (row % 2 == 1) and { -0.45, 0.2 } or { -0.15, 0.5 }
	for _, u in us do
		table.insert(body, { "box", { 0.22, 0.22, 0.1 }, on = "saddle", face = "top", uv = { u, v }, sink = 0.05, color = "silver" })
	end
end

return {
	archetype = "Quadruped",
	name = "Jackal",
	scale = 0.9,
	palette = { base = "B0763A", saddle = "1C1815", silver = "8E877C", pale = "EADBBE", black = "120F0D", white = "FFFFFF", amber = "D89A2A", hoof = "7A5028" },
	body = { len = 3.9, w = 1.5, h = 1.5 },
	leg = { len = 2.2, thick = 0.58, depth = 0.62, hoofH = 0.32, out = 0.08 },
	neck = { len = 1.6, w = 1.1, d = 1.2, angle = 35, at = 0.3 },
	head = { w = 1.45, h = 1.25, len = 1.4, pitch = 0, up = 0.2, fwd = 0.3, muzzle = { w = 0.75, h = 0.6, len = 1.45, v = -0.4, sink = 0.25 } },
	tail = { len = 2.1, thick = 0.6, angle = 50, at = 0.3 },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.8, 1.2, 0.2 }, on = "neck", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "pale" },
		},
		Head = {
			-- black nose at the muzzle tip, pale chin
			{ "box", { 0.42, 0.3, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.35 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.6, 0.95, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.15 }, sink = 0.07, color = "pale" },
			-- eyes
			{ "box", { 0.34, 0.32, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, color = "amber", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.24, 0.09 }, on = "eye", face = "front", uv = { 0.1, 0 }, sink = 0.02, color = "black", mat = "smooth", mirror = true },
			-- very large pointed ears with pale insides
			{ "box", { 1.4, 0.24, 1.4 }, on = "skull", face = "top", uv = { 0.5, -0.2 }, sink = 0.62, rot = { 0, 0, 45 }, color = "base", name = "ear", mirror = true },
			{ "box", { 0.6, 0.6, 0.1 }, on = "ear", face = "front", uv = { -0.15, 0.15 }, sink = 0.04, color = "pale", mirror = true },
			-- pale cheeks
			{ "box", { 0.7, 0.4, 0.14 }, on = "skull", face = "right", uv = { 0.45, -0.6 }, sink = 0.07, color = "pale", mirror = true },
		},
		Tail = {
			{ "box", { 1.0, 1.0, 1.3 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.8, color = "base", name = "brush" },
			{ "box", { 0.7, 0.7, 0.4 }, on = "brush", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "black" },
		},
	},
}
