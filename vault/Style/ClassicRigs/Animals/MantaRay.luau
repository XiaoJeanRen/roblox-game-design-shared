-- MantaRay (v1, 2026-11-27): Swimmer template, up-down swim. Very wide flat body: the template side fins made huge,
-- flat and swept as wings (droop 0, a swept-back tip box), two forward head lobes beside a wide dark mouth, white
-- underside, long thin whip tail, tiny dorsal at the tail base.
return {
	archetype = "Swimmer",
	name = "MantaRay",
	scale = 0.9,
	swim = "updown",
	palette = { base = "1C1E24", pale = "B9BDC2", white = "F0F2F4", mouth = "0E1014", black = "08090B", shine = "FFFFFF" },
	body = { len = 3.2, w = 2.0, h = 0.9, float = 2.2, belly = { color = "white", h = 0.3 } },
	head = { len = 1.0, w = 1.8, h = 0.7, up = -0.03 },
	tail = { len = 1.2, w = 0.6, h = 0.45, seg2 = { len = 3.6, w = 0.18, h = 0.18 } },
	fin = { len = 3.0, w = 3.0, t = 0.3, at = 0.5, v = 0, droop = 0, sweep = 12 },
	dorsal = { h = 0.4, len = 0.6, t = 0.2, at = 0.95 },
	add = {
		Fin = {
			-- swept-back wing tip, a little thinner so it shares no plane with the wing
			{ "box", { 1.8, 0.24, 1.1 }, { 2.1, 0, 1.0 }, "base", rel = "fin", name = "tip" },
			-- pale shoulder patch on top of the wing root (the manta's white chevron)
			{ "box", { 1.0, 0.8, 0.1 }, on = "fin", face = "top", uv = { -0.5, 0.35 }, sink = 0.05, color = "pale" },
			-- white underside of the wing
			{ "box", { 2.6, 2.2, 0.1 }, on = "fin", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "white" },
		},
		Head = {
			-- two cephalic lobes sticking forward on each side of the mouth
			{ "box", { 0.4, 0.55, 1.0 }, on = "skull", face = "front", uv = { 0.75, 0 }, sink = 0.1, color = "base", name = "lobe", mirror = true },
			{ "box", { 0.32, 0.3, 0.1 }, on = "lobe", face = "bottom", uv = { 0, 0.2 }, sink = 0.05, color = "white", mirror = true },
			-- wide dark mouth between the lobes
			{ "box", { 1.0, 0.22, 0.09 }, on = "skull", face = "front", uv = { 0, -0.35 }, color = "mouth", mat = "smooth" },
			{ "box", { 0.3, 0.3, 0.09 }, on = "skull", face = "right", uv = { 0.2, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true },
			{ "box", { 1.6, 0.8, 0.1 }, on = "skull", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "white" },
		},
	},
}
