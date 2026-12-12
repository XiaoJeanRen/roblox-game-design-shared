-- Piranha (v1, 2026-11-27): Swimmer template, side-to-side swim. Short deep silver-grey body with a dark back and a
-- bright red belly and chin, blunt head, big underbite jaw bone that juts past the snout with a row of smooth white
-- triangle teeth (and a few upper ones hanging over it), red eye with a black pupil, small dark fins.
local teeth = {}
-- lower teeth: front row reads from the front, side rows read from the side
for _, u in { -0.6, 0, 0.6 } do
	table.insert(teeth, { "box", { 0.26, 0.08, 0.26 }, on = "jaw", face = "top", uv = { u, 0.8 }, sink = 0.13, rot = { 0, 0, 45 }, color = "tooth", mat = "smooth" })
end
for _, v in { 0.3, -0.25 } do
	table.insert(teeth, { "box", { 0.08, 0.26, 0.26 }, on = "jaw", face = "top", uv = { 0.84, v }, sink = 0.13, rot = { 45, 0, 0 }, color = "tooth", mat = "smooth", mirror = true })
end
return {
	archetype = "Swimmer",
	name = "Piranha",
	scale = 0.75,
	palette = { base = "8A8680", back = "4A4743", red = "D3301C", tooth = "F6F3EA", eye = "E2261A", black = "0C0B0A", shine = "FFFFFF" },
	body = { len = 2.2, w = 1.3, h = 2.2, float = 1.6, belly = { color = "red", h = 0.45 } },
	head = { len = 1.0, w = 1.2, h = 1.6, up = 0.06,
		jaw = { len = 1.3, w = 1.1, h = 0.8, fwd = 0.45, color = "red" } },
	tail = { len = 0.8, w = 0.8, h = 1.2 },
	fluke = { span = 2.1, len = 0.9, t = 0.16, fork = 22, color = "back" },
	fin = { len = 0.7, w = 0.5, t = 0.12, at = 0.15, v = -0.4, droop = 35, sweep = 30, color = "back" },
	dorsal = { h = 0.55, len = 0.8, t = 0.16, at = 0.55, shape = "box", color = "back" },
	add = {
		Body = {
			-- dark back wrapped over the top of the body
			{ "box", { 1.38, 0.66, 1.9 }, { 0, 0.82, 0 }, "back", rel = "body" },
			-- small anal fin under the rear
			{ "box", { 0.14, 0.4, 0.6 }, on = "body", face = "bottom", uv = { 0, -0.6 }, sink = 0.05, color = "back" },
		},
		Head = {
			{ "box", { 1.28, 0.5, 0.88 }, { 0, 0.66, 0.02 }, "back", rel = "skull" },
			-- red chin / throat under the skull
			{ "box", { 0.7, 0.6, 0.1 }, on = "skull", face = "bottom", uv = { 0, -0.3 }, sink = 0.05, color = "red" },
			-- red eye with black pupil
			{ "box", { 0.46, 0.46, 0.14 }, on = "skull", face = "right", uv = { 0.3, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.22, 0.22, 0.06 }, on = "eye", face = "right", uv = { 0.2, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.4 }, sink = 0.03, color = "shine", mat = "smooth", mirror = true },
			-- upper teeth hanging over the jaw at the front of the skull
			{ "box", { 0.16, 0.08, 0.16 }, on = "skull", face = "bottom", uv = { -0.3, 0.85 }, sink = 0.08, rot = { 0, 0, 45 }, color = "tooth", mat = "smooth" },
			{ "box", { 0.16, 0.08, 0.16 }, on = "skull", face = "bottom", uv = { 0.3, 0.85 }, sink = 0.08, rot = { 0, 0, 45 }, color = "tooth", mat = "smooth" },
		},
		Jaw = teeth,
	},
}
