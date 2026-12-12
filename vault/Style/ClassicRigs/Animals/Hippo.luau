-- Hippo (v1, 2026-11-27, Opus batch): Quadruped template. Purple-grey barrel on very short stumpy legs: round deep
-- body with a pink-ish belly, small head on a thick neck carrying an enormous wide muzzle (wider than the head)
-- with a pink mouth line, four white tusk teeth, nostril bumps on top, eye bumps on top of the skull, tiny ears.
local toes = {}
for _, u in { -0.5, 0.5 } do
	table.insert(toes, { "box", { 0.3, 0.2, 0.12 }, on = "hoof", face = "front", uv = { u, -0.2 }, sink = 0.05, color = "dark", mat = "smooth" })
end

local head = {
	-- mouth line and pink lip corners
	{ "box", { 2.7, 0.2, 0.1 }, on = "muzzle", face = "front", uv = { 0, -0.35 }, color = "pink", mat = "smooth" },
	{ "box", { 0.9, 0.2, 0.1 }, on = "muzzle", face = "right", uv = { 0.4, -0.35 }, color = "pink", mat = "smooth", mirror = true },
	-- nostril bumps on top of the muzzle
	{ "box", { 0.5, 0.45, 0.3 }, on = "muzzle", face = "top", uv = { 0.45, 0.45 }, sink = 0.1, color = "base", name = "nose", mirror = true },
	{ "box", { 0.22, 0.14, 0.08 }, on = "nose", face = "top", uv = { 0, 0 }, color = "black", mat = "smooth", mirror = true },
	-- eye bumps on top of the skull
	{ "box", { 0.6, 0.5, 0.5 }, on = "skull", face = "top", uv = { 0.55, 0.3 }, sink = 0.1, color = "base", name = "brow", mirror = true },
	{ "box", { 0.36, 0.32, 0.1 }, on = "brow", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
	-- tiny ears at the back corners
	{ "box", { 0.3, 0.25, 0.35 }, on = "skull", face = "top", uv = { 0.75, -0.7 }, sink = 0.08, color = "base", mirror = true },
}
-- tusk teeth: two big outer ones, two small inner ones, standing up from the mouth line
for _, t in { { 0.7, 0.28, 0.5 }, { 0.3, 0.2, 0.32 } } do
	table.insert(head, { "box", { t[2], t[3], 0.18 }, on = "muzzle", face = "front", uv = { t[1], -0.35 + t[3] * 0.6 }, sink = 0.04, color = "tusk", mat = "smooth", mirror = true })
end

return {
	archetype = "Quadruped",
	name = "Hippo",
	scale = 1.0,
	palette = { base = "5A4D58", belly = "967482", dark = "3E3140", pink = "E68A9E", tusk = "F4EEDC", black = "120D10", white = "FFFFFF", hoof = "4E3F4C" },
	body = { len = 4.8, w = 3.3, h = 2.9 },
	leg = { len = 0.85, thick = 1.15, depth = 1.2, hoofH = 0.35 },
	neck = { len = 1.2, w = 2.7, d = 2.4, angle = 80, at = 0.05 },
	head = { w = 2.4, h = 1.6, len = 1.5, pitch = 0, up = 0.25, fwd = 0.25, muzzle = { w = 3.0, h = 1.8, len = 1.7, v = -0.15, sink = 0.2 } },
	tail = { len = 0.7, thick = 0.3, angle = 25, at = 0.3 },
	add = {
		Body = {
			{ "box", { 2.2, 3.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "belly" },
			-- rounded top: a slightly narrower block on the back
			{ "box", { 2.6, 3.8, 0.4 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.1, color = "base" },
		},
		Head = head,
		LegF = toes,
		LegB = toes,
	},
}
