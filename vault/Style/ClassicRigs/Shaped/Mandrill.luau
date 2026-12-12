-- Mandrill (shaped, 2026-11-28 rollout): Animals/Mandrill.luau with the shaping pass. Biped template, normal walk.
-- Joints and ends: olive-brown body leaning well forward, shoulders much wider than the hips, lighter belly; legs in a
-- slight crouch (knee forward, ankle back), fitted shins, dark wedge feet with toes; long arms in two pieces (upper
-- arm forward, forearm straight down) reaching close to the ground, dark hands; short stub tail.
-- Reads as itself: the long dark muzzle with a bright red stripe down its top ending in a red nose tip, the
-- separate blue ridges on each cheek with dark grooves between, the golden beard and pale ear tufts, eyes deep
-- under a heavy brow, the blue-violet and red rump (no mane: unlike the Baboon).
-- Revision 2 (owner: "the arms are separated from the body"): arms attached at the shoulders.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {} }

-- muzzle: red stripe down the top, red nose tip with nostrils, mouth line
table.insert(add.Head, { "box", { 0.3, 1.65, 0.2 }, on = "muzzle", face = "top", uv = { 0, 0 }, sink = 0.08, color = "red", mat = "smooth", name = "stripe" })
table.insert(add.Head, { "box", { 0.5, 0.36, 0.16 }, on = "muzzle", face = "front", uv = { 0, 0.62 }, sink = 0.06, color = "red", mat = "smooth", name = "nose" })
for _, u in { -0.45, 0.45 } do
	table.insert(add.Head, { "box", { 0.15, 0.06, 0.06 }, on = "nose", face = "front", uv = { u, -0.62 }, color = "black", mat = "smooth" })
end
table.insert(add.Head, { "box", { 0.7, 0.09, 0.09 }, on = "muzzle", face = "front", uv = { 0, -0.55 }, sink = 0.04, color = "black", mat = "smooth" })
-- blue cheek ridges: three raised plates per side, the dark muzzle showing as grooves between them
local ridges = { { 0.6, 1.3, -0.08, "blue2" }, { 0.04, 1.5, 0, "blue" }, { -0.52, 1.35, -0.05, "blue2" } }
for _, r in ridges do
	table.insert(add.Head, { "box", { r[2], 0.2, 0.15 }, on = "muzzle", face = "right", uv = { r[3], r[1] }, sink = 0.08, color = r[4], mat = "smooth",
		mirror = true })
end
-- golden beard under the chin, narrowing to a point
table.insert(add.Head, { "box", { 1.66, 0.9, 0.6 }, on = "skull", face = "bottom", uv = { 0, 0.45 }, sink = 0.15, color = "beard", name = "beard", bevel = 0.08 })
table.insert(add.Head, { "box", { 1.1, 0.8, 0.5 }, on = "beard", face = "bottom", uv = { 0, 0.2 }, sink = 0.08, color = "beard", taper = { 0.5, 0.6, axis = "-y" } })

-- heavy jutting brow, eyes set deep beneath it
table.insert(add.Head, { "box", { 1.7, 0.32, 0.38 }, on = "skull", face = "front", uv = { 0, 0.74 }, sink = 0.05, color = "brow", name = "brow", bevel = 0.08 })
table.insert(add.Head, { "box", { 0.3, 0.26, 0.08 }, on = "skull", face = "front", uv = { 0.38, 0.42 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.14, 0.06 }, on = "eye", face = "front", uv = { -0.2, 0 }, color = "black", mat = "smooth", mirror = true })
-- pale ear tufts pointing up (each side written out), small crown tuft
for _, f in { "right", "left" } do
	table.insert(add.Head, { "box", { 0.42, 0.6, 0.18 }, on = "skull", face = f, uv = { -0.35, 0.35 }, sink = 0.05, color = "tuft", taper = { 0.4, 1, axis = "y" } })
end
table.insert(add.Head, { "box", { 0.6, 0.5, 0.45 }, on = "skull", face = "top", uv = { 0, -0.3 }, sink = 0.08, color = "base", taper = { 0.25, 0.35, axis = "y" } })

-- lighter belly; blue-violet rump pads edged red
table.insert(add.Body, { "box", { 1.5, 2.1, 0.14 }, on = "body", face = "front", uv = { 0, 0.05 }, sink = 0.07, color = "belly" })
for _, u in { -0.32, 0.32 } do
	table.insert(add.Body, { "box", { 0.72, 0.95, 0.16 }, on = "body", face = "bottom", uv = { u, 0.1 }, sink = 0.08, color = "rump", mat = "smooth", bevel = 0.05 })
end
table.insert(add.Body, { "box", { 1.5, 0.3, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.75 }, sink = 0.08, color = "red", mat = "smooth" })

-- dark toes and knuckles
for _, u in { -0.45, 0.45 } do
	table.insert(add.Shin, { "box", { 0.22, 0.14, 0.18 }, on = "foot", face = "front", uv = { u, -0.45 }, sink = 0.05, color = "dark", mat = "smooth" })
end
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Arm, { "box", { 0.2, 0.26, 0.14 }, on = "hand", face = "front", uv = { u, -0.4 }, sink = 0.05, color = "black", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Mandrill",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "5A4C2C", belly = "A8976A", dark = "2E2A20", muzzle = "26221E", red = "E82A22", blue = "3A66D0",
		blue2 = "5C94F0", beard = "E8B830", eye = "D89A30", black = "121210", rump = "6E5CC8", tuft = "DCD6C0", brow = "3A3222" },
	-- shoulder end wider than the hips, back bulging a little at the shoulders (belly side flat)
	body = { w = 2.0, h = 2.6, d = 1.95, lean = 50, hipAt = 0.2, taper = { 1.35, { 1, 1.15 } } },
	leg = { len = 1.8, thick = 0.8, depth = 0.88, out = 0.08, knee = true, kneeAt = 0.5, footLen = 1.2, footH = 0.32, foot = "dark",
		shape = { lean = -10, shinLean = -8, taper = 0.72, flare = 1.35, shinTaper = 0.8, shinFit = true, footTaper = { 0.85, { 1, 0.55 } } } },
	neck = { len = 0.8, w = 1.3, d = 1.3, angle = 50, rise = 0.25, taper = 0.88 },
	head = { w = 1.75, h = 1.6, len = 1.5, pitch = 10, fwd = 0.25, up = 0.15,
		muzzle = { w = 1.2, h = 1.0, len = 1.8, v = -0.4, sink = 0.15, color = "muzzle", taper = { 0.9, 1 } } },
	-- shoulders set high on the wide shoulder end (at 0.92) and sunk into the torso (sink 0.06): attached to the
	-- body, upper arm and hand still clear of the knees (a negative sink left them floating beside the body);
	-- upper arm 1.45 so the knuckles hang just above the ground (0.1-0.2) instead of touching it
	arm = { len = 1.45, thick = 0.72, depth = 0.78, at = 0.92, angle = 15, sink = 0.06, taper = 0.88,
		elbow = { len = 1.35, angle = 0, thick = 0.92, taper = 0.88 }, hand = { size = 0.82, color = "dark" } },
	tail = { len = 0.8, w = 0.35, t = 0.35, angle = 125, rise = 0.5, taper = 0.75 },
	add = add,
}
