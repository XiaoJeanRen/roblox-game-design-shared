-- Tapir (shaped, 2026-11-28 rollout): Animals/Tapir.luau with the shaping pass. Quadruped template.
-- Malayan tapir. Joints and ends: short stout legs, front straight, hind only slightly bent; splayed toes with
-- pale rounded nails (four in front, three behind) instead of hooves; thick short neck, heavy head carried low;
-- the muzzle narrows into a short trunk whose tip hangs down; stub tail.
-- Reads as itself: black front half and legs with a white saddle wrapped round the back half; short drooping
-- trunk; round upright ears with white rims; rounded barrel body with a high rump and a nearly level belly.
local B = { len = 4.0, w = 2.2, h = 2.0, tuck = 0.9 }

-- white saddle: a box round the back half, its underside rising with the belly (one-sided taper toward the rear)
local sLen = 2.3
local sz = B.len / 2 - sLen / 2 + 0.02
local frontZ = sz - sLen / 2
local function belly(z) return -B.h / 2 * (1 - (1 - B.tuck) * (z + B.len / 2) / B.len) end
local bF, bR = belly(frontZ) - 0.04, belly(B.len / 2) - 0.04
local topY = B.h / 2 + 0.04
local Hh = (topY - bF) / 2
local cy = topY - Hh
local k = (cy - bR) / Hh

local function nails(us)
	local t = {}
	for _, u in us do
		table.insert(t, { "box", { 0.2, 0.18, 0.14 }, on = "hoof", face = "front", uv = { u, 0.15 }, sink = 0.08, color = "toe", mat = "smooth",
			taper = { 0.8, { 1, 0.6 }, axis = "-z" } })
	end
	return t
end

return {
	archetype = "Quadruped",
	name = "Tapir",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "2C2828", white = "F2F0EA", toe = "B8AEA2", hoof = "33302E", eye = "5A3A26", nose = "3E3A38", pink = "C9A9A0" },
	body = B,
	leg = { len = 1.15, thick = 0.8, depth = 0.85, hoofH = 0.32, knee = true, kneeAt = 0.5, out = 0.08, inset = 0.3,
		shape = { taper = 0.75, flare = 1.3, shoulder = 0.42, lean = -2, shinLean = 1, shinTaper = 0.85, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.1, lean = 8, hock = 8 } },
	neck = { len = 1.0, w = 1.25, d = 1.4, angle = 70, at = 0.12, inset = 0.03, taper = 0.9 },
	head = { w = 1.35, h = 1.2, len = 1.3, pitch = 18, up = 0.1, fwd = 0.3,
		muzzle = { w = 0.85, h = 0.72, len = 1.3, v = -0.2, sink = 0.2, taper = { 0.72, { 1, 0.7 } } } },
	tail = { len = 0.55, thick = 0.36, angle = 25, at = 0.35, segments = 2, curve = -5, taper = 0.6 },
	add = {
		Body = {
			{ "box", { B.w + 0.08, Hh * 2, sLen }, { 0, cy, sz }, "white", rel = "body", taper = { 1, { k, 1 }, axis = "z" } },
		},
		Head = {
			-- short trunk: hangs down from the front of the flat-bottomed muzzle, thinning, dark nose at the tip
			{ "box", { 0.56, 0.42, 0.5 }, on = "muzzle", face = "bottom", uv = { 0, 0.7 }, sink = 0.12, color = "base", name = "trunk",
				taper = { 0.8, 0.85, axis = "-y" } },
			{ "box", { 0.4, 0.3, 0.12 }, on = "trunk", face = "bottom", uv = { 0, 0 }, sink = 0.05, color = "nose", mat = "smooth" },
			-- small eyes with a glint
			{ "box", { 0.22, 0.22, 0.1 }, on = "skull", face = "right", uv = { 0.35, 0.3 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.09, 0.09, 0.08 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- round upright ears with white rims
			{ "box", { 0.5, 0.3, 0.55 }, on = "skull", face = "top", uv = { 0.62, -0.6 }, sink = 0.08, color = "base", name = "ear", mirror = true,
				taper = { 0.85, 0.8, axis = "y" } },
			{ "box", { 0.5, 0.3, 0.1 }, on = "ear", face = "top", uv = { 0, 0 }, sink = 0.03, color = "white", mirror = true },
		},
		ShinF = nails({ -0.6, -0.2, 0.2, 0.6 }),
		ShinB = nails({ -0.5, 0, 0.5 }),
	},
}
