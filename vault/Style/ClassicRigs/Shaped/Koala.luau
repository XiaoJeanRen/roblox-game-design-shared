-- Koala (shaped, 2026-11-28 rollout): Animals/Koala.luau with the shaping pass. Biped template, normal walk (a koala
-- on the ground shuffles, it does not hop).
-- Joints and ends: round grey body, a little narrower at the shoulders; short thick legs standing with a slight crouch
-- (knee forward, ankle back), fitted shins, wedge feet with dark claws; thick arms bent at the elbow, held forward in
-- a hugging pose, hands with dark hooked claws; no tail.
-- Reads as itself: the huge round fluffy ears standing out sideways with white tufts, the big tall smooth black nose,
-- the oversized head on a round body, the white chest.
local add = { Head = {}, Body = {}, Shin = {}, Arm = {} }

-- face: small eyes, big tall smooth black nose narrowing toward its tip, white chin, mouth
table.insert(add.Head, { "box", { 0.28, 0.3, 0.09 }, on = "skull", face = "front", uv = { 0.45, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.1, 0.1, 0.06 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, color = "white", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.8, 1.0, 0.42 }, on = "skull", face = "front", uv = { 0, -0.22 }, sink = 0.06, color = "black", mat = "smooth", name = "nose",
	taper = { 0.75, { 0.85, 0.8 }, axis = "-z" }, bevel = 0.1 })
table.insert(add.Head, { "box", { 0.5, 0.08, 0.1 }, on = "skull", face = "front", uv = { 0, -0.7 }, sink = 0.04, color = "dark", mat = "smooth" })
-- big round fluffy ears standing out sideways (a forward-facing plate), white tufts on the front and outer side
table.insert(add.Head, { "box", { 0.6, 1.6, 1.35 }, on = "skull", face = "right", uv = { -0.15, 0.62 }, sink = 0.3, color = "base", name = "ear", mirror = true, bevel = 0.16 })
table.insert(add.Head, { "box", { 0.95, 1.2, 0.14 }, on = "ear", face = "front", uv = { 0, 0 }, sink = 0.05, color = "white", mirror = true })
table.insert(add.Head, { "box", { 0.4, 1.2, 0.14 }, on = "ear", face = "right", uv = { 0, 0 }, sink = 0.05, color = "white", mirror = true })

-- white chest; pale rump patch
table.insert(add.Body, { "box", { 1.5, 1.4, 0.14 }, on = "body", face = "front", uv = { 0, 0.3 }, sink = 0.07, color = "white" })
table.insert(add.Body, { "box", { 1.4, 0.8, 0.14 }, on = "body", face = "back", uv = { 0, -0.6 }, sink = 0.08, color = "white" })

-- dark claws: two on each foot, three hooked ones under each hand
for _, u in { -0.45, 0.45 } do
	table.insert(add.Shin, { "box", { 0.18, 0.16, 0.22 }, on = "foot", face = "front", uv = { u, -0.1 }, sink = 0.05, color = "dark", mat = "smooth",
		taper = { 0.45, { 1, 0.35 }, axis = "-z" } })
end
for _, u in { -0.55, 0, 0.55 } do
	table.insert(add.Arm, { "box", { 0.13, 0.14, 0.26 }, on = "hand", face = "bottom", uv = { u, 0.35 }, sink = 0.05, color = "dark", mat = "smooth",
		taper = { 0.45, { 1, 0.3 }, axis = "-y" } })
end

return {
	archetype = "Biped",
	name = "Koala",
	scale = 0.85,
	bevel = 0.12,
	palette = { base = "5A514B", white = "E6E3DA", dark = "2E2A28", black = "141210" },
	body = { w = 2.4, h = 2.4, d = 2.0, lean = 8, hipAt = 0.12, taper = { 0.86, { 1, 0.88 } } },
	leg = { len = 1.0, thick = 0.85, depth = 0.9, out = 0.1, knee = true, kneeAt = 0.55, footLen = 1.15, footH = 0.32,
		shape = { lean = -8, shinLean = -6, taper = 0.75, flare = 1.3, shinTaper = 0.85, shinFit = true, footTaper = { 0.85, { 1, 0.55 } } } },
	neck = { len = 0.6, w = 1.3, d = 1.3, angle = 4 },
	head = { w = 2.6, h = 2.1, len = 1.8, fwd = 0.2, up = 0.2 },
	arm = { len = 0.9, thick = 0.7, depth = 0.75, at = 0.82, angle = 25, sink = 0.12, taper = 0.88, elbow = { len = 0.8, angle = 55, thick = 0.95, taper = 0.88 },
		hand = { size = 0.66 } },
	add = add,
}
