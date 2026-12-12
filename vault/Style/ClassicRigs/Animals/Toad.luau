-- Toad (v1, 2026-11-27): Hopper template, from a description. Squat, wide and low (flatter pitch than the Frog),
-- warty brown with darker proud wart boxes, cream belly and chin, golden eyes on low brow bumps, parotoid glands
-- behind the eyes, short stubby legs.
local warts = {}
for _, w in {
	{ 0.45, -0.35, 0.5 }, { -0.4, -0.1, 0.45 }, { 0.1, 0.25, 0.55 }, { -0.55, 0.5, 0.4 }, { 0.55, 0.6, 0.4 }, { -0.05, -0.65, 0.4 },
} do
	table.insert(warts, { "box", { w[3], w[3], 0.18 }, on = "body", face = "top", uv = { w[1], w[2] }, sink = 0.07, color = "wart" })
end
for _, w in { { 0.3, 0.35 }, { -0.35, -0.3 }, { 0.1, -0.5 } } do
	table.insert(warts, { "box", { 0.4, 0.4, 0.18 }, on = "body", face = "right", uv = { w[1], w[2] }, sink = 0.07, color = "wart", mirror = true })
end

return {
	archetype = "Hopper",
	name = "Toad",
	scale = 0.75,
	palette = { base = "6E4C2A", wart = "3A2614", belly = "D8C196", eye = "E0A82A", white = "FFFFFF", black = "101214" },
	body = { len = 3.2, w = 3.4, h = 1.8, pitch = 8, clear = 0.1 },
	neck = { len = 0.5, w = 2.8, d = 2.0, angle = 35 },
	head = { w = 3.6, h = 1.7, len = 2.7, up = 0, fwd = 0.15 },
	arm = { thick = 0.7, x = 1.35, lean = 10, splay = 8, foot = { len = 0.9, w = 1.0, h = 0.3 }, toes = { n = 3, color = "wart" } },
	leg = { angle = 22, thigh = { len = 2.0, w = 1.0, h = 1.5 }, shin = 0.6, foot = { len = 1.6, w = 0.9, h = 0.4 }, toes = { n = 3, len = 0.4, color = "wart" } },
	add = {
		Body = (function()
			local t = { { "box", { 2.2, 1.4, 0.18 }, on = "body", face = "front", uv = { 0, -0.15 }, sink = 0.07, color = "belly" } }
			for _, w in warts do table.insert(t, w) end
			return t
		end)(),
		Head = {
			{ "box", { 3.86, 2.9, 0.3 }, on = "skull", face = "bottom", uv = { 0, 0 }, sink = 0.1, color = "belly" },
			-- brow bumps carrying the eyes
			{ "box", { 1.1, 1.0, 0.8 }, on = "skull", face = "top", uv = { 0.55, 0.45 }, sink = 0.1, color = "base", name = "brow", mirror = true },
			{ "box", { 0.8, 0.48, 0.12 }, on = "brow", face = "front", uv = { 0, 0 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.5, 0.22, 0.08 }, on = "eye", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.12, 0.12, 0.06 }, on = "eye", face = "front", uv = { 0.6, 0.6 }, color = "white", mat = "smooth", mirror = true },
			-- parotoid glands behind the eyes
			{ "box", { 0.7, 1.0, 0.36 }, on = "skull", face = "top", uv = { 0.62, -0.5 }, sink = 0.08, color = "wart", mirror = true },
			-- mouth line and nostrils
			{ "box", { 3.0, 0.12, 0.1 }, on = "skull", face = "front", uv = { 0, -0.45 }, color = "black", mat = "smooth" },
			{ "box", { 0.16, 0.16, 0.08 }, on = "skull", face = "front", uv = { 0.15, 0.55 }, color = "black", mat = "smooth", mirror = true },
			{ "box", { 0.45, 0.45, 0.16 }, on = "skull", face = "top", uv = { 0, 0.1 }, sink = 0.07, color = "wart" },
		},
		LegB = {
			{ "box", { 0.5, 0.5, 0.16 }, on = "thigh", face = "right", uv = { -0.2, 0.2 }, sink = 0.07, color = "wart" },
		},
	},
}
