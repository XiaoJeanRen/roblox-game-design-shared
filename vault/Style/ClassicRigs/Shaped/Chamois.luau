-- Chamois (shaped, 2026-11-28 rollout): Animals/Chamois.luau with the shaping pass. Quadruped template.
-- Reads as itself by: small, compact goat-antelope with sturdy shortish legs (a climber, not a runner); a WHITE face
-- with a dark stripe running down through each eye; short thin black horns that rise straight up and HOOK sharply
-- back at the tip; brown body with a dark spine stripe and dark lower legs.
-- Joints and ends: front leg nearly straight, hind Z (stifle forward, hock back), dark sloped hooves; short neck at
-- a slant, head carried over the chest; muzzle narrowing to a black nose; pointed ears out to the sides; a short
-- dark tail held down.
local head = {
	-- white face panel on the skull front, dark stripes through the eyes on it
	{ "box", { 1.0, 0.9, 0.14 }, on = "skull", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "white", name = "face" },
	{ "box", { 0.18, 0.9, 0.1 }, on = "face", face = "front", uv = { 0.55, 0 }, sink = 0.04, color = "dark", name = "stripe", mirror = true },
	{ "box", { 0.24, 0.26, 0.1 }, on = "stripe", face = "front", uv = { 0, 0.2 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.08, 0.08, 0.08 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "glint", mat = "smooth", mirror = true },
	-- dark stripe continues down the muzzle sides, white chin
	{ "box", { 0.46, 0.2, 0.14 }, on = "muzzle", face = "right", uv = { 0.1, 0.3 }, sink = 0.07, color = "dark", mirror = true },
	{ "box", { 0.5, 0.3, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0.2 }, sink = 0.07, color = "white" },
	{ "box", { 0.34, 0.22, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.06, color = "black", mat = "smooth" },
	-- pointed ears out to the sides, white inside
	{ "box", { 0.3, 0.32, 0.55 }, on = "skull", face = "right", uv = { -0.45, 0.45 }, sink = 0.1, rot = { 0, 0, 25 }, color = "base", name = "ear", mirror = true,
		taper = { 0.45, 0.45, axis = "x" } },
	{ "box", { 0.16, 0.18, 0.14 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.08, color = "white", mirror = true },
}

-- horns: two upright pieces, then the tip hooked back (rel chain, local +Z = back), tapered to a point
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	table.insert(head, { "box", { 0.16, 0.42, 0.16 }, { 0.24 * side, 0.68, -0.1 }, "horn", mat = "smooth", rel = "skull", rot = { 0, 0, -4 * side }, name = "horn" .. tag .. "1" })
	table.insert(head, { "box", { 0.14, 0.36, 0.14 }, { 0, 0.36, 0 }, "horn", mat = "smooth", rel = "horn" .. tag .. "1", rot = { 22, 0, 0 }, name = "horn" .. tag .. "2" })
	table.insert(head, { "box", { 0.13, 0.36, 0.13 }, { 0, 0.26, 0.1 }, "horn", mat = "smooth", rel = "horn" .. tag .. "2", rot = { 130, 0, 0 },
		taper = { 0.35, 0.35, axis = "y" } })
end

return {
	archetype = "Quadruped",
	name = "Chamois",
	scale = 0.75,
	bevel = 0.12,
	palette = { base = "6E4A2C", dark = "241810", pale = "C8B494", white = "F2EEE6", black = "100C0A", glint = "FFFFFF", horn = "141010", hoof = "1A1410" },
	body = { len = 3.0, w = 1.5, h = 1.55, chest = true, tuck = 0.82 },
	leg = { len = 1.9, thick = 0.48, depth = 0.54, hoofH = 0.32, knee = true, kneeAt = 0.55, out = 0.08, inset = 0.3, shinColor = "dark",
		shape = { taper = 0.58, flare = 1.4, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.8, hoofSlope = 0.7 },
		hind = { thick = 1.08, depth = 1.05, lean = 12, hock = 14 } },
	neck = { len = 1.3, w = 0.9, d = 1.0, angle = 26, at = 0.3, inset = 0.05, taper = 0.8 },
	head = { w = 1.15, h = 1.05, len = 1.1, pitch = 14, up = 0.18, fwd = 0.3,
		muzzle = { w = 0.75, h = 0.6, len = 0.6, v = -0.28, sink = 0.3, taper = { 0.8, { 1, 0.78 } } } },
	tail = { len = 0.55, thick = 0.26, angle = 25, at = 0.35, segments = 2, curve = -5, taper = 0.75, color = "dark" },
	add = {
		Body = {
			{ "box", { 0.4, 2.6, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" },
			{ "box", { 0.9, 1.3, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.3 }, sink = 0.07, color = "pale" },
			-- pale rump patch
			{ "box", { 0.8, 0.7, 0.14 }, on = "body", face = "back", uv = { 0, -0.1 }, sink = 0.07, color = "pale" },
		},
		Head = head,
	},
}
