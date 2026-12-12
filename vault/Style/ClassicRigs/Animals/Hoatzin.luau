-- Hoatzin (v1, 2026-11-27): Biped template. Pheasant-sized bird: spiky rust-orange mohawk crest, bare bright-blue
-- face with red eyes, chestnut body with cream streaks on the wings, a long broad tail with a pale tip, short legs.
local add = { Head = {}, Body = {}, Arm = {}, Shin = {}, Tail = {} }

-- small dark smooth beak (narrower than the skull)
table.insert(add.Head, { "box", { 0.5, 0.4, 0.45 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.08, color = "beak", mat = "smooth" })
-- bare blue face on both sides, red eye with a dark pupil on it
table.insert(add.Head, { "box", { 0.75, 0.6, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.05 }, sink = 0.06, color = "face", mat = "smooth", name = "face", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.1 }, on = "face", face = "right", uv = { 0.15, 0.1 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- spiky mohawk crest: staggered thin plates turned 45 so they read as spikes from the side
for i, v in { 0.6, 0.1, -0.4, -0.85 } do
	local hgt = ({ 0.55, 0.8, 0.7, 0.5 })[i]
	table.insert(add.Head, { "box", { 0.16 + 0.02 * i, 0.16, hgt }, on = "skull", face = "top", uv = { 0, v }, sink = 0.08, rot = { -25, 0, 0 }, color = "crest", mat = "smooth" })
end

-- cream streaks on the chestnut wings
for _, v in { 0.4, -0.05, -0.5 } do
	table.insert(add.Arm, { "box", { 0.12, 0.6, 0.12 }, on = "arm", face = "right", uv = { 0.0, v }, sink = 0.06, rot = { 0, 0, 0 }, color = "cream" })
end
-- buff chest
table.insert(add.Body, { "box", { 1.0, 1.4, 0.14 }, on = "body", face = "front", uv = { 0, 0.45 }, sink = 0.07, color = "cream" })

-- pale tip band on the broad tail (wraps the tip end)
table.insert(add.Tail, { "box", { 1.48, 0.45, 0.33 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.3, color = "cream", rel = "tail" })

-- toes
for _, u in { -0.5, 0, 0.5 } do
	table.insert(add.Shin, { "box", { 0.12, 0.1, 0.28 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "dark", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Hoatzin",
	scale = 0.65,
	palette = { base = "6A3418", wing = "4E2410", crest = "D86C18", cream = "E6D2A6", face = "1E86E6", eye = "D01C1C",
		black = "121214", beak = "2A2420", legs = "4A3C34", dark = "1C1612" },
	body = { w = 1.6, h = 2.3, d = 1.6, lean = 60, hipAt = 0.3 },
	leg = { len = 1.9, thick = 0.3, x = 0.4, knee = true, kneeAt = 0.5, shin = 0.8, color = "legs", foot = "legs", footLen = 0.8, footH = 0.18 },
	neck = { len = 1.0, w = 0.8, d = 0.8, angle = 20, rise = 0.1 },
	head = { w = 1.1, h = 1.1, len = 1.1, fwd = 0.2, up = 0.15 },
	arm = { len = 1.7, thick = 0.25, depth = 1.2, at = 0.75, angle = -25, color = "wing" },
	tail = { len = 2.6, w = 1.4, t = 0.25, angle = 58, rise = 0.35, color = "wing" },
	add = add,
}
