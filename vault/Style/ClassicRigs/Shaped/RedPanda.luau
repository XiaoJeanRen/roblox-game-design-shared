-- RedPanda (shaped, 2026-11-28 rollout): Animals/RedPanda.luau with the shaping pass. Quadruped template.
-- Species notes: small, low and round; short black legs, plantigrade with furry paws, hind a little bent; belly
-- and legs black; short neck, big wide head carried over the chest; short white snout narrowing to a dark nose;
-- pointed white ears with dark centres; long bushy tail held out behind and drooping a little.
-- Reads as itself by: rust-red coat with a white face mask and dark tear marks, the thick light-ringed tail,
-- black legs (kinkajou: plain brown, round head, thin curling tail; coati: long snout, tail up).
local tail = {}
-- light rings on a 3-piece chain: len 2.9 / 3 + 0.2 = 1.17, r = 0.8^(1/3); ring width = thickness at y + 0.06
local r = 0.8 ^ (1 / 3)
local t = 0.85
for p = 1, 3 do
	local name = (p == 1) and "tail" or ("tail" .. p)
	for _, y in { 0.22, -0.3 } do
		local s = t * (r + (1 - r) * (y / 1.17 + 0.5)) + 0.06
		table.insert(tail, { "box", { s, 0.24, s }, { 0, y, 0 }, "light", rel = name })
	end
	t *= r
end

return {
	archetype = "Quadruped",
	name = "RedPanda",
	scale = 0.8,
	bevel = 0.12,
	palette = { base = "B8461C", light = "E8A870", white = "F4F0E8", black = "1E1614", tear = "6A2810", nose = "141010", hoof = "120E0C", legc = "2A1E1A" },
	body = { len = 2.7, w = 1.6, h = 1.4, tuck = 0.85 },
	leg = { len = 0.85, thick = 0.55, depth = 0.6, hoofH = 0.25, knee = true, kneeAt = 0.5, out = 0.1, inset = 0.22, color = "legc",
		shape = { taper = 0.65, flare = 1.38, shoulder = 0.42, lean = -2, shinLean = 3, shinTaper = 0.9, hoofSlope = 0.9 },
		hind = { thick = 1.05, depth = 1.05, lean = 10, hock = 8 } },
	neck = { len = 0.8, w = 0.95, d = 0.95, angle = 40, at = 0.22, inset = 0.05, taper = 0.9 },
	head = { w = 1.9, h = 1.45, len = 1.2, pitch = 0, up = 0.2, fwd = 0.3,
		muzzle = { w = 0.8, h = 0.5, len = 0.55, v = -0.5, sink = 0.25, color = "white", taper = { 0.7, { 1, 0.7 } } } },
	tail = { len = 2.9, thick = 0.85, angle = 96, at = 0.3, segments = 3, curve = 6, taper = 0.8, tuft = { thick = 0.66, len = 0.35, color = "tear" } },
	add = {
		Body = {
			{ "box", { 0.6, 1.0, 0.14 }, on = "body", face = "bottom", uv = { 0, 0.3 }, sink = 0.07, color = "black" },
		},
		Neck = {
			{ "box", { 0.7, 0.6, 0.16 }, on = "neck", face = "front", uv = { 0, -0.2 }, sink = 0.1, color = "black" },
		},
		Head = {
			-- white mask: cheek patches and eyebrow spots
			{ "box", { 0.42, 0.5, 0.12 }, on = "skull", face = "front", uv = { 0.74, -0.35 }, sink = 0.06, color = "white", mirror = true },
			{ "box", { 0.3, 0.2, 0.12 }, on = "skull", face = "front", uv = { 0.42, 0.72 }, sink = 0.06, color = "white", mirror = true },
			-- eyes and the dark tear marks running down from them
			{ "box", { 0.26, 0.3, 0.1 }, on = "skull", face = "front", uv = { 0.45, 0.25 }, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "front", uv = { -0.4, 0.45 }, sink = 0.02, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.16, 0.6, 0.12 }, on = "skull", face = "front", uv = { 0.5, -0.32 }, sink = 0.05, color = "tear", mirror = true },
			-- nose and mouth
			{ "box", { 0.3, 0.2, 0.14 }, on = "muzzle", face = "front", uv = { 0, 0.3 }, sink = 0.05, color = "nose", mat = "smooth" },
			{ "box", { 0.07, 0.18, 0.07 }, on = "muzzle", face = "front", uv = { 0, -0.45 }, sink = 0.02, color = "nose", mat = "smooth" },
			-- pointed white ears with dark centres
			{ "box", { 0.6, 0.25, 0.55 }, on = "skull", face = "top", uv = { 0.64, -0.3 }, sink = 0.08, color = "white", name = "ear", mirror = true,
				taper = { 0.45, 0.6, axis = "y" } },
			{ "box", { 0.3, 0.3, 0.1 }, on = "ear", face = "front", uv = { 0, -0.25 }, sink = 0.04, color = "tear", mirror = true,
				taper = { 0.5, 1, axis = "y" } },
		},
		Tail = tail,
	},
}
