-- Weasel (v1, 2026-11-27, Opus batch): Quadruped template. Tiny, very slim long chestnut body with a white
-- underside whose edge runs in a straight line along each flank, white throat and chin, short legs, small head
-- with small round ears, and a thin chestnut tail ending in a black tip.
return {
	archetype = "Quadruped",
	name = "Weasel",
	scale = 0.6,
	palette = { base = "763A18", under = "F4EFE4", black = "0F0B09", white = "FFFFFF", hoof = "4A2612", pink = "D9898C" },
	body = { len = 4.4, w = 1.0, h = 0.95 },
	leg = { len = 0.45, thick = 0.4, depth = 0.42, hoofH = 0.18, out = 0.1, inset = 0.3 },
	neck = { len = 1.0, w = 0.8, d = 0.75, angle = 58, at = 0.1 },
	head = { w = 0.95, h = 0.75, len = 0.85, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.55, h = 0.36, len = 0.4, v = -0.45, sink = 0.2, color = "under" } },
	tail = { len = 1.9, thick = 0.32, angle = 105, at = 0.28, tuft = { thick = 0.4, len = 0.6, color = "black" } },
	add = {
		Body = {
			-- white underside: a belly panel plus a strip along the lower flank, its top edge a straight line
			{ "box", { 0.7, 4.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "under" },
			{ "box", { 4.0, 0.55, 0.14 }, on = "body", face = "right", uv = { 0, -0.684 }, sink = 0.07, color = "under", mirror = true },
		},
		Neck = {
			{ "box", { 0.6, 0.85, 0.14 }, on = "neck", face = "front", uv = { 0, 0 }, sink = 0.07, color = "under" },
		},
		Head = {
			{ "box", { 0.2, 0.14, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.2, 0.22, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- small round ears
			{ "box", { 0.3, 0.2, 0.28 }, on = "skull", face = "top", uv = { 0.5, -0.5 }, sink = 0.06, color = "base", name = "ear", mirror = true },
			{ "box", { 0.18, 0.14, 0.1 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.04, color = "pink", mirror = true },
		},
	},
}
