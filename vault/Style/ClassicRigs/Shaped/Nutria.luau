-- Nutria (shaped, 2026-11-28 rollout): Animals/Nutria.luau with the shaping pass. Quadruped template.
-- Joints and ends: short legs, front nearly straight with small claws, hind bent (thigh back, foot forward) with
-- dark webbed feet; low body hunched over the hips with a shaggy dark back; short neck, head low and forward; blunt
-- muzzle with a white whisker patch; small round ears; long thin round tail held out low, thinning to a point.
-- Reads as itself by: the big orange front teeth under a white whisker patch with long whiskers, the long thin round
-- scaly tail (beaver: flat paddle; capybara: none), the shaggy hunched back, smaller and lower than the beaver.
local body, head, tail, claws = {}, {}, {}, {}

-- hunched shaggy back: stacked tapered block, then staggered dark fur tufts on it
table.insert(body, { "box", { 1.6, 0.4, 2.2 }, { 0, 0.92, 0.3 }, "base", rel = "body", bevel = 0.1, taper = { 0.85, 0.55, axis = "y" } })
table.insert(body, { "box", { 1.1, 0.8, 0.26 }, on = "body", face = "top", uv = { 0.05, 0.45 }, sink = 0.1, color = "dark" })
table.insert(body, { "box", { 1.0, 0.7, 0.22 }, { 0.06, 1.18, 0.05 }, "dark", rel = "body", taper = { 0.8, 0.8, axis = "y" } })
table.insert(body, { "box", { 0.9, 0.7, 0.22 }, { -0.06, 1.14, 0.75 }, "dark", rel = "body", taper = { 0.8, 0.8, axis = "y" } })
table.insert(body, { "box", { 1.0, 1.6, 0.26 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.19, color = "belly" })

-- face: white whisker patch on the muzzle front, dark nose on it, orange teeth hanging below, whiskers
table.insert(head, { "box", { 0.85, 0.55, 0.12 }, on = "muzzle", face = "front", uv = { 0, -0.1 }, sink = 0.05, color = "white", mat = "smooth", name = "patch" })
table.insert(head, { "box", { 0.4, 0.2, 0.1 }, on = "patch", face = "front", uv = { 0, 0.5 }, sink = 0.04, color = "nose", mat = "smooth" })
table.insert(head, { "box", { 0.15, 0.4, 0.14 }, on = "muzzle", face = "front", uv = { 0.15, -1.0 }, sink = 0.1, color = "tooth", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.05, 0.05, 0.75 }, on = "muzzle", face = "right", uv = { 0.75, 0.0 }, sink = 0.28, color = "white", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.05, 0.05, 0.7 }, on = "muzzle", face = "right", uv = { 0.75, -0.4 }, sink = 0.28, rot = { 0, 0, -12 }, color = "white", mat = "smooth", mirror = true })
-- eyes high on the skull sides: pale ring then pupil
table.insert(head, { "box", { 0.28, 0.26, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.4 }, sink = 0.06, color = "pale", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.16, 0.16, 0.1 }, on = "eye", face = "right", uv = { 0.3, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- small round ears
table.insert(head, { "box", { 0.32, 0.28, 0.28 }, on = "skull", face = "top", uv = { 0.68, -0.55 }, sink = 0.1, color = "dark", mirror = true,
	taper = { 0.7, 0.7, axis = "y" } })

-- scaly rings on the round tail: two per chain piece (rel tailN, +y = base end); width = thickness there + 0.06
local segs, L, t0, tp = 4, 3.2, 0.26, 0.4
local r = tp ^ (1 / segs)
local pl = L / segs
for i = 1, segs do
	local tb = t0 * r ^ (i - 1)
	for _, y in { 0.22, -0.22 } do
		local th = tb * (1 - (1 - r) * (0.5 - y / pl))
		table.insert(tail, { "box", { th + 0.06, 0.08, th + 0.06 }, { 0, y, 0 }, "ring", rel = (i == 1) and "tail" or ("tail" .. i) })
	end
end

for _, u in { -0.5, 0, 0.5 } do
	table.insert(claws, { "box", { 0.1, 0.1, 0.16 }, on = "hoof", face = "front", uv = { u, 0.15 }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.45, { 1, 0.4 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Nutria",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "4A3020", dark = "2C1C12", belly = "7A604A", white = "ECE8E0", pale = "E8DCC8", nose = "1A1210", black = "100C0A", tooth = "D8701C",
		hoof = "1A1410", ring = "3A2A20", claw = "C8B8A0" },
	body = { len = 3.8, w = 1.9, h = 1.6, tuck = 0.85 },
	leg = { len = 0.7, thick = 0.5, depth = 0.6, out = 0.06, hoofH = 0.2, hoof = "dark", inset = 0.3, knee = true, kneeAt = 0.5,
		shape = { taper = 0.65, flare = 1.38, shoulder = 0.42, lean = -3, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.85 },
		hind = { thick = 1.1, depth = 1.1, lean = 14, hock = 12 } },
	neck = { len = 0.8, w = 1.1, d = 1.05, angle = 58, at = 0.2, inset = 0.04, taper = 0.9 },
	head = { w = 1.5, h = 1.25, len = 1.3, pitch = 6, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.1, h = 0.85, len = 0.6, v = -0.15, sink = 0.2, taper = { 0.88, { 1, 0.85 } } } },
	tail = { len = L, thick = t0, angle = 84, at = 0.3, segments = segs, curve = -5, taper = tp, color = "dark" },
	add = {
		Body = body,
		Head = head,
		Tail = tail,
		ShinF = claws,
		ShinB = {
			-- dark webbed hind feet, longer than the front ones
			{ "box", { 0.62, 0.14, 0.85 }, { 0, -0.03, -0.12 }, "dark", rel = "hoof" },
		},
	},
}
