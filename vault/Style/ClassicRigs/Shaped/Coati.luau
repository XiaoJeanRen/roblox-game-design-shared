-- Coati (shaped, 2026-11-28 rollout): Animals/Coati.luau with the shaping pass. Quadruped template.
-- Species notes: slim and long-legged for its family; plantigrade-ish paws with long pale digging claws on the
-- front feet; front legs straight, hind bent; slim neck, small narrow head pitched down; very long thin snout
-- tapering to an upturned dark tip; small round ears; long thin tail held straight up, tip leaning back.
-- Reads as itself by: the long upturned snout with white marks round it and the eyes, the dark-ringed tail held
-- up, slim brown body (red panda: round head, white mask, tail held out; kinkajou: round head, short snout).
local claws = {}
for i, u in { -0.55, 0, 0.55 } do
	table.insert(claws, { "box", { 0.1, 0.11, (i == 2) and 0.3 or 0.24 }, on = "hoof", face = "front", uv = { u, 0.1 }, sink = 0.06, color = "claw", mat = "smooth",
		taper = { 0.4, { 1, 0.3 }, axis = "-z" } })
end

-- dark rings on a 3-piece chain: len 3.3 / 3 + 0.2 = 1.3, r = 0.6^(1/3); ring width = thickness at y + 0.06
local tail = {}
local r = 0.6 ^ (1 / 3)
local t = 0.42
for p = 1, 3 do
	local name = (p == 1) and "tail" or ("tail" .. p)
	for _, y in { 0.3, -0.25 } do
		local s = t * (r + (1 - r) * (y / 1.3 + 0.5)) + 0.06
		table.insert(tail, { "box", { s, 0.24, s }, { 0, y, 0 }, "dark", rel = name })
	end
	t *= r
end

return {
	archetype = "Quadruped",
	name = "Coati",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "7A4E2C", light = "C8A47A", white = "F4EEE4", dark = "2C1C12", black = "0C0806", claw = "EAE0CC", hoof = "2C1C12" },
	body = { len = 3.2, w = 1.4, h = 1.3, tuck = 0.8 },
	leg = { len = 1.1, thick = 0.48, depth = 0.54, hoofH = 0.28, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.22, shinColor = "dark",
		shape = { taper = 0.6, flare = 1.4, shoulder = 0.42, lean = -3, shinLean = 3, shinTaper = 0.85, hoofSlope = 0.85 },
		hind = { thick = 1.05, depth = 1.05, lean = 12, hock = 12 } },
	neck = { len = 0.85, w = 0.8, d = 0.85, angle = 45, at = 0.25, inset = 0.05, taper = 0.88 },
	head = { w = 1.1, h = 0.95, len = 0.95, pitch = 12, up = 0.2, fwd = 0.3,
		-- long thin snout; the underside rises toward the tip so the snout turns up
		muzzle = { w = 0.45, h = 0.42, len = 1.35, v = -0.3, sink = 0.15, taper = { 0.7, { 0.45, 1 } } } },
	tail = { len = 3.3, thick = 0.42, angle = 150, at = 0.32, segments = 3, curve = -10, taper = 0.6 },
	add = {
		Body = {
			{ "box", { 0.8, 1.8, 0.12 }, on = "body", face = "bottom", uv = { 0, 0.3 }, sink = 0.06, color = "light" },
		},
		Head = {
			-- white band round the base of the snout
			{ "box", { 0.53, 0.5, 0.22 }, { 0, 0.02, 0.4 }, "white", rel = "muzzle" },
			-- dark upturned tip: a nose block on the snout front, tipped up
			{ "box", { 0.3, 0.26, 0.22 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.1, rot = { 14, 0, 0 }, color = "black", mat = "smooth" },
			-- eyes with white marks above and below
			{ "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.25 }, color = "dark", name = "ring", mirror = true },
			{ "box", { 0.18, 0.2, 0.09 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.04, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.34, 0.12, 0.12 }, on = "skull", face = "front", uv = { 0.55, 0.72 }, sink = 0.06, color = "white", mirror = true },
			{ "box", { 0.34, 0.12, 0.12 }, on = "skull", face = "front", uv = { 0.55, -0.25 }, sink = 0.06, color = "white", mirror = true },
			-- small round ears with pale rims
			{ "box", { 0.36, 0.22, 0.32 }, on = "skull", face = "top", uv = { 0.62, -0.35 }, sink = 0.08, color = "base", name = "ear", mirror = true,
				taper = { 0.7, 0.75, axis = "y" } },
			{ "box", { 0.22, 0.16, 0.1 }, on = "ear", face = "front", uv = { 0, -0.15 }, sink = 0.05, color = "light", mirror = true },
		},
		Tail = tail,
		ShinF = claws,
	},
}
