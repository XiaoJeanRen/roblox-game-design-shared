-- CrocodileShaped (shape test, 2026-11-27): built against Attachments/style-ref/classic-animal-ref-14 (reference
-- game crocodile). Original: Animals/Crocodile.luau. Quadruped template. What the reference does: legs that stand
-- out sideways (thigh out and down to an elbow, short lower leg, clawed foot); a long snout that narrows and
-- slopes to the nose with a pale lower jaw and a row of pointed teeth; eye and nostril bumps; rows of raised
-- scutes down the back; a long tail in pieces thinning to the tip, with two rows of spikes; a pale belly edge.
local add = { Body = {}, Head = {}, Tail = {}, ShinF = {}, ShinB = {} }

-- back: three rows of raised scutes
for row = 0, 6 do
	local v = 0.82 - row * 0.27
	for _, u in { -0.55, 0, 0.55 } do
		table.insert(add.Body, { "box", { 0.52, 0.5, 0.2 }, on = "body", face = "top", uv = { u, v }, sink = 0.06, color = (u == 0) and "scute" or "base" })
	end
end
-- pale belly edge along both sides
table.insert(add.Body, { "box", { 5.5, 0.34, 0.14 }, on = "body", face = "right", uv = { 0, -0.85 }, sink = 0.07, color = "belly", mirror = true })

-- head: pale lower jaw under the snout, teeth, eye bumps, nostril bumps
table.insert(add.Head, { "box", { 1.5, 2.7, 0.3 }, on = "muzzle", face = "bottom", uv = { 0, -0.1 }, sink = 0.1, color = "belly", name = "jaw" })
for i, u in { 0.8, 0.5, 0.2, -0.1, -0.4, -0.7 } do
	local big = (i % 2 == 1)
	table.insert(add.Head, { "box", { 0.22, big and 0.42 or 0.3, 0.3 }, on = "muzzle", face = "right", uv = { u, -0.8 }, sink = 0.2, color = "white", mat = "smooth",
		taper = { 0.2, 0.3, axis = "-y" }, mirror = true })
end
table.insert(add.Head, { "box", { 0.6, 0.75, 0.45 }, on = "skull", face = "top", uv = { 0.62, 0.15 }, sink = 0.08, color = "base", name = "brow", mirror = true })
table.insert(add.Head, { "box", { 0.42, 0.26, 0.08 }, on = "brow", face = "right", uv = { 0.1, 0 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.2, 0.06 }, on = "eye", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.32, 0.36, 0.2 }, on = "muzzle", face = "top", uv = { 0.3, 0.8 }, sink = 0.2, color = "scute", name = "nostril", mirror = true })

-- tail: two rows of spikes on the upper side of every piece (a tail box's "back" face is its upper side)
for i, name in { "tail", "tail2", "tail3", "tail4" } do
	local s = 0.46 - i * 0.06
	for _, v in { 0.45, -0.35 } do
		table.insert(add.Tail, { "box", { s, s * 1.2, s * 1.3 }, on = name, face = "back", uv = { 0.55, v }, sink = 0.1, color = "scute", taper = { 0.25, 0.25, axis = "z" }, mirror = true })
	end
end

-- clawed feet: three pointed claws on every foot
for _, bone in { "ShinF", "ShinB" } do
	for _, u in { -0.65, 0, 0.65 } do
		table.insert(add[bone], { "box", { 0.18, 0.2, 0.44 }, on = "hoof", face = "front", uv = { u, -0.3 }, sink = 0.12, color = "claw", mat = "smooth",
			taper = { 0.3, { 1, 0.3 }, axis = "-z" } })
	end
end

return {
	archetype = "Quadruped",
	name = "CrocodileShaped",
	scale = 0.88,
	bevel = 0.12,
	palette = { base = "2C5230", scute = "47703F", belly = "E4E2CF", black = "121212", white = "FFFFFF", eye = "E8D020", claw = "1A1420", hoof = "264A2A" },
	body = { len = 6.0, w = 2.6, h = 1.3 },
	leg = { len = 0.7, thick = 0.8, depth = 0.85, hoofH = 0.32, knee = true, kneeAt = 0.75, out = 0.3, inset = 0.5,
		shape = { taper = 0.75, flare = 1.25, shoulder = 0.5, splay = 42, shinTaper = 1.15, hoofSlope = 0.6 },
		hind = { thick = 1.15, depth = 1.2, lean = 0, hock = 0 } },
	neck = { len = 1.1, w = 2.3, d = 1.15, angle = 88, at = -0.02, taper = 0.95 },
	head = { w = 2.2, h = 1.15, len = 1.6, pitch = 0, up = 0, fwd = 0.45,
		muzzle = { w = 1.8, h = 0.8, len = 3.0, v = -0.25, sink = 0.1, taper = { 0.8, { 1, 0.7 } } } },
	tail = { len = 5.6, thick = 1.25, angle = 96, at = -0.05, segments = 4, curve = 3, taper = 0.22 },
	add = add,
}
