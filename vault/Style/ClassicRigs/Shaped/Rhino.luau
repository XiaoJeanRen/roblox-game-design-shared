-- Rhino (shaped pilot, 2026-11-27): Animals/Rhino.luau with the shaping pass. Quadruped template.
-- Species notes: heavy column legs, almost straight, thick to the foot, three wide pale nails; long deep barrel
-- body with armour-plate folds (a shoulder fold and a hip fold down each side, a raised shoulder plate and a rump
-- plate on the back); very short thick neck with skin rings; big low nose-down head; wide square muzzle with two
-- pointed ivory horns (big front one sweeping back, small rear one); small upright tapered ears; thin tail with
-- a dark tuft.
local nails = {}
for _, u in { -0.55, 0, 0.55 } do
	table.insert(nails, { "box", { 0.28, 0.24, 0.18 }, on = "hoof", face = "front", uv = { u, 0.05 }, sink = 0.1, color = "horn", mat = "smooth",
		taper = { 0.7, { 1, 0.5 }, axis = "-z" } })
end

local body = {}
-- fold lines down each side: shoulder fold (forward) and hip fold, plus a low fold along the flank
for _, u in { 0.36, -0.42 } do
	table.insert(body, { "box", { 0.18, 2.2, 0.14 }, on = "body", face = "right", uv = { u, 0.0 }, sink = 0.07, color = "dark", mirror = true })
end
table.insert(body, { "box", { 3.4, 0.14, 0.14 }, on = "body", face = "right", uv = { -0.03, -0.55 }, sink = 0.07, color = "dark", mirror = true })
-- raised armour plates on the back: shoulder plate and rump plate, sloping at their ends
table.insert(body, { "box", { 2.7, 1.5, 0.45 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.1, color = "base", bevel = 0.12,
	taper = { 0.9, 0.8, axis = "y" } })
table.insert(body, { "box", { 2.6, 1.4, 0.3 }, on = "body", face = "top", uv = { 0, -0.5 }, sink = 0.1, color = "base", bevel = 0.1,
	taper = { 0.9, 0.8, axis = "y" } })

return {
	archetype = "Quadruped",
	name = "Rhino",
	scale = 1.05,
	bevel = 0.12,
	palette = { base = "514B46", dark = "302C29", horn = "B8A887", black = "120F0D", white = "FFFFFF", hoof = "4A4540" },
	body = { len = 5.2, w = 3.0, h = 2.6, tuck = 0.88 },
	leg = { len = 1.4, thick = 1.2, depth = 1.3, hoofH = 0.42, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.4,
		shape = { taper = 0.78, flare = 1.3, shoulder = 0.48, lean = -2, shinLean = 1, shinTaper = 0.82, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.1, lean = 8, hock = 6 } },
	neck = { len = 1.0, w = 1.8, d = 2.0, angle = 60, at = 0.05, inset = 0.03, taper = 0.92 },
	head = { w = 2.2, h = 1.8, len = 2.4, pitch = 18, up = 0.1, fwd = 0.35,
		muzzle = { w = 1.9, h = 1.3, len = 1.0, v = -0.2, sink = 0.3, taper = { 0.9, { 1, 0.85 } } } },
	tail = { len = 1.2, thick = 0.3, angle = 20, at = 0.3, segments = 2, curve = 0, taper = 0.7, tuft = { thick = 0.4, len = 0.45, color = "dark" } },
	add = {
		Body = body,
		Neck = {
			-- skin fold rings
			{ "box", { 1.86, 0.14, 2.06 }, { 0, -0.15, 0 }, "dark", rel = "neck" },
		},
		Head = {
			-- big front horn on the muzzle top (top slopes down after the taper: sunk deeper), sweeping back to a point
			{ "box", { 0.75, 0.95, 1.45 }, on = "muzzle", face = "top", uv = { 0, 0.05 }, sink = 0.2, color = "horn", mat = "smooth",
				taper = { 0.25, { 0.1, 0.5 }, axis = "y" } },
			-- small rear horn on the skull top
			{ "box", { 0.55, 0.6, 0.75 }, on = "skull", face = "top", uv = { 0, 0.25 }, sink = 0.1, color = "horn", mat = "smooth",
				taper = { 0.3, { 0.2, 0.6 }, axis = "y" } },
			-- nostrils and mouth line
			{ "box", { 0.2, 0.22, 0.1 }, on = "muzzle", face = "front", uv = { 0.55, 0.1 }, color = "black", mat = "smooth", mirror = true },
			{ "box", { 1.3, 0.1, 0.08 }, on = "muzzle", face = "front", uv = { 0, -0.55 }, color = "dark", mat = "smooth" },
			-- small eyes on the sides of the head
			{ "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { -0.35, 0.15 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			-- small upright ears at the back of the skull, tapering to a point
			{ "box", { 0.45, 0.32, 0.75 }, on = "skull", face = "top", uv = { 0.7, -0.75 }, sink = 0.1, color = "base", mirror = true,
				taper = { 0.4, 0.5, axis = "y" } },
		},
		ShinF = nails,
		ShinB = nails,
	},
}
