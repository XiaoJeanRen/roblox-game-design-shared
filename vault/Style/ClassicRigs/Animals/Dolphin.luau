-- Dolphin (v1, 2026-11-27): Swimmer template, up-down swim. Sleek grey-blue body with a pale belly, rounded melon
-- head with a long thin beak, curved dorsal wedge, swept flippers, slim two-segment tail with a level fluke.
return {
	archetype = "Swimmer",
	name = "Dolphin",
	scale = 0.9,
	swim = "updown",
	palette = { base = "425263", belly = "D8DCDF", black = "111418", white = "F4F6F8", dark = "34414F" },
	body = { len = 3.6, w = 1.6, h = 1.7, float = 1.6, belly = { color = "belly", h = 0.4 } },
	head = { len = 1.5, w = 1.5, h = 1.5, up = 0.03,
		snout = { len = 1.35, w = 0.6, h = 0.45, v = -0.55, sink = 0.25 } },
	tail = { len = 1.8, w = 1.1, h = 1.1, seg2 = { len = 1.2, w = 0.6, h = 0.6 } },
	fluke = { span = 2.6, len = 0.8, t = 0.2, level = true, fork = 25 },
	fin = { len = 1.1, w = 0.6, t = 0.2, at = 0.22, v = -0.6, droop = 35, sweep = 35 },
	dorsal = { h = 1.1, len = 1.2, t = 0.25, at = 0.5 },
	add = {
		Head = {
			{ "box", { 0.34, 0.34, 0.09 }, on = "skull", face = "right", uv = { 0.3, -0.15 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "white", mat = "smooth", mirror = true },
			-- pale throat under the head, continuing the belly
			{ "box", { 1.3, 1.2, 0.12 }, on = "skull", face = "bottom", uv = { 0, 0.05 }, sink = 0.06, color = "belly" },
			-- smile line along the side of the beak
			{ "box", { 1.0, 0.1, 0.09 }, on = "snout", face = "right", uv = { 0.1, -0.2 }, color = "dark", mat = "smooth", mirror = true },
			-- pale underside of the beak
			{ "box", { 0.5, 1.0, 0.09 }, on = "snout", face = "bottom", uv = { 0, 0.15 }, color = "belly" },
			{ "box", { 0.24, 0.24, 0.09 }, on = "skull", face = "top", uv = { 0, -0.1 }, color = "dark", mat = "smooth" },
		},
	},
}
