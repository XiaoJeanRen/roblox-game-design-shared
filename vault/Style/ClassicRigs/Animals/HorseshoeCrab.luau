-- HorseshoeCrab (v1, 2026-11-27): Insect template. A big smooth olive-brown horseshoe shield (flat plate with a
-- rounded front, a hanging rim and a stepped smooth dome) over a narrow dark core, so only the lower legs show
-- under the rim; a smaller rear plate with three side spines a side; a long straight spike tail.
local body = {
	-- shield: plate, rounded front steps, rim hanging over the legs
	{ "box", { 3.6, 0.34, 2.5 }, { 0, 0.42, 0.1 }, "shell", rel = "body", mat = "smooth", name = "shield" },
	{ "box", { 3.0, 0.34, 0.5 }, { 0, 0.42, -1.3 }, "shell", rel = "body", mat = "smooth" },
	{ "box", { 1.9, 0.34, 0.35 }, { 0, 0.42, -1.65 }, "shell", rel = "body", mat = "smooth" },
	{ "box", { 0.24, 0.42, 2.3 }, { 1.7, 0.12, 0.15 }, "shell", rel = "body", mat = "smooth", mirror = true },
	{ "box", { 2.9, 0.42, 0.24 }, { 0, 0.12, -1.45 }, "shell", rel = "body", mat = "smooth" },
	-- dome
	{ "box", { 2.7, 0.3, 2.3 }, { 0, 0.72, -0.1 }, "dome", rel = "body", mat = "smooth", name = "dome1" },
	{ "box", { 1.6, 0.26, 1.7 }, { 0, 0.98, -0.05 }, "dome", rel = "body", mat = "smooth" },
	{ "box", { 0.3, 0.12, 1.9 }, { 0, 1.15, 0.05 }, "ridge", rel = "body", mat = "smooth" },
	-- eyes on the dome sides
	{ "box", { 0.3, 0.16, 0.2 }, { 1.05, 0.88, -0.35 }, "black", rel = "body", mat = "smooth", mirror = true },
}
local abd = {
	{ "box", { 1.6, 1.3, 0.2 }, on = "abdomen", face = "top", uv = { 0, 0 }, sink = 0.08, color = "dome", mat = "smooth" },
}
for _, u in { -0.55, 0.05, 0.6 } do
	table.insert(abd, { "box", { 0.3, 0.14, 0.3 }, on = "abdomen", face = "right", uv = { u, 0 }, sink = 0.15, rot = { 0, 45, 0 }, color = "spine", mat = "smooth", mirror = true })
end

return {
	archetype = "Insect",
	name = "HorseshoeCrab",
	scale = 1.0,
	palette = { shell = "32281A", dome = "5E4E2E", ridge = "2A2214", base = "2A2216", spine = "2E2612", leg = "3A2E1C", tail = "3E3420", black = "0E0C0C" },
	body = { len = 2.6, w = 2.0, h = 0.6, float = 0.35 },
	abdomen = { len = 1.7, w = 2.3, h = 0.5, up = 0.45, color = "shell" },
	leg = { pairs = 4, up = 0.8, rise = 0, splay = 45, thick = 0.2, fan = 35, hip = 0.2, color = "leg" },
	tail = { segs = 2, len = 1.7, w = 0.32, h = 0.3, curl = -6, color = "tail", sting = { len = 0.8, t = 0.18, color = "tail" } },
	add = {
		Body = body,
		Abdomen = abd,
	},
}
