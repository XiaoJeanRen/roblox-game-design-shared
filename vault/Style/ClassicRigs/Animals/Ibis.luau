-- Ibis (v1, 2026-11-27): Biped template. Scarlet ibis: compact all-red leaning body on medium pink-red legs, short
-- neck, small head, long thin strongly down-curved bill (a stepped chain of smooth boxes, each turned further
-- down), black wing tips, dark eyes.
local add = { Head = {}, Arm = {}, Shin = {} }

-- down-curved bill: each link sits on the front of the one before and turns further down
table.insert(add.Head, { "box", { 0.28, 0.26, 0.6 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.05, color = "bill", mat = "smooth", name = "bill1" })
local prev = "bill1"
local links = { { 0.25, 0.23, 0.6, -14 }, { 0.22, 0.2, 0.6, -16 }, { 0.19, 0.18, 0.55, -18 }, { 0.16, 0.15, 0.5, -20 } }
for i, b in links do
	local nm = "bill" .. (i + 1)
	table.insert(add.Head, { "box", { b[1], b[2], b[3] }, on = prev, face = "front", uv = { 0, 0 }, sink = 0.08, rot = { b[4], 0, 0 }, color = i >= 3 and "tip" or "bill", mat = "smooth", name = nm })
	prev = nm
end

-- eyes: dark with a glint
table.insert(add.Head, { "box", { 0.24, 0.24, 0.12 }, on = "skull", face = "right", uv = { 0.4, 0.2 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.35, 0.35 }, sink = 0.04, color = "white", mat = "smooth", mirror = true })

-- black wing tips (wrap box around the lower wing end)
table.insert(add.Arm, { "box", { 0.38, 0.6, 1.33 }, { 0, -0.8, 0 }, "black", rel = "arm" })

-- toes
for _, u in { -0.6, 0, 0.6 } do
	table.insert(add.Shin, { "box", { 0.12, 0.12, 0.3 }, on = "foot", face = "front", uv = { u, -0.2 }, sink = 0.04, color = "legs", mat = "smooth" })
end

return {
	archetype = "Biped",
	name = "Ibis",
	scale = 0.7,
	palette = { base = "E8301E", bill = "B8443A", tip = "3A2A26", black = "121214", white = "FFFFFF", legs = "E0646A" },
	body = { w = 1.7, h = 2.4, d = 1.6, lean = 60, hipAt = 0.3 },
	leg = { len = 2.4, thick = 0.34, x = 0.5, knee = true, kneeAt = 0.5, shin = 0.8, color = "legs", foot = "legs", footLen = 1.0, footH = 0.2 },
	neck = { len = 1.9, w = 0.55, d = 0.57, angle = 30, rise = 0.3 },
	head = { w = 0.8, h = 0.75, len = 0.9, pitch = 10, fwd = 0.25, up = 0.05 },
	arm = { len = 2.0, thick = 0.3, depth = 1.25, at = 0.75, angle = -62 },
	tail = { len = 0.7, w = 0.9, t = 0.3, angle = 110, rise = 0.4 },
	add = add,
}
