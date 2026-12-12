-- Andrewsarchus (shaped, 2026-11-28 rollout): Animals/Andrewsarchus.luau with the shaping pass. Quadruped template.
-- Joints and ends: strong legs, front straight and a little braced, hind bent (thigh back, hock forward) like a big
-- hoofed mammal; small dark blunt hooves with a split-toe line; thick neck carrying the head forward and low; a
-- long wolf-like tail hanging down and curving back.
-- Reads as itself by: the enormous long, low skull (about as long as half the body) wedge-shaped from the side with
-- a long mouth line, big white canines and side teeth; a heavy deep-chested body with a shoulder hump and dark back
-- saddle; hooves instead of paws (the other batch animals are small rodents, marsupials and armoured grazers).
local head, body, neck, hooves = {}, {}, {}, {}

-- nose pad and nostrils on the snout tip
table.insert(head, { "box", { 0.6, 0.34, 0.12 }, on = "muzzle", face = "front", uv = { 0, 0.15 }, sink = 0.05, color = "nose", mat = "smooth", name = "nose" })
table.insert(head, { "box", { 0.12, 0.12, 0.08 }, on = "nose", face = "front", uv = { 0.45, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true })
-- eyes high on the skull sides: pale ring then pupil
table.insert(head, { "box", { 0.32, 0.28, 0.12 }, on = "skull", face = "right", uv = { 0.3, 0.45 }, sink = 0.06, color = "pale", mat = "smooth", name = "eye", mirror = true })
table.insert(head, { "box", { 0.18, 0.18, 0.1 }, on = "eye", face = "right", uv = { 0.3, 0 }, sink = 0.04, color = "black", mat = "smooth", mirror = true })
-- long mouth line along the flat muzzle side, running back onto the skull
table.insert(head, { "box", { 2.3, 0.08, 0.1 }, on = "muzzle", face = "right", uv = { -0.02, -0.35 }, sink = 0.05, color = "black", mat = "smooth", mirror = true })
-- big canines hanging from the snout front, a row of pointed side teeth under the mouth line
table.insert(head, { "box", { 0.16, 0.5, 0.18 }, on = "muzzle", face = "front", uv = { 0.65, -0.9 }, sink = 0.09, color = "tooth", mat = "smooth", mirror = true,
	taper = { 0.5, 0.5, axis = "-y" } })
for _, u in { 0.35, 0.0, -0.35 } do
	table.insert(head, { "box", { 0.18, 0.26, 0.14 }, on = "muzzle", face = "right", uv = { u, -0.55 }, sink = 0.08, color = "tooth", mat = "smooth", mirror = true,
		taper = { 0.4, 0.6, axis = "-y" } })
end
-- dark brow ridge and small round ears on the skull top back
table.insert(head, { "box", { 1.1, 0.5, 0.14 }, on = "skull", face = "top", uv = { 0, 0.25 }, sink = 0.07, color = "dark" })
table.insert(head, { "box", { 0.34, 0.3, 0.4 }, on = "skull", face = "top", uv = { 0.62, -0.6 }, sink = 0.1, color = "dark", mirror = true,
	taper = { 0.65, 0.65, axis = "y" } })

-- heavy shoulder hump falling toward the rump, dark back saddle, pale belly (front part, the belly tucks)
table.insert(body, { "box", { 1.7, 0.45, 2.0 }, { 0, 1.15, -0.85 }, "base", rel = "body", bevel = 0.12, taper = { 0.85, { 1, 0.55 }, axis = "y" } })
table.insert(body, { "box", { 1.3, 2.6, 0.14 }, on = "body", face = "top", uv = { 0, -0.2 }, sink = 0.07, color = "dark", name = "saddle" })
table.insert(body, { "box", { 1.0, 1.8, 0.26 }, on = "body", face = "bottom", uv = { 0, 0.4 }, sink = 0.19, color = "belly" })
-- dark stripe continues along the neck top (face "back" points up on a forward neck)
table.insert(neck, { "box", { 0.55, 0.8, 0.16 }, on = "neck", face = "back", uv = { 0, 0.1 }, sink = 0.1, color = "dark" })

-- split-toe line on each hoof front
table.insert(hooves, { "box", { 0.07, 0.24, 0.14 }, on = "hoof", face = "front", uv = { 0, 0.05 }, sink = 0.1, color = "black", mat = "smooth" })

return {
	archetype = "Quadruped",
	name = "Andrewsarchus",
	scale = 0.9,
	bevel = 0.12,
	palette = { base = "7E5A38", dark = "3E2A18", belly = "B39672", pale = "ECE0C8", nose = "1E1410", black = "100C0A", tooth = "F0E8D4", hoof = "1A1410" },
	body = { len = 4.2, w = 2.0, h = 1.9, tuck = 0.8, chest = true },
	leg = { len = 1.6, thick = 0.6, depth = 0.65, out = 0.06, hoofH = 0.32, hoof = "hoof", inset = 0.3, knee = true, kneeAt = 0.5,
		shape = { taper = 0.62, flare = 1.45, shoulder = 0.45, lean = -2, shinLean = 2, shinTaper = 0.82, hoofSlope = 0.75 },
		hind = { thick = 1.05, depth = 1.15, lean = 14, hock = 12 } },
	neck = { len = 1.1, w = 1.2, d = 1.25, angle = 58, at = 0.25, inset = 0.04, taper = 0.9 },
	head = { w = 1.6, h = 1.35, len = 1.8, pitch = 8, up = 0.15, fwd = 0.3,
		muzzle = { w = 1.15, h = 1.0, len = 2.7, v = -0.2, sink = 0.3, taper = { 1, { 1, 0.7 } } } },
	tail = { len = 1.8, thick = 0.3, angle = 35, at = 0.3, segments = 3, curve = -12, taper = 0.5, tuft = { thick = 0.34, len = 0.4, color = "dark" } },
	add = { Body = body, Neck = neck, Head = head, ShinF = hooves, ShinB = hooves },
}
