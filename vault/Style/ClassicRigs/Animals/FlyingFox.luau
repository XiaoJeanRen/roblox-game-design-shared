-- FlyingFox (v1, 2026-11-27): Flyer template, fruit bat. Fox-like russet furry head with a long muzzle, black nose,
-- small dark pointed ears, a golden mantle (collar band round the body front), dark brown body with a brown belly,
-- big black leathery wings (root plate + tip bone) with lighter arm and finger bones on top (loop), bony points
-- along the tip end, a thumb claw on the leading edge, dark hanging feet. Bigger and rounder-faced than the Bat.
local wing = {
	-- forearm along the leading edge, two finger bones running back
	{ "box", { 2.1, 0.14, 0.12 }, on = "wing", face = "top", uv = { -0.05, 0.82 }, sink = 0.06, color = "bone" },
	{ "box", { 0.26, 0.3, 0.3 }, on = "wing", face = "front", uv = { 0.78, 0.1 }, sink = 0.08, color = "bone", mat = "smooth" },
}
for _, u in { -0.45, 0.35 } do
	table.insert(wing, { "box", { 0.14, 2.1, 0.12 }, on = "wing", face = "top", uv = { u, -0.05 }, sink = 0.06, color = "bone" })
end
local tip = {}
for i, f in { { u = -0.55, s = 10 }, { u = 0.05, s = -12 }, { u = 0.48, s = -28 } } do
	table.insert(tip, { "box", { 0.14, 1.8, 0.12 }, on = "wingtip", face = "top", uv = { f.u, 0 }, sink = 0.06, spin = f.s, color = "bone" })
end
-- bony points poking out of the outer end
for _, u in { 0.65, 0.0, -0.65 } do
	table.insert(tip, { "box", { 0.16, 0.16, 0.4 }, on = "wingtip", face = "right", uv = { u, 0 }, sink = 0.12, color = "bone", mat = "smooth" })
end

return {
	archetype = "Flyer",
	name = "FlyingFox",
	scale = 1.0,
	palette = { base = "2E2522", belly = "5E3C2A", russet = "B5562A", gold = "E2A63A", wing = "181415", bone = "5C4A40", dark = "1C1614", black = "0E0C0C", white = "FAF6EE" },
	body = { len = 2.2, w = 1.5, h = 1.6, float = 3.4, belly = { color = "belly", h = 0.35 } },
	head = { len = 1.2, w = 1.3, h = 1.2, up = 0.3, color = "russet" },
	wing = { span = 2.4, chord = 2.6, t = 0.2, at = 0.4, v = 0.4, color = "wing", tip = { span = 2.4, chord = 2.2, back = 0.35, color = "wing" } },
	feet = { len = 0.55, t = 0.2, color = "dark", at = 0.85 },
	add = {
		Body = {
			-- golden mantle wrapped round the body front
			{ "box", { 1.66, 1.76, 0.7 }, { 0, 0, -0.64 }, "gold", rel = "body" },
		},
		Head = {
			-- long fox muzzle with a black nose and a dark mouth line
			{ "box", { 0.72, 0.6, 0.85 }, on = "skull", face = "front", uv = { 0, -0.38 }, sink = 0.1, color = "russet", name = "muzzle" },
			{ "box", { 0.36, 0.26, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.5 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.5, 0.08, 0.1 }, on = "muzzle", face = "front", uv = { 0, -0.55 }, sink = 0.04, color = "dark", mat = "smooth" },
			-- big dark eyes with a glint
			{ "box", { 0.32, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.58, 0.38 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { 0.35, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
			-- small pointed ears: diamond plates on the crown
			{ "box", { 0.5, 0.16, 0.5 }, on = "skull", face = "top", uv = { 0.6, -0.25 }, sink = 0.25, rot = { 0, 0, 45 }, color = "dark", mirror = true },
		},
		Wing = wing,
		WingTip = tip,
	},
}
