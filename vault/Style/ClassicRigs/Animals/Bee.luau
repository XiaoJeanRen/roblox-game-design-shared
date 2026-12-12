-- Bee (v1, 2026-11-27): Flyer template. Fat yellow body with black bands wrapping round it, black head with big
-- cartoon eyes and club feelers, small pale blue-white wings (fore + hind plate), black sting.
local body = {}
for _, z in { -0.2, 0.55 } do -- bands: a slightly bigger box round the body, so they wrap top, sides and bottom
	table.insert(body, { "box", { 2.02, 1.92, 0.42 }, { 0, 0, z }, "black", rel = "body" })
end
return {
	archetype = "Flyer",
	name = "Bee",
	scale = 0.8,
	palette = { base = "F7C531", black = "1C1712", wing = "D6E8FA", vein = "8FB6DE", white = "FAF8F0" },
	body = { len = 2.4, w = 1.9, h = 1.8, float = 3.0 },
	head = { len = 1.1, w = 1.5, h = 1.4, up = 0.1, color = "black" },
	wing = { span = 1.8, chord = 0.95, t = 0.12, at = 0.4, v = 0.85, back = 0, color = "wing" },
	tail = { len = 0.7, w = 0.5, t = 0.5, up = 0, color = "black" },
	feet = { len = 0.45, t = 0.16, color = "black", at = 0.55 },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.5, 0.62, 0.1 }, on = "skull", face = "front", uv = { 0.5, 0.25 }, color = "white", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.26, 0.34, 0.09 }, on = "eye", face = "front", uv = { -0.15, -0.1 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.1, 0.1, 0.9 }, on = "skull", face = "top", uv = { 0.4, 0.6 }, sink = 0.15, rot = { -35, 0, -20 }, color = "black", name = "feeler", mirror = true },
			{ "box", { 0.2, 0.2, 0.2 }, on = "feeler", face = "top", uv = { 0, 0 }, sink = 0.06, color = "black", mat = "smooth", mirror = true },
		},
		Wing = {
			-- hind wing: shorter, set back and a little lower, so a step shows between the two
			{ "box", { 1.15, 0.1, 0.7 }, { -0.35, -0.05, 0.75 }, "wing", rel = "wing", name = "hind" },
			{ "box", { 1.4, 0.12, 0.12 }, on = "wing", face = "top", uv = { 0.1, 0.1 }, sink = 0.06, color = "vein" },
			{ "box", { 0.85, 0.1, 0.12 }, on = "hind", face = "top", uv = { 0.05, 0 }, sink = 0.07, color = "vein" },
		},
		Tail = {
			{ "box", { 0.2, 0.2, 0.5 }, on = "tail", face = "back", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "sting" },
		},
	},
}
