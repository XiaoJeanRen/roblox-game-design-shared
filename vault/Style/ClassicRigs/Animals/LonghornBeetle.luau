-- LonghornBeetle (v1, 2026-11-27): Insect template. Long narrow near-black beetle, three pale cream bands across
-- the long wing covers (top boxes plus side boxes), and two very long thin antennae (raw boxes in add.Head, left and
-- right written separately) that rise from the head and sweep back past the tail end.
local function seg(list, a, b, t, color, name)
	local len = (b - a).Magnitude + t
	local rx, ry, rz = CFrame.lookAt(a, b):ToOrientation()
	local c = (a + b) / 2
	table.insert(list, { "box", { t, t, len }, { c.X, c.Y, c.Z }, color, rot = { math.deg(rx), math.deg(ry), math.deg(rz) }, name = name })
end
local head = {
	{ "box", { 0.24, 0.24, 0.12 }, on = "skull", face = "right", uv = { 0.1, 0.1 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.09, 0.09, 0.09 }, on = "eye", face = "right", uv = { 0.3, 0.35 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
}
for _, s in { 1, -1 } do
	local a, k, e = Vector3.new(0.28 * s, 1.1, -1.05), Vector3.new(0.85 * s, 1.85, -0.75), Vector3.new(1.75 * s, 1.4, 4.7)
	seg(head, a, k, 0.12, "ant")
	seg(head, k, e, 0.09, "ant")
end
local abd = {}
for i, v in { 0.55, 0, -0.55 } do
	table.insert(abd, { "box", { 1.1, 0.32, 0.12 }, on = "abdomen", face = "top", uv = { 0, v }, sink = 0.05, color = "band" })
	table.insert(abd, { "box", { 0.32, 0.36, 0.12 }, on = "abdomen", face = "right", uv = { -v, 0.2 }, sink = 0.05, color = "band", mirror = true })
end
table.insert(abd, { "box", { 0.06, 3.0, 0.2 }, on = "abdomen", face = "top", uv = { 0, 0 }, sink = 0.07, color = "line" })

return {
	archetype = "Insect",
	name = "LonghornBeetle",
	scale = 0.85,
	palette = { base = "1A1A20", band = "D8CDAE", ant = "3A3A44", line = "08080A", eye = "0B0B0D", white = "F6F3EA", leg = "2A2A32" },
	body = { len = 1.0, w = 1.15, h = 0.68, float = 0.5 },
	head = { len = 0.7, w = 0.95, h = 0.55, up = 0.05 },
	abdomen = { len = 3.3, w = 1.35, h = 0.7, up = 0.16 },
	leg = { pairs = 3, up = 0.6, rise = 30, splay = 32, thick = 0.18, fan = 40, hip = 0.3, color = "leg" },
	add = { Head = head, Abdomen = abd },
}
