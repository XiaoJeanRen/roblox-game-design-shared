-- Barracuda (v1, 2026-11-27): Swimmer template, side-to-side swim. Very long thin silver pike body with dark
-- vertical bars along the upper sides, a pale belly, a long pointed head whose jaw bone juts past the snout with a
-- row of smooth white fangs, big dark eye, and small fins set far back (two small dorsals, an anal fin, forked tail).
local body = {}
for i = -2, 2 do -- dark bars on the upper flanks, clear of the belly panel
	table.insert(body, { "box", { 0.3, 0.65, 0.14 }, on = "body", face = "right", uv = { i * 0.3, 0.4 }, sink = 0.07, color = "bar", mirror = true })
end
-- anal fin under the rear, matching the rear dorsal
table.insert(body, { "box", { 0.12, 0.6, 0.45 }, on = "body", face = "bottom", uv = { 0, -0.7 }, sink = 0.05, color = "fin" })
-- small spiny first dorsal near the middle
table.insert(body, { "wedge", { 0.12, 0.6, 0.45 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.06, color = "fin" })
local jaw = {}
for _, v in { 0.62, 0.88 } do -- fangs on the jutting lower jaw, read from the side
	table.insert(jaw, { "box", { 0.07, 0.2, 0.2 }, on = "jaw", face = "top", uv = { 0.65, v }, sink = 0.1, rot = { 45, 0, 0 }, color = "tooth", mat = "smooth", mirror = true })
end
table.insert(jaw, { "box", { 0.2, 0.07, 0.2 }, on = "jaw", face = "top", uv = { 0, 0.92 }, sink = 0.1, rot = { 0, 0, 45 }, color = "tooth", mat = "smooth" })
return {
	archetype = "Swimmer",
	name = "Barracuda",
	scale = 0.85,
	palette = { base = "77797C", bar = "2A3036", belly = "D6D4CC", fin = "4A535B", tooth = "F6F3EA", black = "0C0D0E", shine = "FFFFFF", eye = "C9B860" },
	body = { len = 5.0, w = 1.0, h = 1.2, float = 1.6, belly = { color = "belly", h = 0.35 } },
	head = { len = 1.8, w = 0.9, h = 1.0, up = 0.05,
		snout = { len = 0.8, w = 0.6, h = 0.45, v = 0.1, sink = 0.4 },
		jaw = { len = 2.2, w = 0.74, h = 0.36, fwd = 0.4, color = "belly" } },
	tail = { len = 1.2, w = 0.7, h = 0.8, seg2 = { len = 0.7, w = 0.45, h = 0.55 } },
	fluke = { span = 2.6, len = 1.0, t = 0.14, fork = 32, color = "fin" },
	fin = { len = 0.6, w = 0.4, t = 0.1, at = 0.3, v = -0.5, droop = 30, sweep = 35, color = "fin" },
	dorsal = { h = 0.55, len = 0.6, t = 0.12, at = 0.8, shape = "box", color = "fin" },
	add = {
		Body = body,
		Jaw = jaw,
		Head = {
			-- big pale-gold eye with a black pupil
			{ "box", { 0.42, 0.42, 0.12 }, on = "skull", face = "right", uv = { 0.1, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.24, 0.24, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.4 }, sink = 0.03, color = "shine", mat = "smooth", mirror = true },
		},
	},
}
