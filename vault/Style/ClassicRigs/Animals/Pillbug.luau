-- Pillbug (v1, 2026-11-27): Insect template. Grey armoured oval like a tiny armadillo: a dark core covered by a
-- row of stepped (three-layer) domed plate bands with dark gaps between them, tapering at both ends, a small dark
-- head with two short bent feelers, four animated leg pairs plus two static pairs under the back plates.
local plateDepth = 0.38
local function plate(list, z, k, d)
	d = d or plateDepth
	table.insert(list, { "box", { 2.2 * k, 0.75, d }, { 0, 0.825, z }, "plate" })
	table.insert(list, { "box", { 1.55 * k, 0.32, d }, { 0, 1.34, z }, "plate" })
	table.insert(list, { "box", { 0.85 * k, 0.16, d }, { 0, 1.56, z }, "top" })
end
local bodyAdd, abdAdd = {}, {}
plate(bodyAdd, -0.64, 0.86)
plate(bodyAdd, -0.16, 0.95)
plate(bodyAdd, 0.26, 1.0)
plate(abdAdd, 0.72, 1.0)
plate(abdAdd, 1.14, 0.97)
plate(abdAdd, 1.56, 0.9)
plate(abdAdd, 2.0, 0.74, 0.34)
-- two static leg pairs under the back plates
for _, z in { 1.05, 1.5 } do
	table.insert(abdAdd, { "box", { 0.9, 0.18, 0.18 }, { 1.12, 0.33, z }, "leg", rot = { 0, -20, -35 }, mirror = true })
end

return {
	archetype = "Insect",
	name = "Pillbug",
	scale = 1.0,
	palette = { base = "2A2624", plate = "4E4842", top = "665E56", head = "2E2A28", leg = "5E564E", black = "0E0C0C", white = "F6F3EA" },
	body = { len = 1.6, w = 1.8, h = 0.8, float = 0.3 },
	head = { len = 0.5, w = 1.1, h = 0.5, up = -0.25, color = "head" },
	abdomen = { len = 1.6, w = 1.7, h = 0.75, up = 0 },
	leg = { pairs = 4, up = 0.32, rise = 0, splay = 38, thick = 0.18, fan = 30, at = { 0.1, 0.37, 0.63, 0.9 }, hip = 0.2, color = "leg" },
	add = {
		Body = bodyAdd,
		Abdomen = abdAdd,
		Head = {
			{ "box", { 0.16, 0.16, 0.12 }, on = "skull", face = "right", uv = { 0.4, 0.3 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.06, 0.06, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- short bent feelers
			{ "box", { 0.09, 0.09, 0.55 }, { 0.5, 0.7, -1.29 }, "leg", rot = { -11.5, 142.1, 0 }, mirror = true },
			{ "box", { 0.08, 0.08, 0.45 }, { 0.82, 0.69, -1.57 }, "leg", rot = { 17.5, 116.8, 0 }, mirror = true },
		},
	},
}
