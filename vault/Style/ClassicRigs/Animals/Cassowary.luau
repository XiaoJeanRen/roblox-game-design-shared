-- Cassowary (v1, 2026-11-27): Biped template. Southern cassowary: heavy, low-slung black body with a shaggy skirt
-- of hanging tufts, bright blue bare neck and head, red nape and two red wattles hanging from the throat, a tall
-- brown horn casque on the crown, black smooth beak, thick grey legs with knees and a big black inner claw.
-- Heavier and lower than the Ostrich: shorter legs and neck, wider body.
local add = { Head = {}, Neck = {}, Body = {}, Shin = {}, Tail = {} }

-- shaggy skirt: a wrap layer shifted toward the belly (body local -Z), plus staggered hanging tufts
table.insert(add.Body, { "box", { 3.36, 3.5, 1.5 }, { 0, -0.1, -0.95 }, "shag", rel = "body", name = "skirt" })
for i, x in { -1.3, -0.45, 0.45, 1.3 } do
	for j, y in { -1.25, 0, 1.25 } do
		local long = ((i + j) % 2 == 0) and 0.7 or 0.45
		table.insert(add.Body, { "box", { 0.55, 0.6, long }, { x, y, -1.7 - long / 2 + 0.2 }, "tuft", rel = "body" })
	end
end
-- tufts on the back
for _, y in { -0.9, 0.3 } do
	table.insert(add.Body, { "box", { 2.2, 0.5, 0.4 }, { 0, y, 1.65 }, "tuft", rel = "body" })
end

-- blue neck with red nape and wattles
table.insert(add.Neck, { "box", { 0.75, 0.9, 0.14 }, on = "neck", face = "back", uv = { 0, 0.45 }, sink = 0.07, color = "red" })
table.insert(add.Neck, { "box", { 0.28, 0.9, 0.3 }, on = "neck", face = "front", uv = { 0.45, 0.25 }, sink = 0.1, color = "red", mat = "smooth", mirror = true })

-- head: black beak, amber eye, tall brown casque
table.insert(add.Head, { "box", { 0.55, 0.42, 0.85 }, on = "skull", face = "front", uv = { 0, -0.3 }, sink = 0.05, color = "black", mat = "smooth", name = "beak" })
table.insert(add.Head, { "box", { 0.38, 0.24, 0.3 }, on = "beak", face = "front", uv = { 0, -0.2 }, sink = 0.05, color = "black", mat = "smooth" })
table.insert(add.Head, { "box", { 0.34, 0.34, 0.1 }, on = "skull", face = "right", uv = { 0.15, 0.15 }, sink = 0.05, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.18, 0.18, 0.1 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.05, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.5, 1.1, 0.75 }, on = "skull", face = "top", uv = { 0, 0.2 }, sink = 0.05, color = "casque", mat = "smooth", name = "casque" })
table.insert(add.Head, { "box", { 0.4, 0.7, 0.4 }, on = "casque", face = "top", uv = { 0, -0.1 }, sink = 0.05, color = "casque", mat = "smooth" })

-- big inner claw and two side toes
table.insert(add.Shin, { "box", { 0.28, 0.24, 0.6 }, on = "foot", face = "front", uv = { -0.5, -0.1 }, sink = 0.05, color = "black", mat = "smooth" })
table.insert(add.Shin, { "box", { 0.2, 0.18, 0.28 }, on = "foot", face = "front", uv = { 0.15, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })
table.insert(add.Shin, { "box", { 0.2, 0.18, 0.28 }, on = "foot", face = "front", uv = { 0.65, -0.2 }, sink = 0.04, color = "black", mat = "smooth" })

return {
	archetype = "Biped",
	name = "Cassowary",
	scale = 1,
	palette = { base = "161416", shag = "2A2624", blue = "2C6CD0", red = "D8221E", casque = "8A5A2C", black = "0C0C0E",
		eye = "D89A2A", legs = "5E5650", tuft = "443A34" },
	body = { w = 3.2, h = 4.0, d = 3.2, lean = 70, hipAt = 0.35 },
	leg = { len = 4.2, thick = 0.95, depth = 1.0, knee = true, kneeAt = 0.5, shin = 0.75, footLen = 1.6, footH = 0.35, color = "shag", shinColor = "legs", foot = "legs" },
	neck = { len = 3.0, w = 0.85, d = 0.85, angle = 6, rise = 0.3, color = "blue" },
	head = { w = 1.1, h = 1.0, len = 1.4, fwd = 0.25, up = 0.05, color = "blue" },
	tail = { len = 2.0, w = 2.2, t = 0.9, angle = 50, rise = 0.2, color = "tuft" },
	add = add,
}
