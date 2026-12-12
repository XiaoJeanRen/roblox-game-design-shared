-- Sturgeon (v1, 2026-11-27): Swimmer template, side-to-side swim. Long low grey-olive fish with a pale belly, a long
-- pointed snout with an upturned tip and four barbels hanging under it, rows of pale bony plates (scutes) along the
-- back and both sides, a small dorsal far back and a shark-like uneven tail (long upper lobe, short lower one).
local body = {}
-- back row of scutes (diamonds from the side), stopping before the dorsal fin
for i = 0, 6 do
	table.insert(body, { "box", { 0.3, 0.3, 0.3 }, on = "body", face = "top", uv = { 0, 0.85 - i * 0.22 }, sink = 0.15, rot = { 45, 0, 0 }, color = "plate", mat = "smooth" })
end
-- one row on each side, staggered against the back row
for i = 0, 7 do
	table.insert(body, { "box", { 0.26, 0.26, 0.26 }, on = "body", face = "right", uv = { 0.8 - i * 0.22, 0.3 }, sink = 0.13, rot = { 45, 0, 0 }, color = "plate", mat = "smooth", mirror = true })
end
local head = {
	-- upturned tip of the snout
	{ "box", { 0.34, 0.3, 0.55 }, on = "snout", face = "front", uv = { 0, 0.3 }, sink = 0.15, rot = { -25, 0, 0 }, color = "base", name = "tip" },
	{ "box", { 0.24, 0.24, 0.09 }, on = "skull", face = "right", uv = { 0.35, 0.35 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true },
	-- small mouth under the head, behind the barbels
	{ "box", { 0.45, 0.3, 0.09 }, on = "skull", face = "bottom", uv = { 0, 0.55 }, color = "mouth", mat = "smooth" },
}
-- four barbels in a row under the snout
for _, u in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(head, { "box", { 0.08, 0.08, 0.6 }, on = "snout", face = "bottom", uv = { u, 0.1 }, sink = 0.05, color = "barbel", mat = "smooth" })
end
-- uneven tail fin: long upper lobe swept back, short lower lobe
local tail2 = {
	{ "box", { 0.18, 2.0, 0.5 }, { 0, 0.6, 1.0 }, "base", rel = "tail2", rot = { 58, 0, 0 }, name = "fluke" },
	{ "box", { 0.18, 0.9, 0.45 }, { 0, -0.3, 0.6 }, "base", rel = "tail2", rot = { -40, 0, 0 } },
}
return {
	archetype = "Swimmer",
	name = "Sturgeon",
	scale = 0.9,
	palette = { base = "4A4735", belly = "CFC8AA", plate = "DCD5B8", barbel = "E6D9B4", black = "0F0E0A", shine = "FFFFFF", mouth = "2B2418" },
	body = { len = 5.0, w = 1.3, h = 1.2, float = 1.3, belly = { color = "belly", h = 0.35 } },
	head = { len = 1.1, w = 1.1, h = 1.0, up = 0.0,
		snout = { len = 1.3, w = 0.6, h = 0.45, v = -0.2, sink = 0.25 } },
	tail = { len = 1.5, w = 0.9, h = 0.8, seg2 = { len = 1.0, w = 0.5, h = 0.5, up = 0.05 } },
	fin = { len = 1.1, w = 0.7, t = 0.16, at = 0.2, v = -0.7, droop = 15, sweep = 35 },
	dorsal = { h = 0.6, len = 0.8, t = 0.18, at = 0.88 },
	add = { Body = body, Head = head, Tail2 = tail2 },
}
