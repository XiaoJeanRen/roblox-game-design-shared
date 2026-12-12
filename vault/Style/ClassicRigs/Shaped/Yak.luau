-- Yak (shaped, 2026-11-28 rollout): Animals/Yak.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a long shaggy SKIRT of near-black hair hanging in steps around the body almost to the ground
-- (only the lower legs show), with ragged locks at the hem; a big shoulder hump; a big bushy tail like a broom;
-- pale horns out to the sides then up, a pale muzzle, a shaggy forelock.
-- Joints and ends: legs mostly hidden, short sturdy shins with a small hind hock, dark sloped cloven hooves; short
-- neck, head carried low in front of the hump.
local cloven = { { "box", { 0.08, 0.28, 0.16 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.12, color = "black", mat = "smooth" } }

local body = {
	-- shaggy skirt: two stepped tiers around and under the body
	{ "box", { 3.0, 1.0, 4.7 }, { 0, -0.95, 0.05 }, "hair", rel = "body", name = "skirt1", bevel = 0.12 },
	{ "box", { 2.8, 0.8, 3.4 }, { 0, -1.65, 0.05 }, "hair", rel = "body", name = "skirt2", bevel = 0.12 },
	-- shoulder hump, a mound narrowing upward and sloping back
	{ "box", { 2.2, 1.8, 1.0 }, on = "body", face = "top", uv = { 0, 0.45 }, sink = 0.14, color = "base", bevel = 0.12,
		taper = { 0.75, { 0.85, 0.4 }, axis = "y" } },
	-- pale saddle band on the back
	{ "box", { 1.4, 1.5, 0.14 }, on = "body", face = "top", uv = { 0, -0.45 }, sink = 0.07, color = "pale" },
}
-- ragged hem: hanging locks on the lower tier, staggered in length, each narrowing to its end
for i, u in { -0.6, 0, 0.6 } do
	local long = (i % 2 == 1)
	table.insert(body, { "box", { 0.7, long and 1.0 or 0.75, long and 0.26 or 0.2 }, on = "skirt2", face = "right", uv = { u, long and -0.95 or -0.75 },
		sink = long and 0.1 or 0.06, color = "hair", mirror = true, taper = { 1, 0.6, axis = "-y" } })
end
-- locks hanging from the upper tier at the front and back ends
for _, u in { -0.85, 0.85 } do
	table.insert(body, { "box", { 0.6, 0.7, 0.22 }, on = "skirt1", face = "right", uv = { u, -0.9 }, sink = 0.08, color = "hair", mirror = true,
		taper = { 1, 0.6, axis = "-y" } })
end
-- front and back fringes
table.insert(body, { "box", { 1.8, 0.7, 0.22 }, on = "skirt1", face = "front", uv = { 0, -0.9 }, sink = 0.08, color = "hair", taper = { 0.8, 1, axis = "-y" } })
table.insert(body, { "box", { 1.8, 0.6, 0.22 }, on = "skirt1", face = "back", uv = { 0, -0.9 }, sink = 0.08, color = "hair", taper = { 0.8, 1, axis = "-y" } })

return {
	archetype = "Quadruped",
	name = "Yak",
	scale = 0.95,
	bevel = 0.12,
	palette = { base = "38261A", hair = "1A110B", pale = "A8936F", horn = "B0A285", black = "0E0B09", white = "F2ECE0", hoof = "1A1410" },
	body = { len = 4.4, w = 2.6, h = 2.4, tuck = 0.9 },
	leg = { len = 1.8, thick = 1.1, depth = 1.2, hoofH = 0.4, knee = true, kneeAt = 0.5, out = -0.1, inset = 0.35,
		shape = { taper = 0.75, flare = 1.3, shoulder = 0.4, lean = -2, shinLean = 1, shinTaper = 0.8, hoofSlope = 0.75 },
		hind = { thick = 1.0, depth = 1.0, lean = 8, hock = 8 } },
	neck = { len = 1.1, w = 1.7, d = 1.8, angle = 72, at = 0.05, inset = 0.03, taper = 0.9 },
	head = { w = 1.7, h = 1.6, len = 1.5, pitch = 18, up = 0.15, fwd = 0.35,
		muzzle = { w = 1.25, h = 0.85, len = 0.7, v = -0.35, sink = 0.3, color = "pale", taper = { 0.88, { 1, 0.85 } } } },
	-- bushy broom tail: short base, a big long tuft
	tail = { len = 0.9, thick = 0.4, angle = 25, at = 0.3, segments = 2, curve = -6, taper = 0.85, tuft = { thick = 0.85, len = 1.2, color = "hair" } },
	add = {
		Body = body,
		Head = {
			{ "box", { 0.24, 0.2, 0.1 }, on = "muzzle", face = "front", uv = { 0.5, 0.25 }, color = "black", mat = "smooth", mirror = true },
			-- eyes: pale ring so they read on the dark face
			{ "box", { 0.38, 0.38, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.15 }, color = "white", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.22, 0.26, 0.09 }, on = "eye", face = "front", uv = { -0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
			-- shaggy forelock and cheek / throat hair
			{ "box", { 1.4, 1.0, 0.5 }, on = "skull", face = "top", uv = { 0, 0.3 }, sink = 0.12, color = "base", bevel = 0.1, taper = { 0.8, 0.7, axis = "y" } },
			{ "box", { 1.0, 0.6, 0.8 }, on = "skull", face = "bottom", uv = { 0, -0.2 }, sink = 0.12, color = "hair", taper = { 0.7, 0.6, axis = "-y" } },
			-- ears out to the sides
			{ "box", { 0.5, 0.3, 0.5 }, on = "skull", face = "right", uv = { -0.5, 0.1 }, sink = 0.1, rot = { 0, 0, -15 }, color = "base", mirror = true },
			-- horns: out, then up and slightly out, to a pale point
			{ "box", { 0.4, 0.38, 0.55 }, on = "skull", face = "right", uv = { -0.15, 0.7 }, sink = 0.08, color = "horn", mat = "smooth", name = "horn1", mirror = true },
			{ "box", { 0.34, 0.34, 0.85 }, on = "horn1", face = "top", uv = { 0.45, 0 }, sink = 0.08, rot = { 0, 0, -12 }, color = "horn", mat = "smooth", name = "horn2", mirror = true,
				taper = { 0.6, 0.6, axis = "y" } },
			{ "box", { 0.22, 0.22, 0.4 }, on = "horn2", face = "top", uv = { 0, 0 }, sink = 0.05, color = "horn", mat = "smooth", mirror = true,
				taper = { 0.2, 0.2, axis = "y" } },
		},
		ShinF = cloven,
		ShinB = cloven,
	},
}
