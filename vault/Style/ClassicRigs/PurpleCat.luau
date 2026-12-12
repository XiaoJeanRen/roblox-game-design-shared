-- PurpleCat (v3, 2026-11-26): Quadruped template, from classic-animal-ref-08 (the giant purple cat, front view only).
-- Seen in the reference: head about 16 studs wide with a sloped (hipped) top, tall ears with pink inners and dark
-- tips, slanted black brows over glowing cyan two-pane eyes, wide white muzzle with a pink upside-down triangle
-- nose, white spiky cheek fluff, purple legs with a gold ankle band + cyan gem and white clawed paws.
-- Assumed (hidden or cropped in the reference): body size and colour, hind legs same as front, neck, tail, ear
-- height above the crop, everything on the back.
local W, H, L = 3.6, 2.7, 3.0 -- skull box; feature positions below are worked out from these
local CAP = 1.3 -- height of the sloped top above the skull box

local head = {
	-- sloped top: flat crown, front slope, side slopes, two front corner pieces (a hipped roof)
	{ "box", { 1.8, 1.94, CAP }, on = "skull", face = "top", uv = { 0, -0.313 }, sink = 0.02, color = "base", name = "crown" },
	{ "wedge", { 1.8, 1.0, CAP }, on = "skull", face = "top", uv = { 0, 0.667 }, sink = 0.02, color = "base" },
	{ "wedge", { 1.94, 0.9, CAP }, on = "skull", face = "top", uv = { 0.75, -0.313 }, sink = 0.02, spin = -90, color = "base", mirror = true },
	{ "corner", { 0.9, 1.0, CAP }, on = "skull", face = "top", uv = { 0.75, 0.667 }, sink = 0.02, spin = 180, color = "base" },
	{ "corner", { 1.0, 0.9, CAP }, on = "skull", face = "top", uv = { -0.75, 0.667 }, sink = 0.02, spin = -90, color = "base" },
	-- ears: two wedges back to back make a tall triangle; pink inner triangle in front, dark tip on top
	{ "wedge", { 0.7, 0.65, 3.2 }, on = "skull", face = "top", uv = { 0.819, -0.133 }, sink = 0.02, spin = -90, color = "base", mirror = true },
	{ "wedge", { 0.7, 0.65, 3.2 }, on = "skull", face = "top", uv = { 0.458, -0.133 }, sink = 0.02, spin = 90, color = "base", mirror = true },
	{ "wedge", { 0.12, 0.42, 2.1 }, on = "skull", face = "top", uv = { 0.756, 0.113 }, sink = -0.85, spin = -90, color = "pink", mirror = true },
	{ "wedge", { 0.12, 0.42, 2.1 }, on = "skull", face = "top", uv = { 0.522, 0.113 }, sink = -0.85, spin = 90, color = "pink", mirror = true },
	{ "wedge", { 0.78, 0.21, 0.9 }, on = "skull", face = "top", uv = { 0.697, -0.133 }, sink = -2.35, spin = -90, color = "navy", mirror = true },
	{ "wedge", { 0.78, 0.21, 0.9 }, on = "skull", face = "top", uv = { 0.581, -0.133 }, sink = -2.35, spin = 90, color = "navy", mirror = true },
	-- eyes: black socket, two neon panes (inner short, outer tall), slanted brow on top
	{ "box", { 1.3, 0.9, 0.1 }, on = "skull", face = "front", uv = { 0.622, 0.222 }, color = "black", mat = "smooth", name = "socket", mirror = true },
	{ "box", { 0.52, 0.42, 0.08 }, on = "socket", face = "front", uv = { -0.446, -0.378 }, color = "cyan", mat = "neon", mirror = true },
	{ "box", { 0.55, 0.6, 0.08 }, on = "socket", face = "front", uv = { 0.462, -0.178 }, color = "glow", mat = "neon", mirror = true },
	{ "box", { 1.7, 0.36, 0.45 }, on = "skull", face = "front", uv = { 0.611, 0.528 }, spin = 20, color = "black", mat = "smooth", mirror = true },
	-- nose: upside-down triangle (two wedges) at the top centre of the muzzle; studded like the reference
	{ "wedge", { 0.16, 0.45, 0.35 }, on = "muzzle", face = "front", uv = { 0.184, 0.609 }, sink = 0.155, rot = { 0, -90, 180 }, color = "pink", mirror = true },
	-- cheek fluff: a white slab on each side of the lower face
	{ "box", { 1.5, 1.2, 0.75 }, on = "skull", face = "right", uv = { -0.05, -0.5 }, sink = 0.1, color = "white", name = "cheek", mirror = true },
}
-- saw-tooth fur: thin boxes turned 45 degrees and sunk halfway, so half of each pokes out as a triangle
for _, uv in { { 0.45, 0.55 }, { -0.35, 0.05 }, { 0.3, -0.55 } } do
	table.insert(head, { "box", { 0.3, 0.85, 0.85 }, on = "cheek", face = "right", uv = uv, sink = 0.425, rot = { 0, 0, 45 }, color = "white", mirror = true })
end
for _, v in { 0.5, -0.45 } do
	table.insert(head, { "box", { 0.75, 0.3, 0.75 }, on = "cheek", face = "bottom", uv = { 0.15, v }, sink = 0.375, rot = { 0, 0, 45 }, color = "white", mirror = true })
end
for _, u in { -0.62, 0, 0.62 } do
	table.insert(head, { "box", { 0.5, 0.3, 0.5 }, on = "muzzle", face = "bottom", uv = { u, 0.5 }, sink = 0.25, rot = { 0, 0, 45 }, color = "white" })
end

-- paw: wider block in front of the foot, three toes, a claw on each toe; cyan gem on the gold band
local function paw()
	local list = {
		{ "box", { 1.65, 0.56, 0.9 }, on = "hoof", face = "front", uv = { 0, 0.033 }, sink = 0.5, color = "white", name = "paw" },
		{ "box", { 0.3, 0.3, 0.14 }, on = "leg", face = "front", uv = { 0, -0.85 }, sink = -0.02, color = "cyan", mat = "neon" },
	}
	for i, u in { -0.68, 0, 0.68 } do
		table.insert(list, { "box", { 0.4, 0.4, 0.3 }, on = "paw", face = "front", uv = { u, -0.3 }, sink = 0.06, color = "white", name = "toe" .. i })
		table.insert(list, { "box", { 0.16, 0.26, 0.26 }, on = "toe" .. i, face = "front", uv = { 0, -0.2 }, sink = 0.13, rot = { 45, 0, 0 }, color = "claw", mat = "smooth" })
	end
	return list
end

return {
	archetype = "Quadruped",
	name = "PurpleCat",
	scale = 4.4, -- head 3.6 wide -> about 16 studs, the stud count across the head in the reference
	palette = {
		base = "6349DC", pink = "F2B4DA", white = "F2F4FB", gold = "F0BC2E", black = "15122B", navy = "1C1A40",
		cyan = "1FD8EE", glow = "8CF6FF", claw = "E4E8F2",
	},
	body = { len = 4.0, w = 3.2, h = 2.5 },
	leg = { len = 3.1, thick = 1.25, depth = 1.3, hoofH = 0.6, hoof = "white", sock = { h = 0.35, color = "gold" } },
	neck = { len = 1.3, w = 2.4, d = 2.2, angle = 75, at = 0.1 },
	head = { w = W, h = H, len = L, pitch = 0, up = 0.05, fwd = 0.15,
		muzzle = { w = 1.9, h = 1.15, len = 0.95, color = "white", v = -0.552, sink = 0.47 } },
	tail = { len = 3.0, thick = 0.7, angle = 140, tuft = { thick = 0.9, len = 1.0, color = "white" } },
	add = {
		Head = head,
		LegF = paw(),
		LegB = paw(),
	},
}
