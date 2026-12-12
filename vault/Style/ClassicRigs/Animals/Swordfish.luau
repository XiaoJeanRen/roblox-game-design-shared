-- Swordfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Long torpedo body, deep-blue back and silver
-- belly, a long thin smooth sword bill, tall sail dorsal (high at the front, sloping back), narrow tail stalk with a
-- deeply forked upright tail fin.
return {
	archetype = "Swimmer",
	name = "Swordfish",
	scale = 0.85,
	palette = { base = "1C3769", belly = "B9C1CB", sword = "4F5866", fin = "142A52", black = "111418", white = "F4F6F8" },
	body = { len = 4.2, w = 1.3, h = 1.9, float = 1.8, belly = { color = "belly", h = 0.45 } },
	head = { len = 1.6, w = 1.2, h = 1.6, up = 0.03,
		snout = { len = 0.5, w = 0.5, h = 0.4, v = -0.5, sink = 0.3, color = "belly" } },
	tail = { len = 1.5, w = 0.8, h = 1.0, seg2 = { len = 0.9, w = 0.45, h = 0.5 } },
	-- no `fluke`: the template's upright forked lobes lean forward (rot sign), so the tail fin is built in add.Tail2
	fin = { len = 1.0, w = 0.5, t = 0.18, at = 0.15, v = -0.6, droop = 35, sweep = 40, color = "fin" },
	add = {
		Tail2 = {
			-- forked tail fin: two lobes leaning back from the end of the tail stalk (tail2 is 0.9 long)
			{ "box", { 0.2, 2.0, 0.9 }, { 0, 0.62, 0.96 }, "fin", rel = "tail2", rot = { 40, 0, 0 }, name = "fluke" },
			{ "box", { 0.2, 2.0, 0.9 }, { 0, -0.62, 0.96 }, "fin", rel = "tail2", rot = { -40, 0, 0 } },
		},
		Body = {
			-- sail: a tall wedge with its high edge at the front, plus a low ridge running back
			{ "wedge", { 0.25, 2.4, 2.3 }, on = "body", face = "top", uv = { 0, 0.4 }, sink = 0.06, spin = 180, color = "fin", name = "sail" },
			{ "box", { 0.25, 1.4, 0.3 }, on = "body", face = "top", uv = { 0, -0.55 }, sink = 0.06, color = "fin" },
		},
		Head = {
			{ "box", { 0.26, 0.24, 3.3 }, on = "skull", face = "front", uv = { 0, -0.05 }, sink = 0.3, color = "sword", mat = "smooth", name = "sword" },
			{ "box", { 0.5, 0.5, 0.09 }, on = "skull", face = "right", uv = { 0.35, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.14, 0.14, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 1.1, 1.2, 0.12 }, on = "skull", face = "bottom", uv = { 0, 0 }, sink = 0.06, color = "belly" },
		},
	},
}
