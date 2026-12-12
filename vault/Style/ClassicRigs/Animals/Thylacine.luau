-- Thylacine (v1, 2026-11-27, Opus batch): Quadruped template. Sandy-brown dog-shaped marsupial with bold dark
-- stripes across the rear half of the back and the tail base, a stiff thick straight tail held level, a long
-- narrow snout and short round ears.
local head = {
	{ "box", { 0.24, 0.16, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.55 }, sink = 0.05, color = "black", mat = "smooth" },
	{ "box", { 0.34, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.5 }, color = "pale", name = "eyepatch", mirror = true },
	{ "box", { 0.2, 0.2, 0.1 }, on = "eyepatch", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- pale chin under the snout
	{ "box", { 0.36, 0.6, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" },
	-- short round ears
	{ "box", { 0.34, 0.12, 0.36 }, on = "skull", face = "top", uv = { 0.55, -0.4 }, sink = 0.05, color = "base", name = "ear", mirror = true },
	{ "box", { 0.22, 0.08, 0.12 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.04, color = "base", mirror = true },
	{ "box", { 0.22, 0.24, 0.08 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.04, color = "pink", mirror = true },
}

-- bold dark stripes over the rear half of the back (wrap over the top, end down the flanks)
local body = {
	{ "box", { 0.7, 2.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "pale" },
}
for _, z in { 0.25, 0.65, 1.05, 1.45 } do
	table.insert(body, { "box", { 1.38, 0.7, 0.18 }, { 0, 0.3, z }, "stripe", rel = "body" })
end

-- stiff thick tail: stripes at the base
local tail = {
	{ "box", { 0.53, 0.14, 0.53 }, { 0, 0.62, 0 }, "stripe", rel = "tail" },
	{ "box", { 0.53, 0.14, 0.53 }, { 0, 0.3, 0 }, "stripe", rel = "tail" },
}

return {
	archetype = "Quadruped",
	name = "Thylacine",
	scale = 0.9,
	palette = { base = "9A7446", pale = "D8C3A0", stripe = "2A1D14", black = "141110", white = "FFFFFF", pink = "B9837A", hoof = "5A4432" },
	body = { len = 3.4, w = 1.3, h = 1.2 },
	leg = { len = 1.6, thick = 0.45, depth = 0.5, hoofH = 0.2, out = 0.06 },
	neck = { len = 1.0, w = 0.8, d = 0.85, angle = 50, at = 0.3 },
	head = { w = 1.0, h = 0.85, len = 0.85, pitch = 5, up = 0.2, fwd = 0.25, muzzle = { w = 0.5, h = 0.4, len = 0.85, v = -0.3, sink = 0.15 } },
	tail = { len = 1.9, thick = 0.45, angle = 100, at = 0.3 },
	add = {
		Body = body,
		Head = head,
		Tail = tail,
	},
}
