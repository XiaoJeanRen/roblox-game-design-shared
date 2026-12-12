-- Harvestman (v1, 2026-11-27): daddy longlegs. Insect template with no template legs (leg.pairs = 0): all four
-- pairs are extraBones LegA..LegD (same names, so the Insect animations move them), each a long thin riser from the
-- hip up to a knee high above the body and a long thin drop out to a foot on the ground. One small round brown body
-- (a box rounded by a cap and a belly plate) carried high, a tiny head and two black eyes on a bump on top.
local function seg(list, a, b, t, color, name)
	local len = (b - a).Magnitude + t
	local rx, ry, rz = CFrame.lookAt(a, b):ToOrientation()
	local c = (a + b) / 2
	table.insert(list, { "box", { t, t, len }, { c.X, c.Y, c.Z }, color, rot = { math.deg(rx), math.deg(ry), math.deg(rz) }, name = name })
end
local FLOAT, BH = 2.3, 0.9
local hipY = FLOAT + BH * 0.45
local function longLeg(z, yawDeg, kneeR, kneeY, footR)
	local yaw = math.rad(yawDeg)
	local out = Vector3.new(math.cos(yaw), 0, -math.sin(yaw))
	local hip = Vector3.new(0.5, hipY, z)
	local knee = Vector3.new(hip.X, 0, hip.Z) + out * kneeR + Vector3.new(0, kneeY, 0)
	local foot = Vector3.new(hip.X, 0, hip.Z) + out * footR + Vector3.new(0, 0.08, 0)
	local parts = {}
	seg(parts, hip, knee, 0.16, "leg", "upper")
	seg(parts, knee, foot, 0.13, "leg", "lower")
	table.insert(parts, { "box", { 0.24, 0.24, 0.24 }, { knee.X, knee.Y, knee.Z }, "knee", rot = { 0, yawDeg, 0 } })
	return { pivot = { hip.X, hip.Y, hip.Z }, parts = parts }
end
local legs = {
	{ "LegA", -0.45, 55, 1.6, 4.3, 5.4 },
	{ "LegB", -0.15, 20, 1.4, 4.0, 4.6 },
	{ "LegC", 0.15, -20, 1.3, 3.9, 4.2 },
	{ "LegD", 0.45, -55, 1.5, 4.1, 5.0 },
}
local extra = {}
for _, l in legs do
	local g = longLeg(l[2], l[3], l[4], l[5], l[6])
	table.insert(extra, { name = l[1], parent = "Body", mirror = true, pivot = g.pivot, parts = g.parts })
end

return {
	archetype = "Insect",
	name = "Harvestman",
	scale = 1.0,
	palette = { base = "8A5A32", saddle = "5C3A1E", belly = "C49A6C", head = "A8784A", leg = "3E2A1A", knee = "201610", bump = "6E4626", black = "0E0C0C", white = "F2EEE6" },
	body = { len = 1.5, w = 1.3, h = BH, float = FLOAT },
	head = { len = 0.4, w = 0.8, h = 0.5, up = -0.15, color = "head" },
	leg = { pairs = 0, up = 0.4, thick = 0.14 },
	add = {
		Body = {
			{ "box", { 1.0, 1.2, 0.3 }, on = "body", face = "top", uv = { 0, 0.05 }, sink = 0.05, color = "saddle", name = "cap" },
			{ "box", { 1.0, 1.2, 0.26 }, on = "body", face = "bottom", uv = { 0, 0 }, sink = 0.06, color = "belly" },
			{ "box", { 0.4, 0.36, 0.42 }, on = "cap", face = "top", uv = { 0, 0.55 }, sink = 0.05, color = "bump", name = "bump" },
			{ "box", { 0.2, 0.2, 0.1 }, on = "bump", face = "right", uv = { 0, 0.15 }, sink = 0.03, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.07, 0.07, 0.09 }, on = "eye", face = "right", uv = { -0.3, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
		},
	},
	extraBones = extra,
}
