-- Pronghorn (shaped, 2026-11-28 rollout): Animals/Pronghorn.luau with the shaping pass. Quadruped template.
-- Reads as itself by: short black horns standing straight up, hooking back at the tip, with a forward prong half
-- way up; two white bands across the throat; a big white rump patch wrapping onto the flanks and a white lower
-- flank; a black mask down the nose and black cheek patches. Deeper chest than the gazelles.
-- Joints and ends: front leg nearly straight, hind leg Z (haunch forward, hock back), small dark sloped hooves;
-- neck rising at a slant, tapering; head nose-down, muzzle narrowing to a black nose; short pointed ears;
-- very short white tail, raised.
local head = {
	{ "box", { 0.36, 0.22, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.06, color = "black", mat = "smooth" },
	-- black mask down the nose bridge (sunk deeper: the muzzle top slopes down toward the nose)
	{ "box", { 0.3, 0.14, 0.66 }, on = "muzzle", face = "top", uv = { 0, 0.1 }, sink = 0.1, color = "black" },
	{ "box", { 0.3, 0.34, 0.1 }, on = "skull", face = "front", uv = { 0.6, 0.4 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- black cheek patch below the eye, white lower jaw
	{ "box", { 0.34, 0.24, 0.12 }, on = "skull", face = "right", uv = { 0, -0.5 }, sink = 0.06, color = "black", mirror = true },
	{ "box", { 0.56, 0.46, 0.14 }, on = "muzzle", face = "bottom", uv = { 0, 0 }, sink = 0.07, color = "white" },
	-- short pointed ears, white inside
	{ "box", { 0.26, 0.34, 0.6 }, on = "skull", face = "right", uv = { -0.6, 0.55 }, sink = 0.1, rot = { 0, 0, 45 }, color = "base", name = "ear", mirror = true,
		taper = { 0.45, 0.4, axis = "x" } },
	{ "box", { 0.16, 0.2, 0.12 }, on = "ear", face = "front", uv = { 0, -0.1 }, sink = 0.07, color = "white", mirror = true },
	-- horns: an upright base, a forward prong tipped up a little, an upper piece, then a tip hooking back and in
	{ "box", { 0.28, 0.32, 0.6 }, on = "skull", face = "top", uv = { 0.45, -0.25 }, sink = 0.1, rot = { 4, 0, -6 }, color = "horn", mat = "smooth", name = "horn1", mirror = true,
		taper = { 0.8, 0.8, axis = "y" } },
	{ "box", { 0.16, 0.18, 0.34 }, on = "horn1", face = "front", uv = { 0, 0.35 }, sink = 0.04, rot = { 20, 0, 0 }, color = "horn", mat = "smooth", mirror = true,
		taper = { 0.4, 0.4, axis = "-z" } },
	{ "box", { 0.21, 0.24, 0.45 }, on = "horn1", face = "top", uv = { 0, 0 }, sink = 0.03, color = "horn", mat = "smooth", name = "horn2", mirror = true,
		taper = { 0.8, 0.8, axis = "y" } },
	{ "box", { 0.16, 0.18, 0.34 }, on = "horn2", face = "top", uv = { 0, -0.2 }, sink = 0.04, rot = { 55, 0, 10 }, color = "horn", mat = "smooth", mirror = true,
		taper = { 0.35, 0.35, axis = "y" } },
}

local neckLen, neckTaper = 1.85, 0.8
local function band(y, w, d) -- a white band wrapped round the tapered neck at height y (neck's own axis)
	local s = 1 - (1 - neckTaper) * (y / neckLen + 0.5)
	return { "box", { w * s + 0.08, 0.2, d * s + 0.08 }, { 0, y, 0 }, "white", rel = "neck" }
end

return {
	archetype = "Quadruped",
	name = "Pronghorn",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "C8843E", white = "FFFFFF", black = "141010", horn = "1A1414", hoof = "1E1814" },
	body = { len = 3.4, w = 1.6, h = 1.6, chest = true, tuck = 0.82 },
	leg = { len = 2.3, thick = 0.5, depth = 0.55, hoofH = 0.3, knee = true, kneeAt = 0.55, out = 0.08, inset = 0.3,
		shape = { taper = 0.52, flare = 1.45, shoulder = 0.45, lean = -3, shinLean = 2, shinTaper = 0.75, hoofSlope = 0.65 },
		hind = { thick = 1.1, depth = 1.08, lean = 13, hock = 17 } },
	neck = { len = neckLen, w = 0.85, d = 0.95, angle = 26, at = 0.3, inset = 0.03, taper = neckTaper },
	head = { w = 1.05, h = 1.0, len = 1.25, pitch = 18, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.75, h = 0.6, len = 0.62, v = -0.22, sink = 0.3, taper = { 0.8, { 1, 0.8 } } } },
	tail = { len = 0.5, thick = 0.32, angle = 115, at = 0.3, segments = 2, curve = 12, taper = 0.75, color = "white" },
	add = {
		Body = {
			{ "box", { 1.0, 1.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.07, color = "white" },
			-- big white rump patch on the back face, wrapping onto the rear flanks
			{ "box", { 1.3, 1.05, 0.14 }, on = "body", face = "back", uv = { 0, 0.12 }, sink = 0.07, color = "white" },
			{ "box", { 0.7, 0.85, 0.14 }, on = "body", face = "right", uv = { -0.72, 0.05 }, sink = 0.07, color = "white", mirror = true },
			-- white lower flank, forward of the rising belly
			{ "box", { 1.6, 0.34, 0.14 }, on = "body", face = "right", uv = { 0.25, -0.55 }, sink = 0.07, color = "white", mirror = true },
		},
		Neck = {
			band(0.35, 0.85, 0.95),
			band(-0.2, 0.85, 0.95),
		},
		Head = head,
	},
}
