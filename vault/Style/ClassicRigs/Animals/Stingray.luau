-- Stingray (v1, 2026-11-27): Swimmer template, up-down swim. Small flat round-diamond body in sand colour: the side
-- fins made flat and wide with a rounded outer box, pale spots on top, white underside, eyes standing on top of the
-- head (no head lobes, unlike the MantaRay), long thin dark-tipped tail with a smooth barb.
local body = {}
-- pale spots on the back, staggered
local spots = { { 0.45, 0.5 }, { -0.45, 0.5 }, { 0, 0.05 }, { 0.5, -0.4 }, { -0.5, -0.4 }, { 0, -0.75 } }
for _, uv in spots do
	table.insert(body, { "box", { 0.28, 0.28, 0.12 }, on = "body", face = "top", uv = uv, sink = 0.06, color = "spot" })
end
table.insert(body, { "box", { 1.4, 2.1, 0.1 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "white" })
return {
	archetype = "Swimmer",
	name = "Stingray",
	scale = 0.8,
	swim = "updown",
	palette = { base = "B48A52", spot = "EAD7A8", white = "F2EEE4", dark = "5A4128", black = "0C0A08", shine = "FFFFFF", barb = "E8DCC0" },
	body = { len = 2.4, w = 2.4, h = 0.6, float = 1.8 },
	head = { len = 0.75, w = 1.9, h = 0.44, up = -0.04 },
	tail = { len = 0.9, w = 0.45, h = 0.32, seg2 = { len = 3.2, w = 0.16, h = 0.16, color = "dark" } },
	fin = { len = 1.3, w = 2.0, t = 0.3, at = 0.5, v = 0, droop = 0, sweep = 0 },
	add = {
		Body = body,
		Fin = {
			-- rounded outer edge: a shorter, thinner box past the fin end
			{ "box", { 0.6, 0.24, 1.1 }, { 0.8, 0, 0.05 }, "base", rel = "fin", name = "tip" },
			{ "box", { 0.26, 0.26, 0.12 }, on = "fin", face = "top", uv = { 0.1, 0.45 }, sink = 0.06, color = "spot" },
			{ "box", { 0.26, 0.26, 0.12 }, on = "fin", face = "top", uv = { 0.45, -0.3 }, sink = 0.06, color = "spot" },
			{ "box", { 0.22, 0.22, 0.12 }, on = "fin", face = "top", uv = { -0.35, -0.55 }, sink = 0.06, color = "spot" },
			{ "box", { 1.0, 1.6, 0.1 }, on = "fin", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "white" },
		},
		Head = {
			-- eyes standing on top of the head, looking up
			{ "box", { 0.3, 0.3, 0.22 }, on = "skull", face = "top", uv = { 0.55, 0.05 }, sink = 0.06, color = "spot", name = "eyelid", mirror = true },
			{ "box", { 0.22, 0.22, 0.1 }, on = "eyelid", face = "top", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.06 }, on = "eye", face = "top", uv = { 0.3, 0.3 }, color = "shine", mat = "smooth", mirror = true },
			-- spiracles behind the eyes
			{ "box", { 0.16, 0.12, 0.09 }, on = "skull", face = "top", uv = { 0.5, -0.6 }, color = "dark", mat = "smooth", mirror = true },
			-- mouth underneath and white chin
			{ "box", { 1.2, 0.6, 0.1 }, on = "skull", face = "bottom", uv = { 0, -0.05 }, sink = 0.05, color = "white" },
			{ "box", { 0.5, 0.1, 0.09 }, on = "skull", face = "bottom", uv = { 0, 0.3 }, sink = 0.0, color = "black", mat = "smooth" },
		},
		Tail2 = {
			-- barb: a pale smooth spike on top, a third of the way along
			{ "wedge", { 0.1, 0.5, 0.22 }, on = "tail2", face = "top", uv = { 0, 0.15 }, sink = 0.04, color = "barb", mat = "smooth" },
		},
	},
}
