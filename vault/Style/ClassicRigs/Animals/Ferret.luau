-- Ferret (v1, 2026-11-27, Opus batch): Quadruped template. Very long thin cream tube body on short dark legs,
-- arched back shown as a low raised step over the hindquarters, pale face with a dark bandit mask across the eyes,
-- small round ears, dark legs and a long dark tail.
local head = {}

-- dark bandit mask across the eyes, eyes on it with big glints, pink nose on the muzzle
table.insert(head, { "box", { 1.1, 0.34, 0.14 }, on = "skull", face = "front", uv = { 0, 0.2 }, sink = 0.07, color = "mask", name = "mask" })
table.insert(head, { "box", { 0.24, 0.24, 0.1 }, on = "mask", face = "front", uv = { 0.5, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.24, 0.16, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.45 }, sink = 0.05, color = "pink", mat = "smooth" })
-- mask wraps onto the cheek sides
table.insert(head, { "box", { 0.5, 0.3, 0.12 }, on = "skull", face = "right", uv = { -0.45, 0.2 }, sink = 0.06, color = "mask", mirror = true })
-- small round ears on the skull top, cream with a darker rim at the back
table.insert(head, { "box", { 0.34, 0.24, 0.3 }, on = "skull", face = "top", uv = { 0.62, -0.5 }, sink = 0.06, color = "cream", name = "ear", mirror = true })

return {
	archetype = "Quadruped",
	name = "Ferret",
	scale = 0.8,
	palette = { base = "CFAE72", cream = "9C7448", pale = "F6EEDC", mask = "3A2618", dark = "3E2A1C", black = "110D0B", white = "FFFFFF", pink = "E89AA0", hoof = "2C1E14" },
	body = { len = 5.0, w = 1.2, h = 1.0 },
	leg = { len = 0.55, thick = 0.48, depth = 0.5, hoofH = 0.2, out = 0.1, inset = 0.25, color = "dark" },
	neck = { len = 1.0, w = 0.95, d = 0.9, angle = 70, at = 0.15 },
	head = { w = 1.28, h = 0.95, len = 1.0, pitch = 0, up = 0.15, fwd = 0.3, color = "pale",
		muzzle = { w = 0.7, h = 0.42, len = 0.45, v = -0.45, sink = 0.2, color = "pale" } },
	tail = { len = 1.9, thick = 0.42, angle = 100, at = 0.3, color = "dark" },
	add = {
		Body = {
			-- arched back: a low raised step over the hind half of the back
			{ "box", { 1.0, 2.8, 0.4 }, on = "body", face = "top", uv = { 0, -0.12 }, sink = 0.05, color = "base", name = "arch" },
			{ "box", { 0.8, 1.4, 0.25 }, on = "arch", face = "top", uv = { 0, 0 }, sink = 0.05, color = "base" },
		},
		Neck = {
			{ "box", { 0.8, 0.7, 0.14 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "pale" },
		},
		Head = head,
	},
}
