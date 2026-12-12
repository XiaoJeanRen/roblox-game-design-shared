-- Tuna (v1, 2026-11-27): Swimmer template, side-to-side swim. Fat torpedo body with a dark blue back and silver
-- sides, big eye with a gold ring, small fins, a row of yellow finlets above and below the tail (a loop), a narrow
-- tail stalk and a tall crescent tail fin.
local tail, tail2 = {}, {}
for i = -1, 1, 2 do -- finlets: yellow triangles along the top and bottom of the tail
	local v = i * 0.55 - 0.1
	table.insert(tail, { "box", { 0.14, 0.48, 0.48 }, on = "tail", face = "top", uv = { 0, v }, sink = 0.24, rot = { 45, 0, 0 }, color = "yellow", mat = "smooth" })
	table.insert(tail, { "box", { 0.14, 0.48, 0.48 }, on = "tail", face = "bottom", uv = { 0, v }, sink = 0.24, rot = { 45, 0, 0 }, color = "yellow", mat = "smooth" })
end
table.insert(tail2, { "box", { 0.14, 0.34, 0.34 }, on = "tail2", face = "top", uv = { 0, 0.3 }, sink = 0.17, rot = { 45, 0, 0 }, color = "yellow", mat = "smooth" })
table.insert(tail2, { "box", { 0.14, 0.34, 0.34 }, on = "tail2", face = "bottom", uv = { 0, 0.3 }, sink = 0.17, rot = { 45, 0, 0 }, color = "yellow", mat = "smooth" })
-- crescent tail fin: two long thin lobes swept back from the end of the stalk (built here, as in Swordfish)
table.insert(tail2, { "box", { 0.2, 2.2, 0.7 }, { 0, 0.78, 0.85 }, "fin", rel = "tail2", rot = { 45, 0, 0 }, name = "fluke" })
table.insert(tail2, { "box", { 0.2, 2.2, 0.7 }, { 0, -0.78, 0.85 }, "fin", rel = "tail2", rot = { -45, 0, 0 } })
-- silver side panel along the tail
table.insert(tail, { "box", { 1.0, 0.6, 0.1 }, on = "tail", face = "right", uv = { -0.1, -0.35 }, sink = 0.05, color = "silver", mirror = true })

return {
	archetype = "Swimmer",
	name = "Tuna",
	scale = 0.9,
	palette = { base = "101D3E", silver = "8B949E", fin = "0C1630", yellow = "F2C21B", black = "0B0D12", gold = "C9962A", shine = "FFFFFF" },
	body = { len = 3.6, w = 1.9, h = 2.2, float = 1.6, belly = { color = "silver", h = 0.55 } },
	head = { len = 1.3, w = 1.7, h = 1.9, up = 0.02,
		snout = { len = 0.5, w = 1.0, h = 0.9, v = -0.1, sink = 0.3 } },
	tail = { len = 1.6, w = 1.3, h = 1.5, seg2 = { len = 1.0, w = 0.6, h = 0.6 } },
	fin = { len = 0.9, w = 0.5, t = 0.15, at = 0.15, v = -0.1, droop = 20, sweep = 45, color = "fin" },
	dorsal = { h = 0.7, len = 0.9, t = 0.2, at = 0.3, color = "fin" },
	add = {
		Tail = tail,
		Tail2 = tail2,
		Body = {
			-- second dorsal and anal fin, yellow (yellowfin)
			{ "wedge", { 0.18, 0.7, 0.6 }, on = "body", face = "top", uv = { 0, -0.75 }, sink = 0.06, color = "yellow", mat = "smooth" },
			{ "box", { 0.16, 0.6, 0.5 }, on = "belly", face = "bottom", uv = { 0, -0.7 }, sink = 0.06, color = "yellow", mat = "smooth" },
		},
		Head = {
			-- silver cheek, gold eye ring, black eye
			{ "box", { 1.1, 0.85, 0.1 }, on = "skull", face = "right", uv = { -0.05, -0.5 }, sink = 0.05, color = "silver", mirror = true },
			{ "box", { 0.6, 0.6, 0.1 }, on = "skull", face = "right", uv = { 0.25, 0.3 }, sink = 0.05, color = "gold", mat = "smooth", name = "ring", mirror = true },
			{ "box", { 0.38, 0.38, 0.08 }, on = "ring", face = "right", uv = { 0, 0 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.06 }, on = "eye", face = "right", uv = { 0.35, 0.4 }, color = "shine", mat = "smooth", mirror = true },
			{ "box", { 1.4, 1.0, 0.12 }, on = "skull", face = "bottom", uv = { 0, 0 }, sink = 0.06, color = "silver" },
		},
	},
}
