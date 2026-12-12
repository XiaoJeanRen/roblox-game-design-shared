-- Hoopoe (v1, 2026-11-27): Flyer template. Cinnamon body and head, tall fan crest of cinnamon feathers with black
-- tips (a row of plates leaning back more and more), long thin down-curved black bill (beak + a bent tip box),
-- bold black wings and wing tips with white cross bars, black tail with a white band, grey feet.
local head = {
	{ "box", { 0.2, 0.22, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
	-- bill tip bending down
	{ "box", { 0.14, 0.14, 0.55 }, on = "beak", face = "front", uv = { 0, -0.2 }, sink = 0.12, rot = { -32, 0, 0 }, color = "black", mat = "smooth" },
}
-- fan crest: feathers from the forehead to the nape, tallest in the middle, leaning back
for i, f in { { v = 0.75, h = 0.9, r = -18 }, { v = 0.4, h = 1.3, r = 0 }, { v = 0.05, h = 1.5, r = 16 }, { v = -0.3, h = 1.35, r = 32 }, { v = -0.65, h = 1.05, r = 48 } } do
	local n = "crest" .. i
	table.insert(head, { "box", { 0.3, 0.22, f.h }, on = "skull", face = "top", uv = { 0, f.v }, sink = 0.2, rot = { f.r, 0, 0 }, color = "base", name = n })
	table.insert(head, { "box", { 0.36, 0.22, 0.28 }, { 0, f.h / 2 - 0.08, 0 }, "black", rel = n })
end

local wing, tip = {}, {}
for _, u in { -0.55, 0.0, 0.55 } do
	table.insert(wing, { "box", { 0.26, 1.24, 0.1 }, on = "wing", face = "top", uv = { u, 0 }, sink = 0.05, color = "white" })
	table.insert(wing, { "box", { 0.26, 1.24, 0.1 }, on = "wing", face = "bottom", uv = { u, 0 }, sink = 0.05, color = "white" })
end
for _, u in { -0.45, 0.25 } do
	table.insert(tip, { "box", { 0.24, 0.94, 0.1 }, on = "wingtip", face = "top", uv = { u, 0 }, sink = 0.05, color = "white" })
	table.insert(tip, { "box", { 0.24, 0.94, 0.1 }, on = "wingtip", face = "bottom", uv = { u, 0 }, sink = 0.05, color = "white" })
end

return {
	archetype = "Flyer",
	name = "Hoopoe",
	scale = 0.85,
	palette = { base = "C47A42", black = "16120F", white = "F6F2EA", grey = "5A524C" },
	body = { len = 2.2, w = 1.3, h = 1.3, float = 3.0 },
	head = { len = 1.0, w = 1.1, h = 1.0, up = 0.35, beak = { len = 1.2, w = 0.2, h = 0.2, v = -0.2, color = "black" } },
	wing = { span = 2.0, chord = 1.4, t = 0.16, at = 0.4, v = 0.3, color = "black", tip = { span = 1.6, chord = 1.1, back = 0.25, color = "black" } },
	tail = { len = 1.3, w = 0.9, t = 0.2, up = 0.1, color = "black" },
	feet = { len = 0.45, t = 0.16, color = "grey", at = 0.7 },
	add = {
		Head = head,
		Wing = wing,
		WingTip = tip,
		Tail = {
			-- white band across the tail
			{ "box", { 0.98, 0.28, 0.3 }, { 0, 0, 0.05 }, "white", rel = "tail" },
		},
	},
}
