-- FlyingFish (v1, 2026-11-27): Flyer template, no legs. Slim blue-backed fish with a silver belly, big side eyes,
-- very long stiff pectoral fins as wings (root plate + tip bone) with dark fin rays, a small dorsal fin, and a
-- forked tail (two angled lobes on a narrow tail stalk, the lower lobe longer).
local wing, tip = {}, {}
for _, v in { -0.4, 0.1, 0.55 } do
	table.insert(wing, { "box", { 2.0, 0.1, 0.08 }, on = "wing", face = "top", uv = { 0.0, v }, sink = 0.04, color = "ray" })
end
for _, v in { -0.35, 0.3 } do
	table.insert(tip, { "box", { 1.7, 0.1, 0.08 }, on = "wingtip", face = "top", uv = { -0.05, v }, sink = 0.04, color = "ray" })
end

return {
	archetype = "Flyer",
	name = "FlyingFish",
	scale = 0.8,
	palette = { base = "3E5C78", silver = "D4DCE4", fin = "8CB8DC", ray = "3E6E9A", black = "121418", white = "FAFAFA", dark = "1E3A58" },
	body = { len = 3.0, w = 1.0, h = 1.1, float = 2.5, belly = { color = "silver", h = 0.5 } },
	head = { len = 1.0, w = 0.9, h = 0.95, up = 0.0 },
	wing = { span = 2.2, chord = 1.1, t = 0.1, at = 0.25, v = 0.3, color = "fin", tip = { span = 2.0, chord = 0.9, back = 0.2, color = "fin" } },
	tail = { len = 0.8, w = 0.4, t = 0.6, up = 0.0 },
	add = {
		Body = {
			-- small dorsal fin
			{ "box", { 0.12, 0.9, 0.45 }, on = "body", face = "top", uv = { 0, -0.3 }, sink = 0.05, color = "fin" },
		},
		Head = {
			-- silver cheeks, big round eyes on the sides, dark mouth
			{ "box", { 0.7, 0.4, 0.14 }, on = "skull", face = "right", uv = { 0.1, -0.55 }, sink = 0.05, color = "silver", mirror = true },
			{ "box", { 0.44, 0.44, 0.2 }, on = "skull", face = "right", uv = { 0.35, 0.35 }, sink = 0.06, color = "white", mat = "smooth", name = "eyering", mirror = true },
			{ "box", { 0.3, 0.3, 0.1 }, on = "eyering", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.4, 0.08, 0.1 }, on = "skull", face = "front", uv = { 0, -0.4 }, sink = 0.04, color = "dark", mat = "smooth" },
		},
		Wing = wing,
		WingTip = tip,
		Tail = {
			-- forked tail: upper lobe up-back, longer lower lobe down-back
			{ "box", { 0.2, 0.32, 1.1 }, { 0, 0.42, 0.65 }, "fin", rel = "tail", rot = { -35, 0, 0 } },
			{ "box", { 0.22, 0.34, 1.5 }, { 0, -0.55, 0.8 }, "fin", rel = "tail", rot = { 35, 0, 0 } },
		},
	},
}
