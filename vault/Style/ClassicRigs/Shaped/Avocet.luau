-- Avocet (shaped, 2026-11-28 rollout): Animals/Avocet.luau with the shaping pass. Biped template.
-- Reads as itself by: a very thin long black bill that curves UP (a three-link chain, each link turned further up);
-- pied plumage, white with a black cap and nape, a black bar down the back and black stripes on the folded wings;
-- a small slim body on very long blue-grey legs.
-- Joints and ends: long stick legs, thigh leaning with the joint pointing BACK (the ankle), a small joint knob,
-- shank angled forward, short half-webbed toes; slim tapering neck; wings narrowing to black tips; short white tail.
-- Changed from the library: legs now have the bird ankle joint (the old file had straight legs); body made longer
-- than deep (the old one was deeper than long); folded wings added to carry the black wing stripes.
local add = { Head = {}, Neck = {}, Body = {}, Shin = {}, Arm = {} }

local ARM_T, ARM_K = 0.24, 0.75
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end
local BODY_D, BODY_K = 1.4, 0.8
local function backSink(v) return 0.07 + (1 - BODY_K) * BODY_D / 2 * (v + 1) / 2 end

-- upturned bill: each link hangs off the front of the one before and turns further up (rel coordinates)
local function chain(list, first, links, color)
	table.insert(list, first)
	local prev, plen = first.name, first[2][3]
	for i, b in links do
		local a, L = b[4], b[3]
		local nm = first.name .. i
		table.insert(list, { "box", { b[1], b[2], L }, { 0, math.sin(math.rad(a)) * (L / 2 - 0.04), -plen / 2 - math.cos(math.rad(a)) * (L / 2 - 0.04) },
			b.color or color, rel = prev, rot = { a, 0, 0 }, mat = "smooth", name = nm, taper = b.taper and { b.taper, b.taper, axis = "-z" } or nil })
		prev, plen = nm, L
	end
end
chain(add.Head, { "box", { 0.15, 0.13, 0.7 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "black", mat = "smooth", name = "bill",
	taper = { 0.85, 0.85, axis = "-z" } }, {
	{ 0.13, 0.11, 0.65, 14, taper = 0.8 },
	{ 0.1, 0.09, 0.6, 22, taper = 0.4 },
}, "black")

-- black cap and nape, eyes
table.insert(add.Head, { "box", { 0.8, 0.8, 0.14 }, on = "skull", face = "top", uv = { 0, -0.05 }, sink = 0.07, color = "black" })
table.insert(add.Head, { "box", { 0.8, 0.5, 0.14 }, on = "skull", face = "back", uv = { 0, 0.3 }, sink = 0.07, color = "black" })
table.insert(add.Head, { "box", { 0.22, 0.22, 0.1 }, on = "skull", face = "right", uv = { 0.3, 0.05 }, sink = 0.04, color = "eye", mat = "smooth", mirror = true })
table.insert(add.Neck, { "box", { 0.4, 0.7, 0.12 }, on = "neck", face = "back", uv = { 0, 0.35 }, sink = 0.08, color = "black" })

-- black bar down the back
table.insert(add.Body, { "box", { 0.5, 1.8, 0.14 }, on = "body", face = "back", uv = { 0, 0.05 }, sink = backSink(0.05), color = "black" })

-- folded wings: black scapular stripe high, black tip at the end
table.insert(add.Arm, { "box", { 0.7, 0.35, 0.12 }, on = "arm", face = "right", uv = { 0.1, 0.4 }, sink = armSink(0.4), color = "black" })
table.insert(add.Arm, { "box", { 0.85, 0.6, 0.12 }, on = "arm", face = "right", uv = { 0, -0.7 }, sink = armSink(-0.7), color = "black" })

-- small joint knob at the top of the shank
table.insert(add.Shin, { "box", { 0.26, 0.24, 0.2 }, on = "shin", face = "back", uv = { 0, 0.9 }, sink = 0.13, color = "legs" })
-- short half-webbed toes
for _, c in { { -0.6, 0.26 }, { 0, 0.32 }, { 0.6, 0.26 } } do
	table.insert(add.Shin, { "box", { 0.12, 0.09, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.05, color = "foot", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "Avocet",
	scale = 0.55,
	bevel = 0.12,
	palette = { base = "F2F2EE", black = "121214", eye = "6A2A20", head = "F2F2EE", legs = "56708C", foot = "48607A" },
	body = { w = 1.4, h = 2.6, d = BODY_D, lean = 76, hipAt = 0.35, taper = { 0.85, { 1, BODY_K } } },
	leg = { len = 3.9, thick = 0.26, depth = 0.28, x = 0.38, knee = true, kneeAt = 0.5, shin = 0.85, footLen = 0.7, footH = 0.16, color = "legs", foot = "foot",
		shape = { lean = 9, shinLean = 7, taper = 0.85, flare = 1.15, shinTaper = 0.85, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 2.0, w = 0.56, d = 0.58, angle = 20, rise = 0.3, taper = 0.78, angles = { 32, 8 } },
	head = { w = 0.9, h = 0.85, len = 0.95, fwd = 0.3, up = 0.15, color = "head" },
	arm = { len = 2.2, thick = ARM_T, depth = 1.1, at = 0.75, angle = -72, taper = ARM_K },
	tail = { len = 0.8, w = 0.8, t = 0.22, angle = 105, rise = 0.4, taper = 0.7 },
	add = add,
}
