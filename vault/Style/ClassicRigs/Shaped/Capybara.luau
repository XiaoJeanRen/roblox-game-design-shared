-- Capybara (shaped, 2026-11-28 rollout): Animals/Capybara.luau with the shaping pass. Quadruped template.
-- Joints and ends: short legs, front straight, hind slightly bent with the rump higher than the shoulders; small
-- dark hoof-like nails (four front, three hind); short thick neck; big blunt square head held level; no tail.
-- Reads as itself by: the big barrel body with the back rising to a high rump, the deep blunt square head with a
-- wide dark nose pad (not tapered to a point), eyes and tiny ears set high, no tail (beaver: paddle tail and orange
-- teeth; wombat: lower, shorter, wide flat nose and a short wide head).
local body, head = {}, {}

-- back rising to a high rounded rump: stacked tapered blocks over the hind half
table.insert(body, { "box", { 2.2, 0.45, 2.6 }, { 0, 1.32, 0.55 }, "base", rel = "body", bevel = 0.12, taper = { 0.85, 0.6, axis = "y" } })
table.insert(body, { "box", { 1.6, 0.28, 1.3 }, { 0, 1.65, 0.7 }, "base", rel = "body", bevel = 0.08, taper = { 0.8, 0.5, axis = "y" } })
-- darker coarse coat along the back (front half, before the rump blocks), lighter belly (front part)
table.insert(body, { "box", { 1.9, 2.0, 0.14 }, on = "body", face = "top", uv = { 0, 0.5 }, sink = 0.07, color = "dark" })
table.insert(body, { "box", { 1.6, 2.4, 0.26 }, on = "body", face = "bottom", uv = { 0, 0.35 }, sink = 0.19, color = "light" })

-- blunt dark nose pad with nostrils, mouth split
table.insert(head, { "box", { 1.1, 0.45, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.06, color = "nose", name = "nosepad" })
table.insert(head, { "box", { 0.2, 0.14, 0.1 }, on = "nosepad", face = "front", uv = { 0.55, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(head, { "box", { 0.12, 0.45, 0.1 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.05, color = "nose", mat = "smooth" })
table.insert(head, { "box", { 0.9, 0.08, 0.1 }, on = "muzzle", face = "front", uv = { 0, -0.85 }, sink = 0.05, color = "nose", mat = "smooth" })
-- small eyes high on the sides of the head
table.insert(head, { "box", { 0.32, 0.28, 0.1 }, on = "skull", face = "right", uv = { 0.2, 0.55 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true })
-- tiny round ears at the back of the head top
table.insert(head, { "box", { 0.36, 0.32, 0.3 }, on = "skull", face = "top", uv = { 0.7, -0.7 }, sink = 0.08, color = "dark", mirror = true,
	taper = { 0.7, 0.7, axis = "y" } })

local function nails(list)
	local t = {}
	for _, u in list do
		table.insert(t, { "box", { 0.16, 0.14, 0.18 }, on = "hoof", face = "front", uv = { u, 0.1 }, sink = 0.08, color = "nail", mat = "smooth",
			taper = { 0.7, { 1, 0.5 }, axis = "-z" } })
	end
	return t
end

return {
	archetype = "Quadruped",
	name = "Capybara",
	scale = 0.9,
	bevel = 0.14,
	palette = { base = "7A4A28", dark = "4E2E18", light = "A87850", black = "1C1410", nose = "2E1E16", hoof = "3A2618", nail = "241810", white = "FFFFFF" },
	body = { len = 4.4, w = 2.5, h = 2.3, tuck = 0.88 },
	leg = { len = 0.8, thick = 0.8, depth = 0.85, hoofH = 0.28, inset = 0.35, out = 0.08, knee = true, kneeAt = 0.5,
		shape = { taper = 0.75, flare = 1.3, shoulder = 0.42, lean = -2, shinLean = 2, shinTaper = 0.88, hoofSlope = 0.85 },
		hind = { thick = 1.1, depth = 1.15, lean = 10, hock = 8 } },
	neck = { len = 1.0, w = 1.5, d = 1.5, angle = 62, at = 0.2, inset = 0.04, taper = 0.92 },
	head = { w = 1.85, h = 1.6, len = 2.0, pitch = 8, up = 0.25, fwd = 0.3,
		muzzle = { w = 1.6, h = 1.25, len = 1.0, v = -0.12, sink = 0.3, taper = { 0.95, { 1, 0.88 } } } },
	add = {
		Body = body,
		Head = head,
		ShinF = nails({ -0.6, -0.2, 0.2, 0.6 }),
		ShinB = nails({ -0.5, 0, 0.5 }),
	},
}
