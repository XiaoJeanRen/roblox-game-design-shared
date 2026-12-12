-- Cockatoo (v1, 2026-11-27): Biped template. Sulphur-crested cockatoo: white upright body and head, a tall yellow
-- crest of several thin blades fanned up and back from the crown, a dark grey hooked beak, black eyes in a pale
-- blue-white ring, pale yellow under the wing tips and under the tail, short dark grey legs.
local add = { Head = {}, Body = {}, Leg = {}, Arm = {}, Tail = {} }

-- crest: blades standing on the crown, each tilted further back than the one in front
local blades = { { v = 0.5, a = 15, h = 1.6 }, { v = 0.2, a = -8, h = 2.0 }, { v = -0.1, a = -30, h = 2.1 }, { v = -0.4, a = -52, h = 1.9 }, { v = -0.65, a = -72, h = 1.5 } }
for i, b in blades do
	table.insert(add.Head, { "box", { 0.6 - i * 0.06, 0.16, b.h }, on = "skull", face = "top", uv = { 0, b.v }, sink = 0.35, color = "yellow", rot = { -b.a, 0, 0 } })
end

-- hooked beak: smooth base, dark tip, hook hanging from the tip's bottom face
table.insert(add.Head, { "box", { 0.95, 1.0, 0.7 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.7, 0.65, 0.45 }, on = "beak", face = "front", uv = { 0, 0.15 }, sink = 0.05, color = "tip", mat = "smooth", name = "tip" })
table.insert(add.Head, { "box", { 0.5, 0.3, 0.5 }, on = "tip", face = "bottom", uv = { 0, 0.4 }, sink = 0.05, color = "tip", mat = "smooth" })
-- eyes: pale ring, black pupil, glint
table.insert(add.Head, { "box", { 0.46, 0.46, 0.1 }, on = "skull", face = "right", uv = { 0.3, 0.15 }, sink = 0.05, color = "ring", mat = "smooth", name = "ring", mirror = true })
table.insert(add.Head, { "box", { 0.3, 0.3, 0.1 }, on = "ring", face = "right", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- pale yellow under the wing tips and the tail
table.insert(add.Arm, { "box", { 1.2, 0.5, 0.14 }, on = "arm", face = "right", uv = { 0, -0.72 }, sink = 0.07, color = "pale" })
table.insert(add.Tail, { "box", { 0.85, 1.0, 0.14 }, on = "tail", face = "front", uv = { 0, -0.2 }, sink = 0.07, color = "pale" })

-- zygodactyl toes
for _, u in { -0.55, 0.55 } do
	table.insert(add.Leg, { "box", { 0.18, 0.14, 0.2 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Cockatoo",
	scale = 0.65,
	palette = { base = "F6F5F0", yellow = "F5CC1A", pale = "F2E48A", beak = "3A3A40", tip = "1E1E22", ring = "CFE0EE",
		black = "0C0C0E", white = "FFFFFF", legs = "4A4440" },
	body = { w = 2.2, h = 3.0, d = 2.0, lean = 8, hipAt = 0.12 },
	leg = { len = 1.75, thick = 0.42, x = 0.55, footLen = 0.95, footH = 0.22, color = "legs", foot = "legs" },
	neck = { len = 0.7, w = 1.7, d = 1.6, angle = 0 },
	head = { w = 1.9, h = 1.8, len = 1.8, fwd = 0.08, up = 0.25 },
	arm = { len = 2.6, thick = 0.32, depth = 1.5, at = 0.85, angle = -10 },
	tail = { len = 1.8, w = 1.1, t = 0.35, angle = 25, rise = 0.4 },
	add = add,
}
