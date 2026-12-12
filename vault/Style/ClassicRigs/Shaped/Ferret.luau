-- Ferret (shaped, 2026-11-28 rollout): Animals/Ferret.luau with the shaping pass. Quadruped template.
-- Species notes: very long thin tube body on short dark legs (front nearly straight, hind bent), the back arched
-- over the hindquarters; short slim neck, small pale head held over the chest, short blunt snout tapering to a
-- pink nose; small round ears; long dark tail held out and drooping a little, thinning to the tip.
-- Reads as itself by: the dark bandit mask across a pale face, the long thin buff body with a darker arched
-- hump over the hips, dark legs and dark tail (weasel: chestnut with a white underside line, short tail).
local head = {
	-- dark bandit mask across the eyes, wrapping onto the cheek sides
	{ "box", { 0.95, 0.3, 0.14 }, on = "skull", face = "front", uv = { 0, 0.2 }, sink = 0.07, color = "mask", name = "mask" },
	{ "box", { 0.22, 0.22, 0.1 }, on = "mask", face = "front", uv = { 0.55, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	{ "box", { 0.45, 0.28, 0.12 }, on = "skull", face = "right", uv = { -0.45, 0.2 }, sink = 0.06, color = "mask", mirror = true },
	-- pink nose on the tapered snout tip
	{ "box", { 0.22, 0.14, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.2 }, sink = 0.05, color = "pink", mat = "smooth" },
	-- small round ears, pale with a darker rim
	{ "box", { 0.32, 0.24, 0.26 }, on = "skull", face = "top", uv = { 0.66, -0.5 }, sink = 0.07, color = "cream", name = "ear", mirror = true, bevel = 0.06 },
	{ "box", { 0.18, 0.13, 0.08 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.04, color = "pale", mirror = true },
}

local paws = {}
for _, u in { -0.5, 0.5 } do
	table.insert(paws, { "box", { 0.1, 0.08, 0.12 }, on = "hoof", face = "front", uv = { u, 0.15 }, sink = 0.05, color = "pale", mat = "smooth" })
end

return {
	archetype = "Quadruped",
	name = "Ferret",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "CFAE72", cream = "9C7448", pale = "F6EEDC", mask = "3A2618", dark = "3E2A1C", black = "110D0B", white = "FFFFFF", pink = "E89AA0", hoof = "2C1E14" },
	body = { len = 5.0, w = 1.2, h = 1.0, tuck = 0.92 },
	leg = { len = 0.6, thick = 0.44, depth = 0.48, hoofH = 0.2, knee = true, kneeAt = 0.5, out = 0.08, inset = 0.3, color = "dark",
		shape = { taper = 0.6, flare = 1.38, shoulder = 0.42, lean = -4, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 12, hock = 10 } },
	neck = { len = 0.9, w = 0.72, d = 0.7, angle = 35, at = 0.3, inset = 0.04, taper = 0.88 },
	head = { w = 1.1, h = 0.85, len = 0.95, pitch = 3, up = 0.2, fwd = 0.3, color = "pale",
		muzzle = { w = 0.6, h = 0.42, len = 0.55, v = -0.4, sink = 0.2, color = "pale", taper = { 0.65, { 1, 0.7 } } } },
	tail = { len = 1.9, thick = 0.42, angle = 100, at = 0.3, segments = 3, curve = 6, taper = 0.6, color = "dark" },
	add = {
		Body = {
			-- arched back: a darker hump over the hind half, sloping at both ends
			{ "box", { 1.0, 0.32, 2.6 }, { 0, 0.6, 0.6 }, "cream", rel = "body", bevel = 0.1, taper = { 0.85, 0.5, axis = "y" } },
		},
		Neck = {
			{ "box", { 0.6, 0.7, 0.14 }, on = "neck", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "pale" },
		},
		Head = head,
		ShinF = paws,
		ShinB = paws,
	},
}
