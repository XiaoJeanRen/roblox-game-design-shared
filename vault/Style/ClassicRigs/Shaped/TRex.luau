-- TRex (shaped pilot, 2026-11-27): Animals/TRex.luau with the shaping pass. Biped template.
-- Species notes: leaning body, narrower at the shoulders; huge tapered thigh plate with the knee back, shin angled
-- forward and thinning to the ankle (fitted, no step), long foot as a wedge with three pointed claws; tiny two-piece
-- arms bent at the elbow ending in two claws; big head with a snout narrowing and sloping to the nose, a jaw bone,
-- pointed teeth; thick tail in two pieces thinning to a point; dark back spikes.
local add = { Body = {}, Head = {}, Tail = {}, Tail2 = {}, Shin = {}, Arm = {} }
table.insert(add.Body, { "box", { 1.8, 3.6, 0.14 }, on = "body", face = "front", uv = { 0, 0 }, sink = 0.07, color = "belly" })
-- back spikes: the back face slopes in toward the shoulders (body taper), so each one sinks a little deeper there
for _, v in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(add.Body, { "box", { 0.4, 0.9, 0.9 }, on = "body", face = "back", uv = { 0, v }, sink = 0.45 + 0.35 * (v + 1) / 2, rot = { 45, 0, 0 }, color = "dark" })
end
-- tail spikes: the tail thins toward its tip (v = -1), sink follows
for _, v in { -0.4, 0.3 } do
	table.insert(add.Tail, { "box", { 0.36, 0.8, 0.8 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.4 + 0.32 * (1 - v) / 2, rot = { 45, 0, 0 }, color = "dark" })
end
table.insert(add.Tail2, { "box", { 0.3, 0.7, 0.7 }, on = "tail2", face = "back", uv = { 0, 0.2 }, sink = 0.35 + 0.15, rot = { 45, 0, 0 }, color = "dark" })
-- eyes, brow, nostrils, pointed upper teeth
table.insert(add.Head, { "box", { 0.42, 0.42, 0.08 }, on = "skull", face = "right", uv = { 0.3, 0.4 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.16, 0.3, 0.06 }, on = "eye", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.9, 0.3 }, on = "skull", face = "top", uv = { 0.7, 0.35 }, sink = 0.1, color = "dark", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.08 }, on = "muzzle", face = "front", uv = { 0.5, 0.4 }, color = "dark", mat = "smooth", mirror = true })
for _, v in { 0.75, 0.25, -0.25 } do
	table.insert(add.Head, { "box", { 0.2, 0.22, 0.36 }, on = "muzzle", face = "bottom", uv = { 0.68, v }, sink = 0.08, color = "white", mat = "smooth", mirror = true,
		taper = { 0.3, 0.3, axis = "-y" } })
end
-- three pointed claws on every foot, the middle one longest
for _, c in { { -0.6, 0.45 }, { 0, 0.6 }, { 0.6, 0.45 } } do
	table.insert(add.Shin, { "box", { 0.26, 0.26, c[2] }, on = "foot", face = "front", uv = { c[1], -0.4 }, sink = 0.1, color = "claw", mat = "smooth",
		taper = { 0.35, { 1, 0.3 }, axis = "-z" } })
end

return {
	archetype = "Biped",
	name = "TRex",
	scale = 0.88, -- library copy: fits a 16-stud cell
	bevel = 0.12,
	palette = { base = "5DA545", dark = "3A7A2C", belly = "DCE9A9", eye = "F5D33B", black = "14161C", white = "FBFBF4", claw = "2E3A22" },
	body = { w = 2.4, h = 4.8, d = 2.8, lean = 68, hipAt = 0.42, taper = { 0.78, { 1, 0.75 } } },
	leg = { len = 3.6, thick = 1.15, depth = 1.6, out = 0.25, knee = true, kneeAt = 0.5, shin = 0.7, footLen = 2.2, footH = 0.55, foot = "dark",
		shape = { lean = 16, shinLean = 12, taper = 0.5, flare = 1.6, shinTaper = 0.7, shinFit = true, footTaper = { 0.75, { 1, 0.45 } } } },
	neck = { len = 2.2, w = 1.9, d = 2.2, angle = 40, rise = 0.2, taper = 0.85 },
	head = { w = 2.1, h = 2.0, len = 2.6, pitch = 8, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.8, h = 1.3, len = 1.8, v = 0.2, sink = 0.3, taper = { 0.85, { 1, 0.75 } } },
		jaw = { w = 1.7, h = 0.6, len = 3.2, fwd = 0.35 } },
	arm = { len = 1.15, thick = 0.45, at = 0.82, angle = 25, sink = 0.15, taper = 0.85, elbow = { len = 0.85, angle = 75, thick = 0.85, taper = 0.8 },
		hand = { size = 0.36, color = "claw" } },
	tail = { len = 3.4, w = 1.7, t = 1.8, angle = 78, taper = 0.65, seg2 = { len = 3.0, w = 1.1, t = 1.15, angle = 86, taper = 0.3 } },
	add = add,
}
