-- CraneFly (v1, 2026-11-27): Flyer template. Very thin grey-brown body and abdomen (tail plate), small head with
-- dark eyes and no mouth needle, two long narrow pale wings with a dark front vein, six extremely long thin legs
-- (raw boxes in add.Body) dangling down and out.
local body = {}
local L = 3.4
for _, s in { 1, -1 } do
	for i, z in { -0.5, 0, 0.5 } do
		local tilt = ({ 14, 0, -14 })[i]
		local a = 32
		local x = s * (0.15 + L / 2 * math.sin(math.rad(a)))
		local y = -L / 2 * math.cos(math.rad(a))
		local zz = z - L / 2 * math.sin(math.rad(tilt))
		table.insert(body, { "box", { 0.07, L, 0.07 }, { x, y, zz }, "leg", rel = "body", rot = { tilt, 0, s * a }, mat = "smooth" })
	end
end

return {
	archetype = "Flyer",
	name = "CraneFly",
	scale = 1.0,
	palette = { base = "5E5040", dark = "3A3026", leg = "4A3E30", wing = "D8D4C6", vein = "6A5C48", black = "100E0C", white = "F4F2EA" },
	body = { len = 1.6, w = 0.34, h = 0.36, float = 3.4 },
	head = { len = 0.36, w = 0.3, h = 0.3, up = 0.1 },
	wing = { span = 3.4, chord = 0.42, t = 0.08, at = 0.35, v = 0.7, back = 0.2, color = "wing" },
	tail = { len = 2.6, w = 0.24, t = 0.24, up = 0.0, color = "base" },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.2, 0.22, 0.12 }, on = "skull", face = "right", uv = { 0.2, 0.1 }, sink = 0.05, color = "black", mat = "smooth", mirror = true },
			-- short palps
			{ "box", { 0.05, 0.05, 0.3 }, { 0.08, 0.05, -0.3 }, "dark", rel = "skull", rot = { 20, -10, 0 }, mat = "smooth" },
			{ "box", { 0.05, 0.05, 0.3 }, { -0.08, 0.05, -0.3 }, "dark", rel = "skull", rot = { 20, 10, 0 }, mat = "smooth" },
		},
		Wing = {
			-- dark front vein and a small dark spot near the wing end
			{ "box", { 3.0, 0.08, 0.1 }, on = "wing", face = "top", uv = { 0.05, 0.75 }, sink = 0.05, color = "vein" },
			{ "box", { 0.24, 0.14, 0.1 }, on = "wing", face = "top", uv = { 0.6, 0.2 }, sink = 0.06, color = "vein" },
		},
		Tail = {
			-- darker bands on the abdomen
			{ "box", { 0.32, 0.32, 0.25 }, { 0, 0, -0.4 }, "dark", rel = "tail" },
			{ "box", { 0.32, 0.32, 0.25 }, { 0, 0, 0.4 }, "dark", rel = "tail" },
		},
	},
}
