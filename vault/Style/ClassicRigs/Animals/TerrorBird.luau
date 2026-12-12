-- TerrorBird (v1, 2026-11-27): Biped template. Extinct giant flightless hunter (phorusrhacid): big head carrying a
-- huge deep hooked axe-like pale beak, thick neck, tiny stub wings, long powerful legs with big dark claws,
-- grey-brown feathers with a paler front.
local add = { Head = {}, Body = {}, Neck = {}, Arm = {}, Shin = {}, Tail = {} }

-- the axe beak: tall deep smooth box, narrower than the skull, a hooked tip hanging down at the front
table.insert(add.Head, { "box", { 1.3, 1.35, 1.7 }, on = "skull", face = "front", uv = { 0, -0.1 }, sink = 0.1, color = "beak", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 1.1, 0.7, 0.5 }, on = "beak", face = "front", uv = { 0, 0.4 }, sink = 0.05, color = "beak", mat = "smooth", name = "hook" })
table.insert(add.Head, { "box", { 0.8, 0.4, 0.55 }, on = "hook", face = "bottom", uv = { 0, 0.1 }, sink = 0.05, color = "beak2", mat = "smooth" })
-- mouth line along the beak sides and a darker ridge on top
table.insert(add.Head, { "box", { 1.5, 0.08, 0.1 }, on = "beak", face = "right", uv = { 0, -0.45 }, sink = 0.04, color = "dark", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.4, 1.5, 0.12 }, on = "beak", face = "top", uv = { 0, 0.05 }, sink = 0.06, color = "beak2", mat = "smooth" })

-- fierce eyes high on the skull, with a dark brow
table.insert(add.Head, { "box", { 0.4, 0.4, 0.14 }, on = "skull", face = "right", uv = { 0.35, 0.25 }, sink = 0.04, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.16, 0.16, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.65, 0.16, 0.2 }, on = "skull", face = "right", uv = { 0.3, 0.72 }, sink = 0.08, color = "dark", mirror = true })
-- small crest tuft at the back of the head
table.insert(add.Head, { "box", { 0.5, 0.5, 0.5 }, on = "skull", face = "back", uv = { 0, 0.5 }, sink = 0.25, rot = { 45, 0, 0 }, color = "dark" })

-- paler front of the body and neck
table.insert(add.Body, { "box", { 1.3, 2.2, 0.14 }, on = "body", face = "front", uv = { 0, 0.1 }, sink = 0.07, color = "pale" })
table.insert(add.Neck, { "box", { 0.9, 1.0, 0.14 }, on = "neck", face = "front", uv = { 0, 0 }, sink = 0.07, color = "pale" })

-- tiny useless wings: dark tips
-- (wings are all dark: arm color below)

-- big claws: three toes plus a hooked inner claw
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.16, 0.18, 0.4 }, on = "foot", face = "front", uv = { u, -0.1 }, sink = 0.04, color = "claw", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "TerrorBird",
	scale = 0.85,
	palette = { base = "5A4C3C", dark = "33291F", pale = "8C7C64", beak = "B4A47A", beak2 = "7E6C48", eye = "E8C040",
		black = "121214", legs = "6E6250", claw = "1C1814" },
	body = { w = 2.1, h = 3.0, d = 2.0, lean = 55, hipAt = 0.25 },
	leg = { len = 3.6, thick = 0.7, depth = 0.8, x = 0.6, knee = true, kneeAt = 0.5, shin = 0.75, color = "legs", foot = "legs", footLen = 1.3, footH = 0.3 },
	neck = { len = 1.6, w = 1.2, d = 1.2, angle = 15, rise = 0.15 },
	head = { w = 1.6, h = 1.7, len = 1.5, fwd = 0.3, up = 0.2 },
	arm = { len = 0.8, thick = 0.25, depth = 0.6, at = 0.75, angle = -20, color = "dark" },
	tail = { len = 1.4, w = 1.3, t = 0.35, angle = 60, rise = 0.3, color = "dark" },
	add = add,
}
