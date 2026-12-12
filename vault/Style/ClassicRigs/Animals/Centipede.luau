-- Centipede (v1, 2026-11-27): Crawler template, slither. Long flat red-brown body of 12 short segments in two tones,
-- a yellow leg pair sticking out sideways on every segment (with a foot down to the ground), a dark flat head with
-- long feelers and small fangs, two tail prongs.
local SEGS = 12
local add = {
	Head = {
		{ "box", { 0.18, 0.18, 0.09 }, on = "skull", face = "top", uv = { 0.5, 0.45 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
		{ "box", { 0.09, 0.09, 1.5 }, on = "skull", face = "front", uv = { 0.92, 0.3 }, sink = 0.2, rot = { 18, -28, 0 }, color = "leg" },
		{ "box", { 0.09, 0.09, 1.5 }, on = "skull", face = "front", uv = { -0.92, 0.3 }, sink = 0.2, rot = { 18, 28, 0 }, color = "leg" },
		{ "box", { 0.14, 0.12, 0.32 }, on = "skull", face = "front", uv = { 0.35, -0.45 }, sink = 0.08, rot = { 0, 20, 0 }, color = "fang", mat = "smooth" },
		{ "box", { 0.14, 0.12, 0.32 }, on = "skull", face = "front", uv = { -0.35, -0.45 }, sink = 0.08, rot = { 0, -20, 0 }, color = "fang", mat = "smooth" },
	},
}
local function legs(bone, host)
	add[bone] = add[bone] or {}
	local list = add[bone]
	table.insert(list, { "box", { 0.16, 0.14, 0.62 }, on = host, face = "right", uv = { 0.1, -0.3 }, sink = 0.05, color = "leg", name = "leg", mirror = true })
	table.insert(list, { "box", { 0.15, 0.17, 0.26 }, on = "leg", face = "bottom", uv = { 0.7, 0 }, sink = 0.05, color = "leg", mirror = true })
end
legs("Body", "body")
for i = 1, SEGS - 1 do legs("Seg" .. i, "seg" .. i) end
-- tail prongs on the last segment
local last = "Seg" .. (SEGS - 1)
table.insert(add[last], { "box", { 0.1, 0.1, 1.0 }, on = "seg" .. (SEGS - 1), face = "back", uv = { 0.8, 0.1 }, sink = 0.15, rot = { -12, 22, 0 }, color = "leg" })
table.insert(add[last], { "box", { 0.1, 0.1, 1.0 }, on = "seg" .. (SEGS - 1), face = "back", uv = { -0.8, 0.1 }, sink = 0.15, rot = { -12, -22, 0 }, color = "leg" })
return {
	archetype = "Crawler",
	name = "Centipede",
	scale = 0.85,
	palette = { base = "A3401F", dark = "6B2412", head = "4E1A10", leg = "F2C12E", fang = "2A1410", black = "120C0A" },
	body = { segs = SEGS, len = 0.7, w = 1.2, h = 0.45, overlap = 0.15, taper = 0.95, taperFrom = 9, lift = 0.15, alt = "dark" },
	head = { len = 0.85, w = 1.05, h = 0.5, up = 0.05, color = "head" },
	add = add,
}
