-- Triceratops (shaped, 2026-11-28 rollout): Animals/Triceratops.luau with the shaping pass. Quadruped template.
-- Reads as itself by: three horns (two long ivory brow horns sweeping forward and a little out, one short nose
-- horn), a big solid rounded frill leaning back with an orange rim and small pale knobs along its edge (no long
-- spikes), a big low head with a dark hooked beak, and a heavy olive body on thick legs.
-- Joints and ends: columnar legs, front nearly straight, hind with a slight bend; blunt feet with three pale nails;
-- snout tapering to the beak; tail in three pieces thinning to a point.
local nails = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.26, 0.22, 0.14 }, on = "hoof", face = "front", uv = { u, 0.1 }, sink = 0.09, color = "horn", mat = "smooth" })
end

local head = {
	-- solid frill leaning back, rounded at the top (narrower top), orange rim plate behind it
	{ "box", { 4.0, 0.48, 2.5 }, on = "skull", face = "top", uv = { 0, -0.72 }, sink = 0.5, rot = { 22, 0, 0 }, color = "base", name = "frill", bevel = 0.12,
		taper = { 0.78, 1, axis = "y" } },
	{ "box", { 4.4, 2.75, 0.2 }, on = "frill", face = "back", uv = { 0, 0.06 }, sink = 0.08, color = "rim", name = "rim",
		taper = { 0.8, 1, axis = "y" } },
	-- brow horns: long, sweeping forward and a little out
	{ "box", { 0.42, 0.42, 2.3 }, on = "skull", face = "top", uv = { 0.48, 0.2 }, sink = 0.4, rot = { -48, 0, -8 }, color = "horn", mat = "smooth", mirror = true,
		taper = { 0.25, 0.25, axis = "y" } },
	-- short nose horn on the muzzle top
	{ "box", { 0.4, 0.42, 0.75 }, on = "muzzle", face = "top", uv = { 0, 0.25 }, sink = 0.24, color = "horn", mat = "smooth",
		taper = { 0.3, { 0.6, 0.2 }, axis = "y" } },
	-- dark hooked beak: sloping upper beak plus a hook hanging from its front edge
	{ "box", { 0.95, 0.85, 0.45 }, on = "muzzle", face = "front", uv = { 0, -0.15 }, sink = 0.1, color = "beak", mat = "smooth", name = "beak",
		taper = { 0.7, { 1, 0.45 }, axis = "-z" } },
	{ "box", { 0.55, 0.32, 0.32 }, on = "beak", face = "bottom", uv = { 0, 0.55 }, sink = 0.06, color = "beak", mat = "smooth", taper = { 0.6, 0.5, axis = "-y" } },
	-- eyes on the skull sides under a brow ridge, nostril on the snout
	{ "box", { 0.4, 0.4, 0.1 }, on = "skull", face = "right", uv = { 0.05, 0.15 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.14, 0.14, 0.06 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
	{ "box", { 0.6, 0.16, 0.16 }, on = "skull", face = "right", uv = { 0.05, 0.5 }, sink = 0.08, color = "dark", mirror = true },
	{ "box", { 0.22, 0.22, 0.12 }, on = "muzzle", face = "right", uv = { -0.4, 0.3 }, sink = 0.08, color = "black", mat = "smooth", mirror = true },
	-- cheek points (jugal horns), short, pointing out and down
}
table.insert(head, { "box", { 0.34, 0.34, 0.45 }, on = "skull", face = "right", uv = { -0.2, -0.6 }, sink = 0.1, color = "horn", mat = "smooth", taper = { 0.3, 0.3, axis = "x" } })
table.insert(head, { "box", { 0.34, 0.34, 0.45 }, on = "skull", face = "left", uv = { -0.2, -0.6 }, sink = 0.1, color = "horn", mat = "smooth", taper = { 0.3, 0.3, axis = "-x" } })
-- small pale knobs along the frill edge (on the rim top and upper sides)
for _, u in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(head, { "box", { 0.34, 0.3, 0.3 }, on = "rim", face = "top", uv = { u, 0 }, sink = 0.1, color = "horn", mat = "smooth", taper = { 0.4, 0.5, axis = "y" } })
end
-- dark spots on the frill front
for _, p in { { -0.55, 0.35 }, { 0.55, 0.35 }, { -0.22, 0.65 }, { 0.22, 0.65 } } do
	table.insert(head, { "box", { 0.42, 0.42, 0.12 }, on = "frill", face = "front", uv = p, sink = 0.06, color = "dark", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Triceratops",
	scale = 0.84,
	bevel = 0.14,
	palette = { base = "55602F", dark = "333B1C", belly = "C2B07A", rim = "D0662A", horn = "EDE3C8", beak = "2B2620", black = "120F0D", white = "FFFFFF", hoof = "3E4622" },
	body = { len = 5.4, w = 3.0, h = 2.6, tuck = 0.85, rump = true },
	-- graviportal pillar legs (owner 2026-11-28)
	leg = { len = 1.8, thick = 1.4, depth = 1.5, hoofH = 0.42, out = 0.1, inset = 0.35, knee = true, kneeAt = 0.5,
		shape = { taper = 0.9, flare = 1.1, shoulder = 0.45, lean = 0, shinLean = 0, shinTaper = 0.97, hoofSlope = 0.8 },
		hind = { thick = 1.05, depth = 1.05, lean = 2, hock = 1 } },
	neck = { len = 1.1, w = 2.1, d = 2.0, angle = 78, at = 0.05, inset = 0.03, taper = 0.9 },
	head = { w = 2.5, h = 2.1, len = 2.4, pitch = 12, up = 0.15, fwd = 0.4,
		muzzle = { w = 1.5, h = 1.15, len = 1.15, v = -0.25, sink = 0.3, taper = { 0.8, { 1, 0.75 } } } },
	tail = { len = 2.7, thick = 1.15, angle = 86, at = 0.3, segments = 3, curve = 4, taper = 0.35 },
	add = {
		Body = {
			{ "box", { 2.0, 4.2, 0.16 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.08, color = "belly" },
		},
		Head = head,
		ShinF = nails,
		ShinB = nails,
	},
}
