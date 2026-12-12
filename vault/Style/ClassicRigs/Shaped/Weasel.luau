-- Weasel (shaped, 2026-11-28 rollout): Animals/Weasel.luau with the shaping pass. Quadruped template.
-- Species notes: the smallest and slimmest of the batch - a thin long chestnut tube on tiny short legs (front
-- straight, hind slightly bent); a fairly long slim neck holding the small head up; small flat head with a short
-- blunt snout; small round ears; a SHORT thin tail with a black tip (the old file's tail was as long as a ferret's).
-- Reads as itself by: chestnut above and white below with a straight dividing line along each flank, white
-- throat and chin, the slimmest body and the short black-tipped tail (ferret: mask, dark legs, long dark tail).
return {
	archetype = "Quadruped",
	name = "Weasel",
	scale = 0.6,
	bevel = 0.12,
	palette = { base = "763A18", under = "F4EFE4", black = "0F0B09", white = "FFFFFF", hoof = "4A2612", pink = "D9898C" },
	body = { len = 4.4, w = 0.95, h = 0.9, tuck = 0.94 },
	leg = { len = 0.5, thick = 0.36, depth = 0.4, hoofH = 0.16, knee = true, kneeAt = 0.5, out = 0.07, inset = 0.3,
		shape = { taper = 0.6, flare = 1.38, shoulder = 0.42, lean = -3, shinLean = 3, shinTaper = 0.88, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 8 } },
	neck = { len = 0.95, w = 0.58, d = 0.6, angle = 32, at = 0.32, inset = 0.03, taper = 0.9 },
	head = { w = 0.85, h = 0.68, len = 0.8, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.48, h = 0.32, len = 0.4, v = -0.45, sink = 0.2, taper = { 0.7, { 1, 0.7 } } } },
	tail = { len = 1.1, thick = 0.3, angle = 100, at = 0.3, segments = 2, curve = 6, taper = 0.75, tuft = { thick = 0.3, len = 0.42, color = "black" } },
	add = {
		Body = {
			-- white underside: belly panel plus a strip along the lower flank, its top edge a straight line
			{ "box", { 0.68, 3.9, 0.14 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "under" },
			{ "box", { 3.9, 0.36, 0.14 }, on = "body", face = "right", uv = { 0, -0.5 }, sink = 0.07, color = "under", mirror = true },
		},
		Neck = {
			{ "box", { 0.46, 0.85, 0.14 }, on = "neck", face = "front", uv = { 0, 0 }, sink = 0.07, color = "under" },
		},
		Head = {
			-- white chin and lips under the head and snout
			{ "box", { 0.7, 0.5, 0.2 }, on = "skull", face = "bottom", uv = { 0, 0.45 }, sink = 0.1, color = "under" },
			{ "box", { 0.4, 0.34, 0.2 }, on = "muzzle", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "under" },
			{ "box", { 0.18, 0.12, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "black", mat = "smooth" },
			{ "box", { 0.18, 0.2, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.35 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- small round ears
			{ "box", { 0.28, 0.2, 0.24 }, on = "skull", face = "top", uv = { 0.55, -0.5 }, sink = 0.06, color = "base", name = "ear", mirror = true, bevel = 0.05 },
			{ "box", { 0.16, 0.12, 0.08 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.04, color = "pink", mirror = true },
		},
	},
}
