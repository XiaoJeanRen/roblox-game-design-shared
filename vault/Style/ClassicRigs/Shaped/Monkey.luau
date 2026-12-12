-- Monkey (shaped pilot, 2026-11-27): Animals/Monkey.luau with the shaping pass. Biped template.
-- Species notes: upright, slightly hunched body narrowing to the shoulders; short legs standing with a slight
-- crouch (knee forward, ankle back), fitted shins, long flat pale feet with toes; LONG arms in two pieces (upper
-- arm + forearm) reaching down past the knees to big pale hands; big head with a pale face, brow, pale muzzle,
-- round ears on the sides; long thin tail rising behind and curling over at the tip.
local add = { Head = {}, Body = {}, Shin = {}, Tail2 = {} }

-- face: pale face panel, dark brow, eyes, pale muzzle with nostrils and mouth
table.insert(add.Head, { "box", { 1.7, 1.5, 0.14 }, on = "skull", face = "front", uv = { 0, -0.15 }, sink = 0.07, color = "pale", name = "face" })
table.insert(add.Head, { "box", { 1.8, 0.28, 0.3 }, on = "face", face = "front", uv = { 0, 0.62 }, sink = 0.05, color = "base", name = "brow" })
table.insert(add.Head, { "box", { 0.34, 0.36, 0.09 }, on = "face", face = "front", uv = { 0.38, 0.2 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 1.2, 0.72, 0.5 }, on = "face", face = "front", uv = { 0, -0.55 }, sink = 0.05, color = "pale", name = "snout",
	taper = { 0.85, { 1, 0.8 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.16, 0.12, 0.09 }, on = "snout", face = "front", uv = { 0.25, 0.3 }, sink = 0.07, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.7, 0.09, 0.09 }, on = "snout", face = "front", uv = { 0, -0.4 }, sink = 0.04, color = "mouth", mat = "smooth" })
-- big round ears with pale insides
table.insert(add.Head, { "box", { 1.15, 1.15, 0.4 }, on = "skull", face = "right", uv = { 0.05, 0.1 }, sink = 0.05, color = "base", name = "ear", mirror = true })
table.insert(add.Head, { "box", { 0.65, 0.65, 0.1 }, on = "ear", face = "right", uv = { 0, 0 }, sink = 0.04, color = "pale", mirror = true })
-- hair tuft
table.insert(add.Head, { "box", { 0.5, 0.5, 0.5 }, on = "skull", face = "top", uv = { 0, 0.1 }, sink = 0.25, rot = { 0, 0, 45 }, color = "base" })

-- pale belly (the belly side stays flat)
table.insert(add.Body, { "box", { 1.2, 1.6, 0.14 }, on = "body", face = "front", uv = { 0, -0.05 }, sink = 0.07, color = "pale" })

-- toes on the long feet
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Shin, { "box", { 0.2, 0.14, 0.18 }, on = "foot", face = "front", uv = { u, 0 }, sink = 0.05, color = "pale" })
end

-- tail tip curling over: a piece bending back off the tip, then one hanging down from it
table.insert(add.Tail2, { "box", { 0.28, 0.3, 0.75 }, on = "tail2", face = "back", uv = { 0, -0.85 }, sink = 0.12, color = "base", name = "curl" })
table.insert(add.Tail2, { "box", { 0.24, 0.5, 0.28 }, on = "curl", face = "bottom", uv = { 0, -0.6 }, sink = 0.08, color = "base" })

return {
	archetype = "Biped",
	name = "Monkey",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "6B4226", pale = "D4AA7C", black = "14100C", white = "FFFFFF", mouth = "5A2E22" },
	body = { w = 2.0, h = 2.2, d = 1.6, lean = 12, hipAt = 0.12, taper = { 0.85, { 1, 0.85 } } },
	leg = { len = 1.6, thick = 0.7, depth = 0.75, knee = true, kneeAt = 0.5, footLen = 1.3, footH = 0.32, foot = "pale",
		shape = { lean = -10, shinLean = -8, taper = 0.75, flare = 1.3, shinTaper = 0.8, shinFit = true, footTaper = { 0.85, { 1, 0.55 } } } },
	neck = { len = 0.6, w = 1.0, d = 1.0, angle = 8 },
	head = { w = 2.2, h = 2.0, len = 1.8, fwd = 0.25, up = 0.2 },
	arm = { len = 1.5, thick = 0.58, depth = 0.62, at = 0.85, angle = 16, sink = 0.12, taper = 0.85,
		elbow = { len = 1.5, angle = 0, thick = 0.92, taper = 0.85 }, hand = { size = 0.62, color = "pale" } },
	tail = { len = 2.4, w = 0.42, t = 0.42, angle = 120, rise = 0.5, taper = 0.85, seg2 = { len = 2.0, w = 0.34, t = 0.34, angle = 178, taper = 0.85 } },
	add = add,
}
