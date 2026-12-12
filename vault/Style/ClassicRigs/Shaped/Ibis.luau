-- Ibis (shaped, 2026-11-28 rollout): Animals/Ibis.luau with the shaping pass. Biped template.
-- Reads as itself by: a long thin bill curving strongly DOWN (a five-link chain, each link turned further down,
-- darkening to the tip); all-scarlet plumage with black wing tips; a compact body on medium pink-red legs; a
-- gently curved neck and small head (no plume, no spoon).
-- Joints and ends: medium stick legs, thigh leaning with the joint pointing BACK (the ankle), joint knob, shank
-- angled forward, slim toes; wings narrowing to black tips; short tapering tail.
local add = { Head = {}, Shin = {}, Arm = {} }

local ARM_T, ARM_K = 0.3, 0.8
local function armSink(v) return 0.07 + ARM_T * (1 - ARM_K) / 2 * (1 - v) / 2 end

-- down-curved bill: each link hangs off the front of the one before and turns further down (rel coordinates)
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
chain(add.Head, { "box", { 0.3, 0.28, 0.55 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.9, 0.9, axis = "-z" } }, {
	{ 0.27, 0.25, 0.55, -12, taper = 0.9 },
	{ 0.24, 0.22, 0.55, -15, taper = 0.88 },
	{ 0.21, 0.19, 0.5, -18, taper = 0.85, color = "tip" },
	{ 0.18, 0.16, 0.5, -20, taper = 0.5, color = "tip" },
}, "bill")

-- eyes: dark with a glint, on a bare pink face patch
table.insert(add.Head, { "box", { 0.5, 0.42, 0.16 }, on = "skull", face = "right", uv = { 0.3, 0.0 }, sink = 0.06, color = "face", name = "face", mirror = true })
table.insert(add.Head, { "box", { 0.22, 0.22, 0.1 }, on = "face", face = "right", uv = { 0, 0.15 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "right", uv = { 0.35, 0.35 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- black wing tips (wrap box round the lower wing end, inside the tapered end)
table.insert(add.Arm, { "box", { 0.32, 0.55, 1.12 }, { 0, -0.75, 0 }, "black", rel = "arm" })
table.insert(add.Arm, { "box", { 0.9, 0.3, 0.12 }, on = "arm", face = "right", uv = { 0, -0.3 }, sink = armSink(-0.3), color = "deep" })

-- joint knob at the top of the shank, slim toes (three forward, one back)
table.insert(add.Shin, { "box", { 0.34, 0.3, 0.26 }, on = "shin", face = "back", uv = { 0, 0.9 }, sink = 0.17, color = "legs" })
for _, c in { { -0.6, 0.34 }, { 0, 0.4 }, { 0.6, 0.34 } } do
	table.insert(add.Shin, { "box", { 0.12, 0.1, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.06, color = "legs", mat = "smooth",
		taper = { 0.45, { 1, 0.5 }, axis = "-z" } })
end
table.insert(add.Shin, { "box", { 0.11, 0.1, 0.24 }, on = "foot", face = "back", uv = { 0, -0.2 }, sink = 0.06, color = "legs", mat = "smooth",
	taper = { 0.45, { 1, 0.5 }, axis = "z" } })

return {
	archetype = "Biped",
	name = "Ibis",
	scale = 0.7,
	bevel = 0.12,
	palette = { base = "E8301E", deep = "C82418", bill = "B8443A", tip = "3A2A26", black = "121214", white = "FFFFFF", legs = "E0646A",
		face = "F07A6E" },
	body = { w = 1.5, h = 2.5, d = 1.45, lean = 66, hipAt = 0.3, taper = { 0.85, { 1, 0.8 } } },
	leg = { len = 3.0, thick = 0.3, depth = 0.32, x = 0.44, knee = true, kneeAt = 0.5, shin = 0.85, footLen = 0.9, footH = 0.2, color = "legs",
		shape = { lean = 9, shinLean = 7, taper = 0.85, flare = 1.15, shinTaper = 0.85, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 2.0, w = 0.58, d = 0.6, angle = 30, rise = 0.3, taper = 0.78, angles = { 38, 18, 4 } },
	head = { w = 0.8, h = 0.75, len = 0.9, pitch = 10, fwd = 0.25, up = 0.05 },
	arm = { len = 2.0, thick = ARM_T, depth = 1.25, at = 0.75, angle = -66, taper = ARM_K },
	tail = { len = 0.7, w = 0.9, t = 0.3, angle = 110, rise = 0.4, taper = 0.7 },
	add = add,
}
