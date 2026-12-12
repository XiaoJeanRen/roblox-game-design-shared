-- Bat (v1, 2026-11-27): Flyer template. Small furry dark-purple body, big pointed ears, two-piece wings with a
-- lighter membrane and scalloped trailing edge, fangs, tiny hanging feet. First Flyer example.
local wing, tip = {}, {}
for i = 0, 2 do -- scallops: square notches of body colour would not read, so darker finger bones on top instead
	table.insert(wing, { "box", { 0.14, 1.5, 0.12 }, on = "wing", face = "top", uv = { -0.5 + i * 0.6, 0 }, sink = 0.06, color = "dark" })
end
table.insert(tip, { "box", { 0.14, 1.2, 0.12 }, on = "wingtip", face = "top", uv = { 0, 0 }, sink = 0.06, color = "dark" })
table.insert(tip, { "box", { 0.3, 0.3, 0.4 }, on = "wingtip", face = "front", uv = { 0.6, 0 }, sink = 0.1, color = "dark", mat = "smooth" })
return {
	archetype = "Flyer",
	name = "Bat",
	scale = 0.8,
	palette = { base = "3A2E4D", dark = "1E1729", wing = "6B4E8C", pink = "E79AC0", white = "F7F4EE", yellow = "F6D53B", black = "0E0B12" },
	body = { len = 1.8, w = 1.5, h = 1.5, float = 3.2, belly = { color = "wing", h = 0.4 } },
	head = { len = 1.4, w = 1.7, h = 1.5, up = 0.2 },
	wing = { span = 2.2, chord = 1.9, t = 0.22, at = 0.4, v = 0.4, color = "wing", tip = { span = 1.8, chord = 1.4, back = 0.25, color = "wing" } },
	feet = { len = 0.5, t = 0.2, color = "dark", at = 0.75 },
	add = {
		Head = {
			{ "box", { 0.42, 0.42, 0.1 }, on = "skull", face = "front", uv = { 0.45, 0.2 }, color = "yellow", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.18, 0.24, 0.09 }, on = "eye", face = "front", uv = { -0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.4, 0.3, 0.2 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.06, color = "pink", mat = "smooth" },
			{ "box", { 0.14, 0.26, 0.1 }, on = "skull", face = "front", uv = { 0.2, -0.75 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			{ "wedge", { 0.6, 0.3, 1.0 }, on = "skull", face = "top", uv = { 0.6, -0.2 }, sink = 0.05, spin = -90, color = "base", name = "ear", mirror = true },
			{ "box", { 0.3, 0.6, 0.1 }, on = "skull", face = "top", uv = { 0.6, 0.05 }, sink = -0.1, rot = { 90, 0, 0 }, color = "pink", mat = "smooth", mirror = true },
		},
		Wing = wing,
		WingTip = tip,
	},
}
