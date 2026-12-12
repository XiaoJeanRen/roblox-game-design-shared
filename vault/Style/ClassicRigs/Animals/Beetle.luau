-- Beetle (v1, 2026-11-27): Insect template. Rhinoceros beetle: glossy dark brown wing case split down the middle,
-- black thorax and small head, a big smooth horn curving up from the head plus a short thorax horn, short legs.
return {
	archetype = "Insect",
	name = "Beetle",
	scale = 0.95,
	palette = { base = "1C1614", shell = "2C140B", shine = "5C2E17", horn = "2E1C12", line = "0E0B0A", white = "F6F3EA" },
	body = { len = 1.6, w = 2.0, h = 1.0, float = 0.4 },
	head = { len = 1.0, w = 1.4, h = 0.8, up = -0.05, feelers = { len = 0.6, t = 0.12, lean = 60, splay = 35 } },
	abdomen = { len = 2.6, w = 2.2, h = 1.15, up = 0.12, color = "shell" },
	leg = { pairs = 3, up = 0.5, rise = 15, splay = 40, thick = 0.3, fan = 38, hip = 0.3 },
	add = {
		Head = {
			-- head horn: rises forward from the skull, tip bends back
			{ "box", { 0.42, 0.42, 1.25 }, { 0, 1.62, -1.75 }, "horn", rot = { 50, 0, 0 }, mat = "smooth", name = "horn" },
			{ "box", { 0.32, 0.75, 0.32 }, { 0, 2.46, -2.09 }, "horn", rot = { 12, 0, 0 }, mat = "smooth" },
			{ "box", { 0.22, 0.22, 0.12 }, on = "skull", face = "right", uv = { 0.45, 0.25 }, color = "line", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "right", uv = { -0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		},
		Body = {
			{ "box", { 0.32, 0.32, 0.85 }, { 0, 1.49, -0.75 }, "horn", rot = { 20, 0, 0 }, mat = "smooth" },
		},
		Abdomen = {
			{ "box", { 0.1, 2.3, 0.14 }, on = "abdomen", face = "top", uv = { 0, 0 }, sink = 0.07, color = "line" },
			{ "box", { 0.3, 1.5, 0.12 }, on = "abdomen", face = "top", uv = { 0.45, 0.15 }, sink = 0.05, color = "shine", mirror = true },
		},
	},
}
