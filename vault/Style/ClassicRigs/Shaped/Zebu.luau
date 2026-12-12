-- Zebu (shaped, 2026-11-28 rollout): Animals/Zebu.luau with the shaping pass. Quadruped template.
-- Reads as itself by: a big dark fatty HUMP standing up over the shoulders and leaning back; a deep DEWLAP fold
-- hanging under the throat and down the chest; long ears drooping down the sides of the head; short up-curved
-- dark horns. Leaner and longer-legged than the Cow, Bull and Buffalo, pale grey.
-- Joints and ends: long slim legs, front nearly straight, hind Z with a clear hock, small dark sloped cloven hooves;
-- neck sloping forward, head pitched nose-down; long thin tail to a dark tuft.
local cloven = { { "box", { 0.07, 0.24, 0.14 }, on = "hoof", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "black", mat = "smooth" } }

local head = {
	{ "box", { 0.9, 0.4, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.07, color = "dark", mat = "smooth", name = "nose" },
	{ "box", { 0.16, 0.14, 0.09 }, on = "nose", face = "front", uv = { 0.5, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
	{ "box", { 0.32, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.55 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- long drooping ears: out from the skull sides, turned down, narrowing to a rounded tip, dark inside
	{ "box", { 0.5, 0.26, 1.2 }, on = "skull", face = "right", uv = { -0.25, 0.3 }, sink = 0.14, rot = { 0, 0, -55 }, color = "base", name = "ear", mirror = true,
		taper = { 0.7, 0.6, axis = "x" } },
	-- dark poll between the horns
	{ "box", { 0.7, 0.5, 0.14 }, on = "skull", face = "top", uv = { 0, -0.2 }, sink = 0.07, color = "dark" },
}
-- short horns: a base stub and a tip turned up and inward, to a point
for _, side in { 1, -1 } do
	local tag = side > 0 and "R" or "L"
	table.insert(head, { "box", { 0.3, 0.42, 0.3 }, { 0.62 * side, 0.82, 0.25 }, "horn", rel = "skull", rot = { 0, 0, -40 * side }, mat = "smooth", name = "horn" .. tag })
	table.insert(head, { "box", { 0.24, 0.42, 0.24 }, { 0, 0.34, 0 }, "horn", rel = "horn" .. tag, rot = { 0, 0, 45 * side }, mat = "smooth",
		taper = { 0.25, 0.25, axis = "y" } })
end

return {
	archetype = "Quadruped",
	name = "Zebu",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "8C857A", hump = "5C5650", dark = "3A3632", horn = "2E2A26", black = "100E0C", white = "FFFFFF", hoof = "2A2622" },
	body = { len = 4.0, w = 1.9, h = 1.9, rump = true, tuck = 0.8 },
	leg = { len = 2.1, thick = 0.62, depth = 0.7, hoofH = 0.38, knee = true, kneeAt = 0.55, out = 0.08, inset = 0.3,
		shape = { taper = 0.55, flare = 1.45, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.78, hoofSlope = 0.7 },
		hind = { thick = 1.08, depth = 1.08, lean = 13, hock = 15 } },
	neck = { len = 1.3, w = 1.15, d = 1.35, angle = 62, at = 0.12, inset = 0.03, taper = 0.85 },
	head = { w = 1.4, h = 1.35, len = 1.5, pitch = 20, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.15, h = 0.8, len = 0.65, v = -0.35, sink = 0.3, taper = { 0.88, { 1, 0.8 } } } },
	tail = { len = 1.9, thick = 0.24, angle = 12, at = 0.3, segments = 2, curve = -5, taper = 0.75, tuft = { thick = 0.42, len = 0.55, color = "dark" } },
	add = {
		Body = {
			-- big fatty hump over the shoulders: tall, narrowing upward, leaning back (back side slopes more)
			{ "box", { 1.4, 1.5, 1.4 }, on = "body", face = "top", uv = { 0, 0.55 }, sink = 0.14, color = "hump", bevel = 0.12,
				taper = { 0.7, { 0.75, 0.35 }, axis = "y" } },
			-- dewlap: a thin flap hanging from the chest front, shorter toward its lower edge
			{ "box", { 0.3, 1.3, 1.0 }, { 0, -0.75, -2.05 }, "base", rel = "body", taper = { 1, 0.45, axis = "-y" } },
		},
		Neck = {
			-- dewlap along the underside of the neck
			{ "box", { 0.28, 1.1, 0.6 }, { 0, -0.1, -0.78 }, "base", rel = "neck" },
		},
		Head = head,
		ShinF = cloven,
		ShinB = cloven,
	},
}
