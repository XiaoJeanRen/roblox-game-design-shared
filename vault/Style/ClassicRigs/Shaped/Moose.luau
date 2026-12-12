-- Moose (shaped, 2026-11-28 rollout): Animals/Moose.luau with the shaping pass. Quadruped template.
-- Reads as itself by: huge flat PALMATE antlers spreading out to the sides (a broad plate tilted up, pointed tines
-- along its rim); a big shoulder hump, so the back slopes down to a small rump; a long heavy droopy muzzle with an
-- overhanging upper lip; a hanging bell under the throat; very long pale legs under a dark body.
-- Joints and ends: front leg nearly straight, hind Z (stifle forward, hock back), big dark sloped hooves; short
-- thick neck, head carried low and forward; ears out to the sides; a stubby tail.
local head = {
	-- overhanging upper lip / nose, droopy, with nostrils
	{ "box", { 1.15, 0.6, 0.4 }, on = "muzzle", face = "front", uv = { 0, 0.1 }, sink = 0.1, color = "base", name = "lip", bevel = 0.12,
		taper = { 1, { 0.75, 1 }, axis = "-z" } },
	{ "box", { 0.24, 0.2, 0.08 }, on = "lip", face = "front", uv = { 0.5, 0.2 }, color = "black", mat = "smooth", mirror = true },
	-- eyes on the sides of the head, high and forward
	{ "box", { 0.4, 0.4, 0.1 }, on = "skull", face = "right", uv = { 0.5, 0.3 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.13, 0.13, 0.08 }, on = "eye", face = "right", uv = { 0.45, 0.45 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
	-- throat bell: a hanging flap with a hair tuft
	{ "box", { 0.42, 0.9, 0.8 }, on = "skull", face = "bottom", uv = { 0, -0.25 }, sink = 0.12, color = "dark", name = "bell", taper = { 0.7, 0.5, axis = "-y" } },
	-- ears out to the sides, narrowing
	{ "box", { 0.4, 0.45, 0.65 }, on = "skull", face = "right", uv = { -0.6, 0.55 }, sink = 0.1, rot = { 0, 0, 25 }, color = "base", mirror = true,
		taper = { 0.55, 0.55, axis = "x" } },
	-- antlers: a short beam out of the crown, a wide flat palm tilted up and out, pointed tines along its outer rim,
	-- and a brow palm reaching forward
	{ "box", { 0.42, 0.42, 0.55 }, on = "skull", face = "top", uv = { 0.6, -0.35 }, sink = 0.12, rot = { 0, 0, -20 }, color = "antler", mat = "smooth", name = "beam", mirror = true },
	{ "box", { 2.0, 0.26, 1.8 }, on = "beam", face = "right", uv = { 0.05, 0.5 }, sink = 0.15, rot = { 0, 0, 28 }, color = "antler", mat = "smooth", name = "palm", mirror = true },
}
-- tines on the outer rim (pointing out) and on the back rim (pointing back)
for _, u in { -0.75, -0.25, 0.25, 0.75 } do
	table.insert(head, { "box", { 0.26, 0.24, 0.5 }, on = "palm", face = "right", uv = { u, 0 }, sink = 0.06, color = "antler", mat = "smooth", mirror = true,
		taper = { 0.25, 0.35, axis = "x" } })
end
for _, u in { 0.2, 0.7 } do
	table.insert(head, { "box", { 0.26, 0.24, 0.45 }, on = "palm", face = "back", uv = { u, 0 }, sink = 0.06, color = "antler", mat = "smooth", mirror = true,
		taper = { 0.35, 0.25, axis = "z" } })
end
-- brow palm: a smaller plate reaching forward with two tines
table.insert(head, { "box", { 0.24, 0.26, 0.8 }, on = "palm", face = "front", uv = { -0.5, 0 }, sink = 0.08, color = "antler", mat = "smooth", name = "brow", mirror = true,
	taper = { 0.5, 0.6, axis = "-z" } })

return {
	archetype = "Quadruped",
	name = "Moose",
	scale = 0.95,
	bevel = 0.14,
	palette = { base = "3E2414", dark = "24140A", leg = "8C6E50", antler = "D3BE91", black = "120D0A", white = "FFFFFF", hoof = "241C16" },
	body = { len = 4.6, w = 2.3, h = 2.4, chest = true, tuck = 0.82 },
	leg = { len = 3.1, thick = 0.78, depth = 0.82, hoofH = 0.42, knee = true, kneeAt = 0.55, color = "leg", out = 0.1, inset = 0.4,
		shape = { taper = 0.5, flare = 1.45, shoulder = 0.42, lean = -3, shinLean = 2, shinTaper = 0.8, hoofSlope = 0.7 },
		hind = { thick = 1.05, depth = 1.08, lean = 12, hock = 15 } },
	neck = { len = 1.7, w = 1.4, d = 1.6, angle = 55, at = 0.28, inset = 0.04, taper = 0.85 },
	head = { w = 1.5, h = 1.45, len = 1.6, pitch = 25, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.3, h = 1.2, len = 1.5, v = -0.15, sink = 0.25, taper = { 0.88, { 1, 0.85 } } } },
	tail = { len = 0.6, thick = 0.4, angle = 120, at = 0.3, segments = 2, curve = 20, taper = 0.7 },
	add = {
		Body = {
			-- shoulder hump: a mound narrowing upward, over the front legs
			{ "box", { 2.0, 1.9, 0.9 }, on = "body", face = "top", uv = { 0, 0.42 }, sink = 0.14, color = "base", taper = { 0.75, 0.5, axis = "y" }, bevel = 0.14 },
			{ "box", { 1.4, 2.4, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.3 }, sink = 0.07, color = "dark" },
		},
		Head = head,
	},
}
