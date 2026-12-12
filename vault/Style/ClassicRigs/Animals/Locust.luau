-- Locust (v1, 2026-11-27): Flyer template. Sandy yellow-brown flying grasshopper: long body, big blocky head with
-- large dark eyes, long narrow speckled fore wings spread, big folded hind legs (raw boxes in add.Body) trailing back
-- under the body, short feelers. The abdomen is the tail plate.
local wing = {}
-- dark speckles on the fore wing
for i, u in { -0.6, -0.25, 0.1, 0.45, 0.8 } do
	local v = (i % 2 == 0) and 0.3 or -0.3
	table.insert(wing, { "box", { 0.22, 0.18, 0.12 }, on = "wing", face = "top", uv = { u, v }, sink = 0.06, color = "speck" })
end

local body = {}
for _, s in { 1, -1 } do
	-- big hind femur folded back along the body side, knee high at the back
	table.insert(body, { "box", { 0.26, 0.5, 2.0 }, { s * 0.58, -0.2, 0.8 }, "leg", rel = "body", rot = { -12, 0, 0 } })
	-- shin folded under the femur, angled down and back
	table.insert(body, { "box", { 0.14, 0.14, 1.7 }, { s * 0.6, -0.62, 0.9 }, "dark", rel = "body", rot = { 10, 0, 0 }, mat = "smooth" })
end
-- two front leg pairs hanging under the thorax
for _, v in { 0.7, 0.35 } do
	table.insert(body, { "box", { 0.1, 0.1, 0.5 }, on = "body", face = "bottom", uv = { 0.55, v }, sink = 0.05, color = "dark", mat = "smooth", mirror = true })
end

return {
	archetype = "Flyer",
	name = "Locust",
	scale = 1.0,
	palette = { base = "86703A", belly = "C2AE6A", leg = "5E4A24", dark = "4E3A1C", wing = "A08C56", speck = "5A4422", black = "141008", white = "F4F0E0" },
	body = { len = 2.6, w = 0.84, h = 0.8, float = 3.0, belly = { color = "belly", h = 0.35 } },
	head = { len = 0.8, w = 0.94, h = 1.0, up = 0.2 },
	wing = { span = 3.4, chord = 0.62, t = 0.1, at = 0.35, v = 0.7, back = 0.15, color = "wing" },
	tail = { len = 1.8, w = 0.6, t = 0.56, up = 0.0 },
	add = {
		Body = body,
		Head = {
			-- large dark eyes on the head sides with a pale glint
			{ "box", { 0.46, 0.5, 0.16 }, on = "skull", face = "right", uv = { 0.25, 0.2 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "right", uv = { 0.4, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
			-- short feelers
			{ "box", { 0.06, 0.06, 0.9 }, { 0.2, 0.5, -0.65 }, "dark", rel = "skull", rot = { -30, -15, 0 }, mat = "smooth" },
			{ "box", { 0.06, 0.06, 0.9 }, { -0.2, 0.5, -0.65 }, "dark", rel = "skull", rot = { -30, 15, 0 }, mat = "smooth" },
			-- dark mouth plate on the face
			{ "box", { 0.5, 0.25, 0.12 }, on = "skull", face = "front", uv = { 0, -0.6 }, sink = 0.05, color = "dark", mat = "smooth" },
		},
		Wing = wing,
	},
}
