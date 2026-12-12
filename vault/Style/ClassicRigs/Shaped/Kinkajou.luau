-- Kinkajou (shaped, 2026-11-28 rollout): Animals/Kinkajou.luau with the shaping pass. Quadruped template.
-- Species notes: small tree mammal - low long body on short legs (front straight, hind slightly bent), small
-- plantigrade paws; short neck, head carried over the chest; very round head, short tapering muzzle with a dark
-- nose, big dark eyes; small round ears set low and wide; very long prehensile tail, thinning to the tip and
-- curling down at the end.
-- Reads as itself by: the round head with tiny ears, plain golden-brown coat, long thin curling tail
-- (binturong: shaggy black, tufted ears; red panda: ringed bushy tail, white mask).
local head = {
	{ "box", { 0.32, 0.22, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.25 }, sink = 0.05, color = "nose", mat = "smooth" },
	-- big dark eyes with a glint
	{ "box", { 0.38, 0.38, 0.12 }, on = "skull", face = "front", uv = { 0.5, 0.3 }, sink = 0.06, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.35, 0.35 }, sink = 0.03, color = "pale", mat = "smooth", mirror = true },
	-- small round ears low on the skull sides-top
	{ "box", { 0.36, 0.3, 0.32 }, on = "skull", face = "top", uv = { 0.74, -0.3 }, sink = 0.1, color = "dark", name = "ear", mirror = true,
		taper = { 0.75, 0.8, axis = "y" } },
	{ "box", { 0.2, 0.16, 0.12 }, on = "ear", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "belly", mirror = true },
}

local body = {
	{ "box", { 0.8, 2.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.25 }, sink = 0.07, color = "belly" },
	{ "box", { 0.5, 2.4, 0.14 }, on = "body", face = "top", uv = { 0, 0 }, sink = 0.07, color = "dark" },
}

return {
	archetype = "Quadruped",
	name = "Kinkajou",
	scale = 0.6,
	bevel = 0.12,
	palette = { base = "7A4C1E", dark = "5A3816", belly = "B08048", pale = "F4EEE0", nose = "201410", black = "120C08", hoof = "2A1A10" },
	body = { len = 3.4, w = 1.5, h = 1.4, tuck = 0.85 },
	leg = { len = 0.9, thick = 0.5, depth = 0.55, hoofH = 0.2, knee = true, kneeAt = 0.5, out = 0.06, inset = 0.25, hoof = "dark",
		shape = { taper = 0.65, flare = 1.38, shoulder = 0.42, lean = -2, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 8 } },
	neck = { len = 0.7, w = 0.85, d = 0.9, angle = 35, at = 0.25, inset = 0.05, taper = 0.9 },
	head = { w = 1.7, h = 1.5, len = 1.4, pitch = 0, up = 0.2, fwd = 0.25,
		muzzle = { w = 0.7, h = 0.55, len = 0.5, v = -0.3, sink = 0.2, taper = { 0.75, { 1, 0.75 } } } },
	-- long tail: level at the base, then curling down piece by piece toward the tip
	tail = { len = 4.2, thick = 0.66, angle = 105, at = 0.3, segments = 4, curve = 18, taper = 0.55 },
	add = { Body = body, Head = head },
}
