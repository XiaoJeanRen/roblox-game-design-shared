-- Whale (v1, 2026-11-27): Swimmer template, up-down swim. Big blue whale / humpback: huge flat head with a pale
-- grooved lower jaw, long dark blue body with a pale belly, tiny dorsal far back, long flippers, level fluke.
local jaw = {}
for i = -3, 3 do -- throat grooves along the underside of the jaw
	table.insert(jaw, { "box", { 0.14, 2.4, 0.09 }, on = "jaw", face = "bottom", uv = { i * 0.26, 0.05 }, color = "groove" })
end
-- dark mouth line along the top edge of the jaw
table.insert(jaw, { "box", { 3.5, 0.16, 0.09 }, on = "jaw", face = "right", uv = { 0.05, 0.8 }, color = "dark", mat = "smooth", mirror = true })
local body = {}
for i = -3, 3 do -- grooves continue under the front of the belly
	table.insert(body, { "box", { 0.14, 2.0, 0.09 }, on = "belly", face = "bottom", uv = { i * 0.26, 0.55 }, color = "groove" })
end
return {
	archetype = "Swimmer",
	name = "Whale",
	scale = 0.9,
	swim = "updown",
	palette = { base = "2E4766", belly = "CFD8DE", groove = "8796A3", black = "111418", white = "F4F6F8", dark = "1F3149" },
	body = { len = 4.6, w = 3.4, h = 3.0, float = 1.4, belly = { color = "belly", h = 0.33 } },
	head = { len = 4.2, w = 3.2, h = 2.3, up = 0.1,
		jaw = { len = 3.9, w = 3.0, h = 1.0, fwd = 0.04, color = "belly" } },
	tail = { len = 2.4, w = 2.6, h = 2.4, seg2 = { len = 1.6, w = 1.7, h = 1.5 } },
	fluke = { span = 4.6, len = 1.4, t = 0.3, level = true, fork = 20 },
	fin = { len = 2.4, w = 0.9, t = 0.25, at = 0.15, v = -0.6, droop = 30, sweep = 30 },
	dorsal = { h = 0.6, len = 0.9, t = 0.3, at = 0.85 },
	add = {
		Body = body,
		Jaw = jaw,
		Head = {
			{ "box", { 0.42, 0.42, 0.09 }, on = "skull", face = "right", uv = { -0.45, -0.5 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.6, 0.5, 0.09 }, on = "skull", face = "top", uv = { 0, -0.55 }, color = "dark", mat = "smooth", name = "blowhole" },
		},
	},
}
