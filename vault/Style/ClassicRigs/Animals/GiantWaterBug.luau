-- GiantWaterBug (v1, 2026-11-27): Insect template with one template leg pair (flattened swimming hind legs) and
-- the big grabbing front legs as unmirrored extraBones ClawR / ClawL held forward like pincers. Big flat oval
-- brown body with darker folded wing plates on the back, a small head with a short smooth beak and dark eyes.
local function seg(list, a, b, t, color, name)
	local len = (b - a).Magnitude + t
	local rx, ry, rz = CFrame.lookAt(a, b):ToOrientation()
	local c = (a + b) / 2
	table.insert(list, { "box", { t, t, len }, { c.X, c.Y, c.Z }, color, rot = { math.deg(rx), math.deg(ry), math.deg(rz) }, name = name })
end
local function claw(sx)
	local parts = {}
	local hip = Vector3.new(0.75 * sx, 0.6, -0.7)
	local knee = Vector3.new(1.25 * sx, 0.75, -2.0)
	local tip = Vector3.new(0.65 * sx, 0.6, -2.6)
	seg(parts, hip, knee, 0.4, "leg", "femur")
	seg(parts, knee, tip, 0.24, "claw", "tibia")
	return parts, hip
end
local clawR, hipR = claw(1)
local clawL, hipL = claw(-1)

return {
	archetype = "Insect",
	name = "GiantWaterBug",
	scale = 1.0,
	palette = { base = "4A3420", head = "3C2A18", wing = "2E2014", edge = "6A5034", leg = "3A2816", claw = "5A4026",
		beak = "1E140C", eye = "120C08", patch = "A08A60" },
	body = { len = 2.0, w = 2.5, h = 0.55, float = 0.35 },
	head = { len = 0.6, w = 1.1, h = 0.45, up = -0.05, color = "head" },
	abdomen = { len = 2.6, w = 2.3, h = 0.5, up = -0.03, color = "base" },
	leg = { pairs = 1, up = 0.3, rise = 5, splay = 20, thick = 0.24, yaws = { 60 }, at = { 0.7 }, hip = 0.35, color = "leg" },
	add = {
		Body = {
			{ "box", { 1.0, 0.12, 3.2 }, { 0.52, 0.97, 1.4 }, "wing", rot = { 0, 0, -6 }, mat = "smooth", name = "wing", mirror = true },
			{ "box", { 0.12, 2.6, 0.08 }, on = "wing", face = "top", uv = { -0.3, 0 }, sink = 0.04, color = "edge", mat = "smooth", mirror = true },
		},
		Head = {
			{ "box", { 0.26, 0.26, 0.16 }, on = "skull", face = "right", uv = { 0.3, 0.2 }, sink = 0.05, color = "patch", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.15, 0.15, 0.1 }, on = "eye", face = "right", uv = { 0.1, 0 }, sink = 0.04, color = "eye", mat = "smooth", mirror = true },
			{ "box", { 0.22, 0.2, 0.5 }, on = "skull", face = "front", uv = { 0, -0.25 }, sink = 0.08, color = "beak", mat = "smooth" },
		},
	},
	extraBones = {
		{ name = "ClawR", parent = "Body", pivot = { hipR.X, hipR.Y, hipR.Z }, parts = clawR },
		{ name = "ClawL", parent = "Body", pivot = { hipL.X, hipL.Y, hipL.Z }, parts = clawL },
	},
}
