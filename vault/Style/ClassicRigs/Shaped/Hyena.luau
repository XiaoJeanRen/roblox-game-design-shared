-- Hyena (shaped, 2026-11-28 rollout): Animals/Hyena.luau with the shaping pass. Quadruped template.
-- Species notes: front legs long and sturdy with a slight brace; hind legs strongly bent and crouched (thigh far
-- forward, hock back), so the rump sits low behind a tall shoulder hump; heavy dark paws; thick neck
-- carried forward-down, broad head with a blunt dark muzzle and black nose; big ROUND ears; short tail ending in a
-- bushy dark tuft.
-- Reads as itself by: the sloping back (low broad shoulder hump blending into a thick neck, lower rump), solid
-- dark spots, round ears, one low dark mane mass from the nape along the hump, dark paws with toe grooves and small
-- dark claws, one dark tail tuft (aardwolf: stripes, pointed ears, slim; jackal: saddle, no hump).
-- 2026-11-28 fix: the old hump was a tall narrow tower with spikes. 2026-11-28 end pass: mane, paws, tuft redone.
-- (top face size = { width, forward depth, thickness }; v positive = forward)
local body = {
	-- low broad shoulder hump: two stacked wide tapered layers over the front, plus a thin layer behind them,
	-- so the back slopes smoothly from the shoulders down to the lower rump
	{ "box", { 1.6, 2.0, 0.42 }, on = "body", face = "top", uv = { 0, 0.42 }, sink = 0.12, color = "base", name = "hump", bevel = 0.12,
		taper = { 0.88, 0.7, axis = "y" } },
	{ "box", { 1.3, 1.2, 0.22 }, on = "hump", face = "top", uv = { 0, 0.2 }, sink = 0.1, color = "base", name = "hump2", bevel = 0.1,
		taper = { 0.82, 0.6, axis = "y" } },
	{ "box", { 1.56, 1.3, 0.26 }, on = "body", face = "top", uv = { 0, -0.12 }, sink = 0.12, color = "base", bevel = 0.1,
		taper = { 0.9, 0.55, axis = "y" } },
	-- paler belly on the front part of the underside
	{ "box", { 1.1, 1.6, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.45 }, sink = 0.07, color = "belly" },
	-- mane (end pass): ONE low crest mass along the hump, high at the shoulders, running out low toward the rump;
	-- it meets the neck mane at the front (was three small flat pieces)
	{ "box", { 0.58, 1.7, 0.44 }, on = "hump", face = "top", uv = { 0, -0.05 }, sink = 0.1, color = "mane", bevel = 0.08,
		taper = { 0.6, { 1, 0.35 }, axis = "z" } },
}
-- solid dark spots on the sides (lowest row kept forward of the rising belly)
for _, uv in { { -0.6, 0.35 }, { -0.15, 0.45 }, { 0.3, 0.3 }, { 0.75, 0.35 }, { -0.4, -0.1 }, { 0.1, -0.15 }, { 0.55, -0.2 }, { 0.35, -0.55 } } do
	table.insert(body, { "box", { 0.3, 0.3, 0.14 }, on = "body", face = "right", uv = uv, sink = 0.07, color = "dark", mirror = true })
end
-- spots on the thigh sides (flat faces), a bit bigger than before (no add-on under about one stud)
local legs = {
	{ "box", { 0.26, 0.26, 0.12 }, on = "leg", face = "right", uv = { 0.1, 0.3 }, sink = 0.05, color = "dark" },
	{ "box", { 0.26, 0.26, 0.12 }, on = "leg", face = "left", uv = { -0.1, 0.0 }, sink = 0.05, color = "dark" },
}
-- paws (end pass): the dark paw block (flatter, rounder front via hoofH / hoofSlope) is split into three toes by
-- two dark groove lines that follow its sloped front; a small near-black hooked claw grows out of the bottom of
-- every toe. rel = "hoof": hoof local frame (front = -z); W, H, D = hoof size, r = how far the top front is set back.
local H, D, slope = 0.32, 0.77, 0.75
local r = (1 - slope) * D / 2
local function zf(y) return -D / 2 + r * (y + H / 2) / H end -- front surface at local height y
local ang = math.deg(math.atan(r / H))
local paws = {}
for _, gx in { -0.12, 0.12 } do
	table.insert(paws, { "box", { 0.06, 0.24, 0.1 }, { gx, -0.02, zf(-0.02) + 0.02 }, "black", rel = "hoof", rot = { ang, 0, 0 } })
end
for _, cx in { -0.235, 0, 0.235 } do
	table.insert(paws, { "box", { 0.1, 0.09, 0.18 }, { cx, -0.08, zf(-0.08) - 0.01 }, "black", rel = "hoof", rot = { -15, 0, 0 }, mat = "smooth",
		taper = { 0.35, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Quadruped",
	name = "Hyena",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "A07A42", belly = "C6A26C", dark = "2A2018", mane = "3E2E1E", black = "100C08", white = "FFFFFF", ear = "3A2C20", hoof = "4A3826" },
	body = { len = 3.6, w = 1.7, h = 1.4, tuck = 0.68 },
	leg = { len = 1.9, thick = 0.66, depth = 0.72, hoofH = H, knee = true, kneeAt = 0.5, out = 0.12, inset = 0.35,
		shape = { taper = 0.58, flare = 1.42, shoulder = 0.48, lean = -5, shinLean = 3, shinTaper = 0.85, hoofSlope = slope },
		hind = { thick = 1.0, depth = 1.05, lean = 20, hock = 21 } },
	neck = { len = 1.15, w = 1.2, d = 1.3, angle = 62, at = 0.32, inset = 0.04, taper = 0.9 },
	head = { w = 1.5, h = 1.3, len = 1.35, pitch = 14, up = 0.15, fwd = 0.3,
		muzzle = { w = 0.95, h = 0.78, len = 0.8, v = -0.3, sink = 0.28, color = "dark", taper = { 0.85, { 1, 0.8 } } } },
	tail = { len = 1.1, thick = 0.32, angle = 22, at = 0.3, segments = 2, curve = 0, taper = 0.8 },
	add = {
		Body = body,
		Neck = {
			-- mane (end pass): one chunky slab along the back of the neck from the nape into the hump, narrower and
			-- thinner toward the head (inner face stays flat on the neck)
			{ "box", { 0.52, 1.5, 0.36 }, { 0, 0, 0.6975 }, "mane", rel = "neck", bevel = 0.08, taper = { 0.75, { 1, 0.55 }, axis = "y" } },
			{ "box", { 0.12, 0.3, 0.3 }, { 0.58, -0.1, 0 }, "dark", rel = "neck" },
			{ "box", { 0.12, 0.3, 0.3 }, { -0.58, -0.1, 0 }, "dark", rel = "neck" },
		},
		Head = {
			{ "box", { 0.42, 0.28, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.06, color = "black", mat = "smooth" },
			{ "box", { 0.34, 0.32, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.42 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.11, 0.11, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.0, color = "white", mat = "smooth", mirror = true },
			-- big round ears, dark inside (bevelled so the corners read round)
			{ "box", { 0.62, 0.22, 0.52 }, on = "skull", face = "top", uv = { 0.55, -0.35 }, sink = 0.1, color = "base", name = "ear", mirror = true,
				bevel = 0.1, taper = { 0.78, 1, axis = "y" } },
			{ "box", { 0.36, 0.3, 0.08 }, on = "ear", face = "front", uv = { 0, -0.05 }, sink = 0.02, color = "ear", mirror = true },
		},
		LegF = legs,
		LegB = legs,
		ShinF = paws,
		ShinB = paws,
		-- tail tuft (end pass): one dark mass tapering to the tip, replacing the template's straight block
		Tail = { { "box", { 0.58, 0.85, 0.58 }, { 0, -0.3, 0 }, "dark", rel = "tail2", bevel = 0.08, taper = { 0.5, 0.5, axis = "-y" } } },
	},
}
