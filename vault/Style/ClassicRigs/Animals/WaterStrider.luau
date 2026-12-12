-- WaterStrider (v1, 2026-11-27): Insect template with one template leg pair (the short front legs) and the middle
-- and hind pairs as extraBones LegB / LegC (same names, so the Insect animations still move them): each is a short
-- riser to a high knee and one very long thin flat segment out to a foot on the water. Thin stick body, small head
-- with bulging eyes and feelers, dark grey-brown with a pale side line.
local function seg(list, a, b, t, color, name)
	local len = (b - a).Magnitude + t
	local rx, ry, rz = CFrame.lookAt(a, b):ToOrientation()
	local c = (a + b) / 2
	table.insert(list, { "box", { t, t, len }, { c.X, c.Y, c.Z }, color, rot = { math.deg(rx), math.deg(ry), math.deg(rz) }, name = name })
end
local function longLeg(hip, knee, tip)
	local parts = {}
	seg(parts, hip, knee, 0.16, "leg", "upper")
	seg(parts, knee, tip, 0.13, "leg", "lower")
	table.insert(parts, { "box", { 0.3, 0.1, 0.3 }, { tip.X, 0.06, tip.Z }, "foot" })
	return parts
end
local hipB, hipC = Vector3.new(0.18, 0.84, 0.1), Vector3.new(0.18, 0.84, 0.6)

return {
	archetype = "Insect",
	name = "WaterStrider",
	scale = 1.0,
	palette = { base = "3A322C", head = "2E2824", leg = "2A2420", foot = "5A5048", line = "B8AE9C", patch = "B8AE9C", black = "0E0C0C" },
	body = { len = 2.4, w = 0.5, h = 0.4, float = 0.7 },
	head = { len = 0.5, w = 0.44, h = 0.34, up = 0.05, color = "head", feelers = { len = 0.9, t = 0.07, lean = 20, splay = 25, color = "leg" } },
	abdomen = { len = 1.5, w = 0.42, h = 0.32, up = 0.05 },
	leg = { pairs = 1, up = 0.4, rise = 30, splay = 30, thick = 0.14, yaws = { 55 }, at = { 0.1 }, hip = 0.35, color = "leg" },
	add = {
		Body = {
			{ "box", { 0.08, 1.8, 0.1 }, on = "body", face = "top", uv = { 0.6, 0 }, sink = 0.05, color = "line", mirror = true },
		},
		Head = {
			{ "box", { 0.22, 0.22, 0.14 }, on = "skull", face = "right", uv = { 0.3, 0.2 }, sink = 0.04, color = "patch", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "right", uv = { 0.2, 0 }, sink = 0.03, color = "black", mat = "smooth", mirror = true },
		},
	},
	extraBones = {
		{ name = "LegB", parent = "Body", mirror = true, pivot = { hipB.X, hipB.Y, hipB.Z },
			parts = longLeg(hipB, Vector3.new(0.9, 1.35, -0.15), Vector3.new(5.0, 0.1, -1.6)) },
		{ name = "LegC", parent = "Body", mirror = true, pivot = { hipC.X, hipC.Y, hipC.Z },
			parts = longLeg(hipC, Vector3.new(0.9, 1.3, 0.9), Vector3.new(4.4, 0.1, 3.8)) },
	},
}
