-- Vinegaroon (v1, 2026-11-27): Insect template. Whip scorpion: dark flat body, two thick short reddish pincer arms
-- (`claw`), a long thin straight whip tail (`tail`, almost no curl, a thin tip instead of a sting), three template
-- leg pairs set back, and the very long thin front "feeler" legs as a mirrored extraBone LegD (so it still animates).
local function seg(list, a, b, t, color, name)
	local len = (b - a).Magnitude + t
	local rx, ry, rz = CFrame.lookAt(a, b):ToOrientation()
	local c = (a + b) / 2
	table.insert(list, { "box", { t, t, len }, { c.X, c.Y, c.Z }, color, rot = { math.deg(rx), math.deg(ry), math.deg(rz) }, name = name })
end
local hipD = Vector3.new(0.5, 0.65, -0.55)
local front = {}
seg(front, hipD, Vector3.new(1.4, 1.55, -1.3), 0.12, "leg", "upper")
seg(front, Vector3.new(1.4, 1.55, -1.3), Vector3.new(2.3, 0.08, -3.0), 0.1, "leg", "lower")

return {
	archetype = "Insect",
	name = "Vinegaroon",
	scale = 0.9,
	palette = { base = "1E1816", plate = "3E302A", claw = "6A2A1A", leg = "4A3A30", eye = "C9B79A", black = "0B0807" },
	body = { len = 1.4, w = 1.3, h = 0.5, float = 0.45 },
	head = { len = 0.7, w = 1.0, h = 0.42, up = 0 },
	abdomen = { len = 2.1, w = 1.45, h = 0.5, up = 0 },
	leg = { pairs = 3, up = 0.6, rise = 30, splay = 32, thick = 0.18, fan = 30, yaws = { 15, -10, -35 }, at = { 0.35, 0.7, 1.0 }, hip = 0.4, color = "leg" },
	claw = { len = 0.55, thick = 0.38, yaw = 70, size = { 0.75, 0.62, 0.55 }, color = "claw", clawColor = "claw", tipColor = "black" },
	tail = { segs = 7, len = 0.6, w = 0.15, h = 0.15, curl = 6, color = "base", sting = { len = 0.4, t = 0.07, color = "leg" } },
	add = {
		Head = {
			{ "box", { 0.22, 0.22, 0.1 }, on = "skull", face = "top", uv = { 0.3, 0.55 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.1, 0.1, 0.09 }, on = "eye", face = "top", uv = { 0, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
		},
		Abdomen = {
			{ "box", { 1.1, 0.16, 0.12 }, on = "abdomen", face = "top", uv = { 0, 0.5 }, sink = 0.06, color = "plate" },
			{ "box", { 1.1, 0.16, 0.12 }, on = "abdomen", face = "top", uv = { 0, 0 }, sink = 0.06, color = "plate" },
			{ "box", { 1.1, 0.16, 0.12 }, on = "abdomen", face = "top", uv = { 0, -0.5 }, sink = 0.06, color = "plate" },
		},
	},
	extraBones = {
		{ name = "LegD", parent = "Body", mirror = true, pivot = { hipD.X, hipD.Y, hipD.Z }, parts = front },
	},
}
