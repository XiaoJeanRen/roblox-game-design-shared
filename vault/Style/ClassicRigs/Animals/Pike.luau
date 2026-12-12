-- Pike (v1, 2026-11-27): Swimmer template, side-to-side swim. Long olive-green torpedo with rows of pale yellow
-- oval spots, a cream belly, a wide flat duck-bill snout with small white teeth along its underside, a single dorsal
-- set far back over the anal fin (both near the tail), and reddish fins and tail.
local body = {}
for i, u in { -0.6, -0.3, 0, 0.3, 0.6 } do -- two staggered rows of pale ovals on the flanks, clear of the belly
	table.insert(body, { "box", { 0.34, 0.2, 0.14 }, on = "body", face = "right", uv = { u, 0.55 }, sink = 0.07, color = "spot", mirror = true })
	if i < 5 then
		table.insert(body, { "box", { 0.3, 0.18, 0.14 }, on = "body", face = "right", uv = { u + 0.15, 0.05 }, sink = 0.07, color = "spot", mirror = true })
	end
end
-- anal fin under the rear, right below the dorsal
table.insert(body, { "box", { 0.12, 0.5, 0.55 }, on = "body", face = "bottom", uv = { 0, -0.75 }, sink = 0.05, color = "fin" })
local head = {
	-- pale eye with black pupil, high on the head
	{ "box", { 0.36, 0.34, 0.12 }, on = "skull", face = "right", uv = { 0.15, 0.4 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.2, 0.2, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
	{ "box", { 0.07, 0.07, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.4 }, sink = 0.03, color = "shine", mat = "smooth", mirror = true },
	-- pale underside of the bill
	{ "box", { 0.8, 0.9, 0.12 }, on = "snout", face = "bottom", uv = { 0, 0 }, sink = 0.06, color = "belly", name = "billunder" },
}
for _, v in { -0.5, 0, 0.5 } do -- small teeth along both edges of the bill, hanging down
	table.insert(head, { "box", { 0.07, 0.14, 0.14 }, on = "billunder", face = "bottom", uv = { 0.8, v }, sink = 0.07, rot = { 45, 0, 0 }, color = "tooth", mat = "smooth", mirror = true })
end
return {
	archetype = "Swimmer",
	name = "Pike",
	scale = 0.9,
	palette = { base = "4E5A26", spot = "E6D77A", belly = "D9D3A6", fin = "A8452E", tooth = "F6F3EA", black = "0C0D0E", shine = "FFFFFF", eye = "D8C060" },
	body = { len = 4.8, w = 1.1, h = 1.2, float = 1.6, belly = { color = "belly", h = 0.3 } },
	head = { len = 1.5, w = 1.0, h = 0.95, up = 0.02,
		snout = { len = 1.2, w = 0.9, h = 0.34, v = -0.35, sink = 0.3 } },
	tail = { len = 1.0, w = 0.8, h = 0.85, seg2 = { len = 0.6, w = 0.55, h = 0.6 } },
	fluke = { span = 2.2, len = 0.9, t = 0.14, fork = 24, color = "fin" },
	fin = { len = 0.6, w = 0.45, t = 0.1, at = 0.25, v = -0.6, droop = 30, sweep = 35, color = "fin" },
	dorsal = { h = 0.7, len = 0.8, t = 0.12, at = 0.88, shape = "wedge", color = "fin" },
	add = { Body = body, Head = head },
}
