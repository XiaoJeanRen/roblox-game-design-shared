-- Boar (v1, 2026-11-27, Opus batch): Quadruped template. Wild boar: dark bristly wedge-shaped body, high at the
-- shoulders (chest box + stepped hump boxes) and low at the rump, a row of dark bristle spikes along the back, big
-- nose-down head with a long snout ending in a smooth pink-brown disc, white tusks curving up out of the snout
-- sides, small pointed ears, thin short legs, thin tail with a tuft.
local body = {
	-- stepped hump: tall over the shoulders, lower mid-back
	{ "box", { 1.6, 1.3, 1.0 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.1, color = "base", name = "hump" },
	{ "box", { 1.5, 1.1, 0.5 }, on = "body", face = "top", uv = { 0, -0.15 }, sink = 0.1, color = "base", name = "mid" },
}
local function spike(host, v, sink)
	table.insert(body, { "box", { 0.16, 0.55, 0.55 }, on = host, face = "top", uv = { 0, v }, sink = sink, rot = { 45, 0, 0 }, color = "dark" })
end
spike("hump", 0.45, 0.27)
spike("hump", -0.45, 0.29)
spike("mid", 0.3, 0.27)
spike("body", -0.75, 0.29)

return {
	archetype = "Quadruped",
	name = "Boar",
	scale = 0.9,
	palette = { base = "35281F", dark = "120D0A", snout = "8A6458", tusk = "F2EDE0", black = "100C0A", white = "FFFFFF", hoof = "1A1411" },
	body = { len = 3.4, w = 1.8, h = 1.45, chest = true },
	leg = { len = 1.0, thick = 0.45, depth = 0.5, hoofH = 0.3 },
	neck = { len = 1.0, w = 1.5, d = 1.5, angle = 75, at = 0.15 },
	head = { w = 1.6, h = 1.4, len = 1.5, pitch = 25, up = 0.1, fwd = 0.35, muzzle = { w = 0.9, h = 0.8, len = 1.3, v = -0.3, sink = 0.3 } },
	tail = { len = 0.8, thick = 0.18, angle = 20, at = 0.3, tuft = { thick = 0.34, len = 0.35, color = "dark" } },
	add = {
		Body = body,
		Neck = {
			{ "box", { 0.22, 0.55, 0.55 }, on = "neck", face = "back", uv = { 0, 0.2 }, sink = 0.27, rot = { 45, 0, 0 }, color = "dark" },
		},
		Head = {
			-- snout disc and nostrils
			{ "box", { 0.76, 0.66, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0 }, sink = 0.06, color = "snout", mat = "smooth", name = "disc" },
			{ "box", { 0.14, 0.2, 0.1 }, on = "disc", face = "front", uv = { 0.45, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			-- tusks: out of the snout sides, then up
			{ "box", { 0.18, 0.18, 0.32 }, on = "muzzle", face = "right", uv = { 0.45, -0.3 }, sink = 0.05, color = "tusk", mat = "smooth", name = "tusk", mirror = true },
			{ "box", { 0.16, 0.16, 0.6 }, on = "tusk", face = "top", uv = { 0.5, 0 }, sink = 0.05, color = "tusk", mat = "smooth", mirror = true },
			-- small eyes high on the face
			{ "box", { 0.26, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.45 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
			-- small pointed ears
			{ "box", { 0.5, 0.18, 0.5 }, on = "skull", face = "top", uv = { 0.6, -0.4 }, sink = 0.25, rot = { 0, 0, 45 }, color = "dark", mirror = true },
			-- bristly crest on the head top
			{ "box", { 0.16, 0.45, 0.45 }, on = "skull", face = "top", uv = { 0, -0.3 }, sink = 0.22, rot = { 45, 0, 0 }, color = "dark" },
		},
	},
}
