-- FlyingSquirrel (v1, 2026-11-27): Flyer template, gliding pose. Grey-brown flat body with a cream belly, the
-- "wings" are a square skin flap stretched from the body side (cream underside, darker edge band) with a paw at its
-- front and back outer corners, big dark eyes on pale rings, small round ears, pink nose, flat wide fluffy tail.
local wing = {
	-- cream underside of the flap
	{ "box", { 1.4, 2.0, 0.1 }, on = "wing", face = "bottom", uv = { 0.05, 0 }, sink = 0.05, color = "cream" },
	-- darker furred edge along the outer side
	{ "box", { 0.3, 0.22, 2.68 }, { 0.82, 0, 0 }, "dark", rel = "wing" },
}
-- paws at the flap corners (front and back of the outer edge)
for _, u in { 0.8, -0.8 } do
	table.insert(wing, { "box", { 0.4, 0.3, 0.3 }, on = "wing", face = "right", uv = { u, 0 }, sink = 0.1, color = "pink", mat = "smooth" })
end

return {
	archetype = "Flyer",
	name = "FlyingSquirrel",
	scale = 0.9,
	palette = { base = "6E5A4A", cream = "EEDFC2", dark = "3E3028", black = "141010", white = "FAF6EE", pink = "D9928A" },
	body = { len = 2.4, w = 1.4, h = 1.0, float = 3.0, belly = { color = "cream", h = 0.35 } },
	head = { len = 1.1, w = 1.3, h = 1.1, up = 0.25 },
	wing = { span = 1.8, chord = 2.6, t = 0.14, at = 0.5, v = 0.0, color = "base" },
	tail = { len = 2.0, w = 1.1, t = 0.3, up = 0.0 },
	add = {
		Head = {
			-- big dark eyes on pale rings, with a glint
			{ "box", { 0.5, 0.52, 0.1 }, on = "skull", face = "front", uv = { 0.52, 0.2 }, sink = 0.05, color = "cream", mat = "smooth", name = "ring", mirror = true },
			{ "box", { 0.38, 0.4, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { 0.35, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- pink nose and cream muzzle
			{ "box", { 0.6, 0.4, 0.2 }, on = "skull", face = "front", uv = { 0, -0.6 }, sink = 0.06, color = "cream", name = "muzzle" },
			{ "box", { 0.24, 0.16, 0.1 }, on = "muzzle", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "pink", mat = "smooth" },
			-- small round ears
			{ "box", { 0.34, 0.32, 0.3 }, on = "skull", face = "top", uv = { 0.62, -0.4 }, sink = 0.05, color = "base", name = "ear", mirror = true },
			{ "box", { 0.2, 0.18, 0.1 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "pink", mirror = true },
		},
		Wing = wing,
		Tail = {
			-- darker tail tip band
			{ "box", { 1.18, 0.38, 0.5 }, { 0, 0, 0.85 }, "dark", rel = "tail" },
		},
	},
}
