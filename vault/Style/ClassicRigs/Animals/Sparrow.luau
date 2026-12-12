-- Sparrow (v1, 2026-11-27): Biped template. Male house sparrow: very small and round, warm brown back and wings with
-- dark streaks, grey cap, chestnut band behind the eye, pale grey cheeks and belly, black bib under a short thick
-- smooth beak, short pinkish legs, short tail.
local add = { Head = {}, Neck = {}, Body = {}, Leg = {}, Arm = {}, Tail = {} }

-- grey cap, chestnut side bands, pale cheeks
table.insert(add.Head, { "box", { 1.7, 1.4, 0.3 }, on = "skull", face = "top", uv = { 0, 0.05 }, sink = 0.08, color = "grey" })
table.insert(add.Head, { "box", { 1.4, 0.36, 0.14 }, on = "skull", face = "right", uv = { -0.15, 0.45 }, sink = 0.06, color = "chestnut", mirror = true })
table.insert(add.Head, { "box", { 1.0, 0.6, 0.12 }, on = "skull", face = "right", uv = { 0.2, -0.45 }, sink = 0.05, color = "pale", mirror = true })
-- eyes
table.insert(add.Head, { "box", { 0.3, 0.3, 0.1 }, on = "skull", face = "right", uv = { 0.55, 0.12 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })
-- black bib on the face front and neck, short thick beak above it
table.insert(add.Head, { "box", { 1.1, 0.8, 0.16 }, on = "skull", face = "front", uv = { 0, -0.5 }, sink = 0.07, color = "black", name = "bib" })
table.insert(add.Head, { "box", { 0.5, 0.42, 0.45 }, on = "skull", face = "front", uv = { 0, 0.12 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.34, 0.12, 0.2 }, on = "beak", face = "front", uv = { 0, 0.5 }, sink = 0.05, color = "beakTip", mat = "smooth" })

-- pale grey belly
table.insert(add.Body, { "box", { 1.7, 1.4, 0.14 }, on = "body", face = "front", uv = { 0, -0.15 }, sink = 0.07, color = "pale" })
-- dark streaks down the back (staggered)
for i, u in { -0.5, 0, 0.5 } do
	for _, v in { 0.45, -0.2 } do
		table.insert(add.Body, { "box", { 0.22, 0.7, 0.14 }, on = "body", face = "back", uv = { u, v + ((i == 2) and -0.15 or 0) }, sink = 0.07, color = "dark" })
	end
end
-- wings: dark streaks and a white bar
for _, u in { -0.4, 0.3 } do
	table.insert(add.Arm, { "box", { 0.22, 0.9, 0.14 }, on = "arm", face = "right", uv = { u, -0.3 }, sink = 0.07, color = "dark" })
end
table.insert(add.Arm, { "box", { 1.0, 0.18, 0.16 }, on = "arm", face = "right", uv = { 0, 0.45 }, sink = 0.07, color = "white" })

-- toes
for _, u in { -0.5, 0.5 } do
	table.insert(add.Leg, { "box", { 0.12, 0.12, 0.18 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "dark", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Sparrow",
	scale = 0.45,
	palette = { base = "6E4626", dark = "2E1E10", grey = "4E4A46", chestnut = "8A3A16", pale = "B4AA98", black = "121214",
		white = "F4F2EC", beak = "3A3430", beakTip = "1A1816", legs = "B08A78" },
	body = { w = 2.5, h = 2.3, d = 2.4, lean = 18, hipAt = 0.15 },
	leg = { len = 1.5, thick = 0.26, x = 0.5, footLen = 0.7, footH = 0.18, color = "legs", foot = "legs" },
	neck = { len = 0.6, w = 1.6, d = 1.6, angle = 0 },
	head = { w = 1.9, h = 1.7, len = 1.7, fwd = 0.12, up = 0.2 },
	arm = { len = 1.9, thick = 0.3, depth = 1.6, at = 0.8, angle = -14 },
	tail = { len = 1.5, w = 1.0, t = 0.3, angle = 120, rise = 0.6, color = "dark" },
	add = add,
}
