-- Bison (v1, 2026-11-27, Opus batch): Quadruped template. American bison: massive shaggy front (a wide, tall
-- lighter-brown wool cape over the front half of the body, big woolly hump on the shoulders, wool on the upper
-- front legs), small dark short-haired hindquarters, big low nose-down head with a woolly forelock, a long dark
-- beard, short black horns curving out and up, thin tail with a tuft.
local woolLeg = { { "box", { 1.2, 1.24, 1.25 }, on = "leg", face = "top", uv = { 0, 0 }, sink = 1.15, color = "wool" } }

return {
	archetype = "Quadruped",
	name = "Bison",
	scale = 1.0,
	palette = { base = "2E1C10", wool = "5C3A20", dark = "24160D", horn = "1A1512", black = "110C09", white = "FFFFFF", hoof = "1E1611" },
	body = { len = 5.0, w = 2.5, h = 2.3 },
	leg = { len = 1.6, thick = 0.95, depth = 1.0, hoofH = 0.4, hind = { thick = 0.85, depth = 0.9, lean = 0 } },
	neck = { len = 1.2, w = 2.0, d = 2.0, angle = 80, at = 0.0, color = "wool" },
	head = { w = 2.1, h = 2.0, len = 1.6, pitch = 22, up = 0.1, fwd = 0.35, color = "wool", muzzle = { w = 1.6, h = 1.0, len = 0.6, v = -0.35, sink = 0.3, color = "base" } },
	tail = { len = 1.3, thick = 0.25, angle = 18, at = 0.3, tuft = { thick = 0.42, len = 0.5, color = "dark" } },
	add = {
		Body = {
			-- shaggy cape over the front half, wider and taller than the hindquarters
			{ "box", { 3.1, 2.8, 2.6 }, { 0, -0.05, -1.25 }, "wool", rel = "body", name = "cape" },
			-- woolly shoulder hump
			{ "box", { 2.7, 2.2, 0.9 }, on = "cape", face = "top", uv = { 0, 0.05 }, sink = 0.1, color = "wool", name = "hump" },
			{ "box", { 2.0, 1.3, 0.35 }, on = "hump", face = "top", uv = { 0, 0.1 }, sink = 0.1, color = "wool" },
			-- darker fringe hanging under the chest
			{ "box", { 2.2, 1.6, 0.4 }, on = "cape", face = "bottom", uv = { 0, 0.2 }, sink = 0.1, color = "dark" },
		},
		Head = {
			-- woolly forelock on top of the head
			{ "box", { 1.7, 1.3, 0.5 }, on = "skull", face = "top", uv = { 0, 0.2 }, sink = 0.1, color = "wool" },
			-- long dark beard
			{ "box", { 1.1, 1.0, 1.1 }, on = "skull", face = "bottom", uv = { 0, 0.3 }, sink = 0.1, color = "dark" },
			{ "box", { 0.2, 0.2, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.2 }, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.36, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.15 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- short horns: out from the skull sides, then up
			{ "box", { 0.34, 0.34, 0.45 }, on = "skull", face = "right", uv = { -0.1, 0.6 }, sink = 0.05, color = "horn", mat = "smooth", name = "horn", mirror = true },
			{ "box", { 0.24, 0.24, 0.45 }, on = "horn", face = "top", uv = { 0.5, 0 }, sink = 0.05, color = "horn", mat = "smooth", mirror = true },
		},
		LegF = woolLeg,
	},
}
