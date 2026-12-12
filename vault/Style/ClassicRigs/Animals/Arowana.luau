-- Arowana (v1, 2026-11-27): Swimmer template, side-to-side swim. Long, narrow, flat-backed gold fish with big
-- scale plates in staggered rows, a large upturned mouth high on the head, two chin barbels pointing forward,
-- and the dorsal and anal fins set far back near the tail.
local body = {}
for i, u in { -0.6, -0.2, 0.2, 0.6 } do -- staggered rows of big scale plates on the flanks
	table.insert(body, { "box", { 0.55, 0.36, 0.12 }, on = "body", face = "right", uv = { u, 0.45 }, sink = 0.06, color = "plate", mirror = true })
	table.insert(body, { "box", { 0.55, 0.36, 0.14 }, on = "body", face = "right", uv = { u + 0.2, -0.15 }, sink = 0.08, color = "plate", mirror = true })
end
-- long anal fin under the rear, matching the far-back dorsal
table.insert(body, { "box", { 0.12, 1.1, 0.5 }, on = "body", face = "bottom", uv = { 0, -0.7 }, sink = 0.05, color = "fin" })
return {
	archetype = "Swimmer",
	name = "Arowana",
	scale = 0.9,
	palette = { base = "8A6420", plate = "D2A548", fin = "5A3A14", belly = "E2D2A0", black = "0C0D0E", shine = "FFFFFF", eye = "E8D27A", barbel = "3A2A12" },
	body = { len = 5.6, w = 0.9, h = 1.3, float = 1.6, belly = { color = "belly", h = 0.25 } },
	head = { len = 1.3, w = 0.8, h = 1.2, up = 0.02,
		snout = { len = 0.6, w = 0.7, h = 0.55, v = 0.3, sink = 0.3 } },
	tail = { len = 0.9, w = 0.6, h = 0.9, seg2 = { len = 0.4, w = 0.4, h = 0.6 } },
	fluke = { span = 1.6, len = 0.9, t = 0.12, fork = 0, color = "fin" },
	fin = { len = 0.7, w = 0.35, t = 0.1, at = 0.2, v = -0.6, droop = 35, sweep = 40, color = "fin" },
	dorsal = { h = 0.6, len = 1.1, t = 0.12, at = 0.85, color = "fin" },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.36, 0.34, 0.12 }, on = "skull", face = "right", uv = { 0.2, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.2, 0.2, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.4 }, sink = 0.03, color = "shine", mat = "smooth", mirror = true },
			-- dark mouth line slanting up along the snout side
			{ "box", { 0.45, 0.12, 0.12 }, on = "snout", face = "right", uv = { 0.3, 0.2 }, sink = 0.06, color = "barbel", mirror = true },
			-- two chin barbels at the lower jaw tip, pointing forward and down
			{ "box", { 0.1, 0.1, 0.6 }, on = "snout", face = "bottom", uv = { 0.3, -0.6 }, sink = 0.05, color = "barbel", mat = "smooth", mirror = true },
		},
	},
}
