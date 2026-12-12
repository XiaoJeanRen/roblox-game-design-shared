-- Remora (v1, 2026-11-27): Swimmer template, side-to-side swim. Slim dark fish with a flat, low head carrying a
-- pale oval sucker plate on top (ridged with cross bars), a pale stripe along each side, a jutting lower jaw, and
-- long matching dorsal and anal fins set back towards the tail.
local head = {
	-- pale eye patch, black pupil (dark face)
	{ "box", { 0.32, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.1 }, color = "pale", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.18, 0.18, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
	{ "box", { 0.07, 0.07, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.4 }, sink = 0.03, color = "shine", mat = "smooth", mirror = true },
	-- sucker plate: a flat oval of pale grey on the head top (centre slab plus narrower ends)
	{ "box", { 0.7, 1.0, 0.14 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.04, color = "plate", name = "sucker" },
	{ "box", { 0.46, 1.3, 0.1 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.02, color = "plate" },
	-- jutting lower jaw
	{ "box", { 0.5, 0.3, 0.2 }, on = "snout", face = "bottom", uv = { 0, 0.5 }, sink = 0.08, color = "base" },
}
for i, v in { -0.6, -0.2, 0.2, 0.6 } do -- dark cross ridges on the sucker plate, alternating thickness
	table.insert(head, { "box", { 0.5, 0.08, i % 2 == 0 and 0.1 or 0.14 }, on = "sucker", face = "top", uv = { 0, v }, sink = 0.04, color = "ridge" })
end
return {
	archetype = "Swimmer",
	name = "Remora",
	scale = 0.8,
	palette = { base = "34302C", pale = "D8D2C2", plate = "8E8A82", ridge = "1A1816", fin = "24211E", belly = "5A544C", black = "0C0D0E", shine = "FFFFFF" },
	body = { len = 4.2, w = 0.9, h = 0.85, float = 1.4, belly = { color = "belly", h = 0.2 } },
	head = { len = 1.4, w = 0.8, h = 0.7, up = 0.02,
		snout = { len = 0.5, w = 0.6, h = 0.35, v = -0.1, sink = 0.3 } },
	tail = { len = 0.9, w = 0.6, h = 0.6, seg2 = { len = 0.4, w = 0.4, h = 0.45 } },
	fluke = { span = 1.3, len = 0.7, t = 0.12, fork = 10, color = "fin" },
	fin = { len = 0.55, w = 0.35, t = 0.1, at = 0.2, v = -0.4, droop = 30, sweep = 40, color = "fin" },
	dorsal = { h = 0.45, len = 1.2, t = 0.12, at = 0.7, color = "fin" },
	add = {
		Head = head,
		Body = {
			-- pale stripe along each side
			{ "box", { 3.9, 0.18, 0.1 }, on = "body", face = "right", uv = { 0, 0.1 }, sink = 0.05, color = "pale", mirror = true },
			-- long anal fin under the rear, matching the dorsal
			{ "box", { 0.12, 1.2, 0.4 }, on = "body", face = "bottom", uv = { 0, -0.45 }, sink = 0.05, color = "fin" },
		},
		Tail = {
			{ "box", { 0.8, 0.14, 0.1 }, on = "tail", face = "right", uv = { 0, 0.1 }, sink = 0.05, color = "pale", mirror = true },
		},
	},
}
