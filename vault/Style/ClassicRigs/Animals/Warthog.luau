-- Warthog (v1, 2026-11-27, Opus batch): Quadruped template. Grey-brown, carried low: wide long flat face with a
-- dark snout disc, wart lumps on the cheeks and snout, four tusks curving up (a big outer pair and a small lower
-- pair), small pointed ears, a long pale mane of slabs down the neck and back, thin legs, and a thin tail held
-- straight up with a dark tuft.
local body = {}
for i, v in { -0.8, -0.45, -0.1, 0.25, 0.6 } do
	local h = (i <= 2) and 0.7 or 0.55
	table.insert(body, { "box", { 0.3, 0.28, h }, on = "body", face = "top", uv = { 0, v }, sink = 0.05, color = "mane" })
end

local head = {
	-- snout disc and nostrils
	{ "box", { 1.1, 0.5, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0 }, sink = 0.06, color = "snout", mat = "smooth", name = "disc" },
	{ "box", { 0.16, 0.16, 0.1 }, on = "disc", face = "front", uv = { 0.4, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
	-- big tusks: out of the muzzle sides, then up, tip bending back
	{ "box", { 0.24, 0.22, 0.3 }, on = "muzzle", face = "right", uv = { 0.45, -0.3 }, sink = 0.05, color = "tusk", mat = "smooth", name = "tusk", mirror = true },
	{ "box", { 0.2, 0.2, 0.6 }, on = "tusk", face = "top", uv = { 0.3, 0 }, sink = 0.05, color = "tusk", mat = "smooth", name = "tusk2", mirror = true },
	{ "box", { 0.16, 0.2, 0.22 }, on = "tusk2", face = "top", uv = { -0.3, 0 }, sink = 0.08, color = "tusk", mat = "smooth", mirror = true },
	-- small lower tusks further back
	{ "box", { 0.16, 0.16, 0.22 }, on = "muzzle", face = "right", uv = { -0.15, -0.45 }, sink = 0.04, color = "tusk", mat = "smooth", name = "lowtusk", mirror = true },
	{ "box", { 0.14, 0.14, 0.32 }, on = "lowtusk", face = "top", uv = { 0, 0 }, sink = 0.05, color = "tusk", mat = "smooth", mirror = true },
	-- warts: on the cheeks below the eyes and on the snout top
	{ "box", { 0.26, 0.26, 0.22 }, on = "skull", face = "right", uv = { 0.55, -0.35 }, sink = 0.06, color = "wart", mirror = true },
	{ "box", { 0.22, 0.22, 0.2 }, on = "muzzle", face = "top", uv = { 0.6, -0.4 }, sink = 0.05, color = "wart", mirror = true },
	-- small eyes high on the face
	{ "box", { 0.26, 0.24, 0.1 }, on = "skull", face = "front", uv = { 0.78, 0.6 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
	-- small pointed ears
	{ "box", { 0.5, 0.18, 0.5 }, on = "skull", face = "top", uv = { 0.7, -0.5 }, sink = 0.25, rot = { 0, 0, 45 }, color = "dark", mirror = true },
	-- mane starts on the head top
	{ "box", { 0.34, 0.4, 0.5 }, on = "skull", face = "top", uv = { 0, -0.6 }, sink = 0.05, color = "mane" },
}

return {
	archetype = "Quadruped",
	name = "Warthog",
	scale = 0.9,
	palette = { base = "5A4C40", dark = "2E241E", mane = "C9A870", snout = "3E302A", tusk = "F2EAD8", black = "120E0C", white = "FFFFFF",
		hoof = "1E1814", tuft = "241C16", wart = "8A7462" },
	body = { len = 3.3, w = 1.7, h = 1.5 },
	leg = { len = 1.15, thick = 0.45, depth = 0.52, hoofH = 0.3 },
	neck = { len = 1.1, w = 1.35, d = 1.3, angle = 65, at = 0.15 },
	head = { w = 1.9, h = 1.0, len = 1.6, pitch = 18, up = 0.15, fwd = 0.35, muzzle = { w = 1.3, h = 0.62, len = 1.0, v = -0.25, sink = 0.3 } },
	tail = { len = 1.2, thick = 0.16, angle = 172, at = 0.3, tuft = { thick = 0.34, len = 0.4, color = "tuft" } },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.34, 0.6, 0.65 }, on = "neck", face = "back", uv = { 0, 0 }, sink = 0.05, color = "mane" },
		},
		Head = head,
	},
}
