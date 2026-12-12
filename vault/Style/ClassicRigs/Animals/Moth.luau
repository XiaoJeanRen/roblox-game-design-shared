-- Moth (v1, 2026-11-27): Flyer template. Fat fuzzy cream-brown body with a pale fur collar and darker abdomen
-- bands, pale fuzzy head with big black eyes, feathery comb feelers (a stalk with cross ribs), broad dusty brown
-- wings (fore plate + rounded hind plate) with a big eye-spot of stacked squares on each wing and a dark band.
local body = {}
for _, z in { 0.52, 0.95 } do -- abdomen bands wrap the rear half
	table.insert(body, { "box", { 1.78, 1.68, 0.22 }, { 0, 0, z }, "dark", rel = "body" })
end
-- fur collar round the front of the body
table.insert(body, { "box", { 1.82, 1.72, 0.45 }, { 0, 0, -0.85 }, "fuzz", rel = "body" })

local head = {
	{ "box", { 0.4, 0.46, 0.1 }, on = "skull", face = "front", uv = { 0.55, 0.15 }, color = "black", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.12, 0.12, 0.09 }, on = "eye", face = "front", uv = { 0.35, 0.4 }, sink = 0.04, color = "white", mat = "smooth", mirror = true },
	{ "box", { 0.12, 0.12, 1.3 }, on = "skull", face = "top", uv = { 0.45, 0.6 }, sink = 0.15, rot = { -30, 0, -25 }, color = "dark", name = "feeler", mirror = true },
}
for i, y in { -0.3, -0.12, 0.06, 0.24, 0.42 } do -- comb ribs across the feeler, shorter toward the tip
	table.insert(head, { "box", { 0.5 - i * 0.05, 0.07, 0.07 }, { 0, y, 0 }, "dark", rel = "feeler", mirror = true })
end

-- eye-spot: stacked squares, each a little prouder than the one under it
local function spot(host, u, v, s)
	return {
		{ "box", { 0.8 * s, 0.8 * s, 0.1 }, on = host, face = "top", uv = { u, v }, sink = 0.05, color = "fuzz" },
		{ "box", { 0.58 * s, 0.58 * s, 0.15 }, on = host, face = "top", uv = { u, v }, sink = 0.06, color = "black" },
		{ "box", { 0.34 * s, 0.34 * s, 0.2 }, on = host, face = "top", uv = { u, v }, sink = 0.07, color = "amber", mat = "smooth" },
		{ "box", { 0.12 * s, 0.12 * s, 0.25 }, on = host, face = "top", uv = { u, v }, sink = 0.08, color = "white", mat = "smooth" },
	}
end
local wing = {
	-- rounded hind wing: a shorter plate set back and a little lower
	{ "box", { 1.9, 0.12, 1.5 }, { -0.15, -0.05, 1.45 }, "wing", rel = "wing", name = "hind" },
	-- dark wrap-around end on the fore wing
	{ "box", { 0.5, 0.22, 2.08 }, { 1.05, 0, 0 }, "dark", rel = "wing" },
}
for _, p in spot("wing", 0.05, 0.05, 1.0) do table.insert(wing, p) end
for _, p in spot("hind", 0.15, -0.1, 0.8) do table.insert(wing, p) end

return {
	archetype = "Flyer",
	name = "Moth",
	scale = 0.85,
	palette = { base = "B59A70", fuzz = "EDE2C4", dark = "5E4A34", wing = "6F5A3E", black = "1E1814", amber = "D89A2E", white = "FAF8F0" },
	body = { len = 2.4, w = 1.7, h = 1.6, float = 3.0 },
	head = { len = 0.9, w = 1.3, h = 1.2, up = 0.1, color = "fuzz" },
	wing = { span = 2.4, chord = 2.0, t = 0.14, at = 0.35, v = 0.7, back = 0, color = "wing" },
	tail = { len = 0.9, w = 1.2, t = 1.0, up = -0.05, color = "base" },
	feet = { len = 0.45, t = 0.14, color = "dark", at = 0.4 },
	add = {
		Body = body,
		Head = head,
		Wing = wing,
	},
}
