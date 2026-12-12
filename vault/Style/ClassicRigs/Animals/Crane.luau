-- Crane (v1, 2026-11-27): Flyer template, in flight. Tall white bird: the template "skull" is the long neck stretched
-- straight forward (grey-black band on its front half), with the real head as a box on its front: dark grey head,
-- red crown patch, white cheek, gold eye, long pointed bill. Broad white wings with black tips (tip bone), short
-- white tail, and long dark legs trailing straight back past the tail (raw boxes in add.Body).
local body = {}
for _, sx in { 1, -1 } do
	table.insert(body, { "box", { 0.14, 0.14, 3.0 }, { sx * 0.3, -0.38, 2.15 }, "leg", rel = "body", mat = "smooth", name = sx > 0 and "legR" or "legL" })
	table.insert(body, { "box", { 0.3, 0.12, 0.36 }, { sx * 0.3, -0.38, 3.75 }, "leg", rel = "body", mat = "smooth" })
end

return {
	archetype = "Flyer",
	name = "Crane",
	scale = 0.85,
	palette = { base = "F2F0EA", dark = "34302E", leg = "3E3A36", black = "141212", red = "D8202A", gold = "E8B428", bill = "8A8470", white = "FAFAF6" },
	body = { len = 2.4, w = 1.4, h = 1.1, float = 3.4 },
	head = { len = 2.2, w = 0.45, h = 0.5, up = 0.2 },
	wing = { span = 3.0, chord = 1.5, t = 0.14, at = 0.45, v = 0.7, color = "base", tip = { span = 2.0, chord = 1.2, back = 0.3, color = "black" } },
	tail = { len = 0.7, w = 1.0, t = 0.18, up = 0.2 },
	add = {
		Body = body,
		Head = {
			-- grey-black band on the front half of the neck
			{ "box", { 0.53, 0.58, 1.3 }, { 0, 0, -0.3 }, "dark", rel = "skull" },
			-- the head on the neck's front
			{ "box", { 0.7, 0.62, 0.8 }, on = "skull", face = "front", uv = { 0, 0.1 }, sink = 0.1, color = "dark", name = "head" },
			-- red crown patch
			{ "box", { 0.5, 0.42, 0.12 }, on = "head", face = "top", uv = { 0, 0.1 }, sink = 0.06, color = "red", mat = "smooth" },
			-- white cheek behind the eye, gold eye with a black pupil
			{ "box", { 0.34, 0.3, 0.1 }, on = "head", face = "right", uv = { -0.35, -0.3 }, sink = 0.05, color = "white", mirror = true },
			{ "box", { 0.2, 0.2, 0.1 }, on = "head", face = "right", uv = { 0.35, 0.25 }, sink = 0.05, color = "gold", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.1 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.05, color = "black", mat = "smooth", mirror = true },
			-- long pointed bill
			{ "box", { 0.2, 0.2, 1.0 }, on = "head", face = "front", uv = { 0, -0.2 }, sink = 0.1, color = "bill", mat = "smooth", name = "billbase" },
			{ "box", { 0.12, 0.12, 0.3 }, on = "billbase", face = "front", uv = { 0, 0 }, sink = 0.05, color = "bill", mat = "smooth" },
		},
	},
}
