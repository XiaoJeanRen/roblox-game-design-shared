-- Silverfish (v1, 2026-11-27): Insect template. Flat carrot-shaped body: widest at the thorax, a long abdomen that
-- steps down to a narrow tip, wrapped in darker silver-grey bands; two long feelers forward and three long thin
-- tail bristles behind; short splayed legs.
local function feeler(a, b)
	local rx, ry, rz = CFrame.lookAt(a, b):ToOrientation()
	local c = (a + b) / 2
	return { "box", { 0.08, 0.08, (b - a).Magnitude }, { c.X, c.Y, c.Z }, "bristle", rot = { math.deg(rx), math.deg(ry), math.deg(rz) }, mat = "smooth", mirror = true }
end
local abd = {
	{ "box", { 0.8, 0.34, 0.6 }, { 0, -0.02, 1.2 }, "base", rel = "abdomen", name = "t1" },
	{ "box", { 0.46, 0.26, 0.5 }, { 0, -0.04, 1.7 }, "base", rel = "abdomen", name = "tip" },
	{ "box", { 0.88, 0.42, 0.16 }, { 0, 0, 0.1 }, "band", rel = "t1" },
	-- three tail bristles
	{ "box", { 0.07, 0.07, 1.8 }, { 0, 0.02, 1.1 }, "bristle", rel = "tip", mat = "smooth" },
	{ "box", { 0.07, 0.07, 1.6 }, { 0.32, 0.02, 0.95 }, "bristle", rel = "tip", rot = { 0, 22, 0 }, mat = "smooth", mirror = true },
}
for _, z in { -0.65, -0.2, 0.25, 0.7 } do
	table.insert(abd, { "box", { 1.23, 0.48, 0.18 }, { 0, 0, z }, "band", rel = "abdomen" })
end

return {
	archetype = "Insect",
	name = "Silverfish",
	scale = 0.85,
	palette = { base = "645C52", band = "38322C", head = "564E46", leg = "6E665A", bristle = "3E3832", black = "0E0C0C", white = "F6F3EA" },
	body = { len = 1.3, w = 1.4, h = 0.42, float = 0.25 },
	-- feelers are explicit boxes in add.Head: the template's feeler `splay` turns the feeler about its own long axis
	head = { len = 0.55, w = 1.0, h = 0.34, up = -0.05, color = "head" },
	abdomen = { len = 2.0, w = 1.15, h = 0.4, up = 0 },
	leg = { pairs = 3, up = 0.35, rise = 15, splay = 50, thick = 0.14, fan = 45, hip = 0.25, color = "leg" },
	add = {
		Body = {
			{ "box", { 1.48, 0.5, 0.18 }, { 0, 0, 0.3 }, "band", rel = "body" },
		},
		Head = {
			{ "box", { 0.16, 0.16, 0.12 }, on = "skull", face = "right", uv = { 0.4, 0.2 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.06, 0.06, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			feeler(Vector3.new(0.25, 0.58, -0.95), Vector3.new(1.1, 0.95, -3.0)),
		},
		Abdomen = abd,
	},
}
