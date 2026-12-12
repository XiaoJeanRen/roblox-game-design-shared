-- Mosasaur (v1, 2026-11-27): Swimmer template, side-to-side swim. Huge sea lizard: thick dark blue-grey body with a
-- pale belly, a short thick neck-less head with long crocodile jaws (snout + Jaw bone) lined with smooth white teeth,
-- four paddle flippers (front pair = the moving Fin bones, rear pair static boxes), a long two-part tail with a low
-- fin along its top ending in a down-turned fluke (hand-placed in add.Tail2: big lower lobe, small upper lobe).
local body = {
	-- rear paddles: flat plates out of the lower flanks, near the back
	{ "box", { 0.22, 1.0, 0.9 }, on = "belly", face = "bottom", uv = { 0.7, -0.6 }, sink = 0.1, rot = { -25, 0, 0 }, color = "flip", mirror = true },
	-- low ridge along the back
	{ "box", { 0.14, 3.6, 0.25 }, on = "body", face = "top", uv = { 0, -0.1 }, sink = 0.06, color = "flip" },
}
local head = {
	{ "box", { 0.34, 0.3, 0.12 }, on = "skull", face = "right", uv = { 0.35, 0.45 }, color = "eye", mat = "smooth", name = "eye", mirror = true },
	{ "box", { 0.18, 0.18, 0.06 }, on = "eye", face = "right", uv = { 0.15, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
	{ "box", { 0.06, 0.06, 0.09 }, on = "pupil", face = "right", uv = { 0.3, 0.4 }, sink = 0.03, color = "white", mat = "smooth", mirror = true },
	-- nostrils
	{ "box", { 0.12, 0.12, 0.08 }, on = "snout", face = "top", uv = { 0.5, 0.8 }, sink = 0.04, color = "black", mat = "smooth", mirror = true },
}
for _, v in { -0.5, -0.1, 0.3, 0.7 } do -- upper teeth hanging from the snout edges
	table.insert(head, { "box", { 0.08, 0.16, 0.16 }, on = "snout", face = "bottom", uv = { 0.8, v }, sink = 0.08, rot = { 45, 0, 0 }, color = "white", mat = "smooth", mirror = true })
end
local jaw = {}
for _, v in { 0.25, 0.5, 0.75 } do -- lower teeth standing on the jaw edges
	table.insert(jaw, { "box", { 0.08, 0.16, 0.16 }, on = "jaw", face = "top", uv = { 0.8, v }, sink = 0.08, rot = { 45, 0, 0 }, color = "white", mat = "smooth", mirror = true })
end
return {
	archetype = "Swimmer",
	name = "Mosasaur",
	scale = 0.85,
	palette = { base = "3A4048", belly = "D8D3C2", flip = "26303B", eye = "D8B040", black = "0C0D0E", white = "F6F3EA" },
	body = { len = 5.0, w = 1.8, h = 1.6, float = 1.5, belly = { color = "belly", h = 0.35 } },
	head = { len = 1.4, w = 1.3, h = 1.1, up = 0.05,
		snout = { len = 2.3, w = 0.9, h = 0.55, v = 0.05, sink = 0.3 },
		jaw = { len = 3.0, w = 0.86, h = 0.36, fwd = 0.6, color = "belly" } },
	tail = { len = 2.0, w = 1.2, h = 1.1, seg2 = { len = 1.9, w = 0.8, h = 0.7 } },
	fin = { len = 1.4, w = 0.8, t = 0.16, at = 0.2, v = -0.7, droop = 20, sweep = 30, color = "flip" },
	add = {
		Body = body,
		Head = head,
		Jaw = jaw,
		Tail = { { "box", { 0.12, 1.6, 0.25 }, on = "tail", face = "top", uv = { 0, 0 }, sink = 0.05, color = "flip" } },
		Tail2 = {
			{ "box", { 0.18, 1.5, 0.3 }, on = "tail2", face = "top", uv = { 0, 0 }, sink = 0.05, color = "flip" },
			-- down-turned fluke: big lower lobe leaning back, small upper lobe
			{ "box", { 0.16, 1.5, 0.9 }, on = "tail2", face = "back", uv = { 0, -1 }, sink = 0.4, rot = { 30, 0, 0 }, color = "flip" },
			{ "box", { 0.22, 0.6, 0.6 }, on = "tail2", face = "back", uv = { 0, 0.6 }, sink = 0.3, rot = { -30, 0, 0 }, color = "flip" },
		},
	},
}
