-- Oarfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Very long thin silver ribbon with a few dark
-- streaks, a low bright red fin running the whole back (body dorsal plus fins on both tail bones), a tall red crest of
-- rays on top of the small head, and two long red thread fins hanging below the head (the moving Fin pair).
local body = {}
for i, u in { -0.7, -0.35, 0, 0.35, 0.7 } do -- dark streaks along the flanks
	table.insert(body, { "box", { 0.5, 0.1, 0.12 }, on = "body", face = "right", uv = { u, (i % 2 == 0) and 0.2 or -0.15 }, sink = 0.06, color = "streak", mirror = true })
end
local head = {
	{ "box", { 0.3, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.2 }, color = "white", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.18, 0.18, 0.06 }, on = "eye", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
	{ "box", { 0.06, 0.06, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- mouth line
	{ "box", { 0.4, 0.06, 0.1 }, on = "skull", face = "right", uv = { 0.75, -0.45 }, color = "streak", mat = "smooth", mirror = true },
}
-- crest: tall red rays on the head top, tallest at the front
for i, r in { { 0.7, 2.0 }, { 0.35, 1.7 }, { 0.0, 1.35 }, { -0.35, 1.0 }, { -0.7, 0.7 } } do
	table.insert(head, { "box", { 0.1, 0.12, r[2] }, on = "skull", face = "top", uv = { 0, r[1] }, sink = 0.05 + i * 0.01, color = "fin" })
end
return {
	archetype = "Swimmer",
	name = "Oarfish",
	scale = 1,
	palette = { base = "AEB4BA", streak = "3E4650", fin = "D8282A", white = "F4F4F0", black = "0C0D0E" },
	body = { len = 7.6, w = 0.5, h = 1.1, float = 2.2 },
	head = { len = 1.0, w = 0.6, h = 0.95, up = 0 },
	tail = { len = 1.6, w = 0.42, h = 0.85, seg2 = { len = 1.2, w = 0.32, h = 0.55 } },
	fluke = { span = 0.7, len = 0.5, t = 0.1, fork = 0, color = "fin" },
	fin = { len = 2.0, w = 0.14, t = 0.1, at = 0.03, v = -0.8, droop = 75, sweep = 25, color = "fin" },
	dorsal = { h = 0.4, len = 7.2, t = 0.14, at = 0.5, shape = "box", color = "fin" },
	add = {
		Body = body,
		Head = head,
		Tail = { { "box", { 0.1, 1.3, 0.35 }, on = "tail", face = "top", uv = { 0, 0 }, sink = 0.05, color = "fin" } },
		Tail2 = { { "box", { 0.18, 1.0, 0.3 }, on = "tail2", face = "top", uv = { 0, 0 }, sink = 0.05, color = "fin" } },
	},
}
