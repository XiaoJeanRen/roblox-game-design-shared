-- Flamingo (shaped pilot, 2026-11-27): Animals/Flamingo.luau with the shaping pass. Biped template.
-- Species notes: very long thin stick legs (no fitted shin) with the visible joint halfway down pointing BACK
-- (thigh leans with the knee back, shank angled forward), a knobbly joint, webbed feet narrowing to the toes;
-- small level body narrowing to the chest; long thin S-curved neck thinning toward the head; thick pale bill
-- bent sharply DOWN at the middle with a black tip; folded wings narrowing to black flight-feather tips; short tail.
local add = { Neck = {}, Head = {}, Shin = {}, Arm = {}, Tail = {} }

-- bill: thick pale base, then the outer half bent down to a black tapered tip
table.insert(add.Head, { "box", { 0.6, 0.55, 0.6 }, on = "skull", face = "front", uv = { 0, -0.2 }, sink = 0.08, color = "bill", mat = "smooth", name = "bill",
	taper = { 0.85, { 1, 0.85 }, axis = "-z" } })
table.insert(add.Head, { "box", { 0.46, 0.42, 0.75 }, on = "bill", face = "front", uv = { 0, -0.05 }, sink = 0.2, rot = { -50, 0, 0 }, color = "black", mat = "smooth",
	taper = { 0.55, 0.45, axis = "-z" } })
-- eyes
table.insert(add.Head, { "box", { 0.28, 0.28, 0.08 }, on = "skull", face = "right", uv = { 0.25, 0.3 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.13, 0.13, 0.09 }, on = "eye", face = "right", uv = { 0, 0 }, color = "black", mat = "smooth", mirror = true })

-- knobbly backward joint (the "knee" a flamingo shows) at the top of the shank
table.insert(add.Shin, { "box", { 0.4, 0.36, 0.3 }, on = "shin", face = "back", uv = { 0, 0.9 }, sink = 0.2, color = "leg" })
-- webbed toes: three short points on the foot front
for _, c in { { -0.6, 0.24 }, { 0, 0.3 }, { 0.6, 0.24 } } do
	table.insert(add.Shin, { "box", { 0.14, 0.1, c[2] }, on = "foot", face = "front", uv = { c[1], 0 }, sink = 0.06, color = "leg",
		taper = { 0.4, { 1, 0.5 }, axis = "-z" } })
end

-- black flight-feather tips on the folded wings and under the tail
table.insert(add.Arm, { "box", { 0.24, 1.15, 0.45 }, on = "arm", face = "bottom", uv = { 0, 0 }, sink = 0.3, color = "black" })
table.insert(add.Tail, { "box", { 0.8, 0.3, 0.32 }, on = "tail", face = "bottom", uv = { 0, 0 }, sink = 0.22, color = "black" })

return {
	archetype = "Biped",
	name = "Flamingo",
	scale = 1.0,
	bevel = 0.12,
	palette = { base = "EC6CA0", wing = "D8467E", leg = "C94A78", bill = "F3E9DC", black = "14161C", eye = "F5D33B", white = "FFFFFF" },
	body = { w = 2.0, h = 3.0, d = 1.9, lean = 80, hipAt = 0.45, taper = { 0.85, { 1, 0.8 } } },
	leg = { len = 5.0, thick = 0.36, depth = 0.4, x = 0.45, knee = true, kneeAt = 0.5, shin = 0.85, footLen = 1.0, footH = 0.2, color = "leg",
		shape = { lean = 9, shinLean = 7, taper = 0.85, flare = 1.15, shinTaper = 0.85, footTaper = { 0.8, { 1, 0.5 } } } },
	neck = { len = 4.2, w = 0.62, d = 0.66, angle = 20, rise = 0.45, taper = 0.75, angles = { 40, 12, -28, -20, 22 } },
	head = { w = 1.0, h = 0.95, len = 1.2, fwd = 0.3, pitch = 12 },
	arm = { len = 2.4, thick = 0.25, depth = 1.3, at = 0.6, angle = -80, color = "wing", taper = 0.8 },
	tail = { len = 0.9, w = 1.2, t = 0.3, angle = 110, rise = 0.5, color = "wing", taper = 0.7 },
	add = add,
}
