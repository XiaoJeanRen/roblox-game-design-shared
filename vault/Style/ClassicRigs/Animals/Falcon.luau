-- Falcon (v1, 2026-11-27): Flyer template, peregrine. Slate-blue back, wings and tail, cream chest barred with thin
-- dark rows (a loop), dark hood with cream cheeks and a dark "moustache" stripe under the eye, yellow eye ring,
-- short dark hooked beak with a yellow cere, sharply pointed swept-back wings (tip bone set back, narrowing end),
-- yellow feet.
local body = {
	-- cream bib on the chest front below the head, with two bar rows
	{ "box", { 1.18, 0.8, 0.14 }, on = "body", face = "front", uv = { 0, -0.45 }, sink = 0.07, color = "cream", name = "bib" },
	{ "box", { 0.3, 0.1, 0.1 }, on = "bib", face = "front", uv = { 0.45, -0.1 }, sink = 0.05, color = "bar", mirror = true },
	{ "box", { 0.3, 0.1, 0.1 }, on = "bib", face = "front", uv = { 0, -0.55 }, sink = 0.05, color = "bar" },
}
-- barred chest: thin rows on the belly underside and sides, staggered
for i, v in { -0.7, -0.4, -0.1, 0.2, 0.5 } do
	local off = (i % 2 == 0) and 0.2 or -0.2
	table.insert(body, { "box", { 0.42, 0.1, 0.1 }, on = "belly", face = "bottom", uv = { off + 0.35, v }, sink = 0.05, color = "bar" })
	table.insert(body, { "box", { 0.42, 0.1, 0.1 }, on = "belly", face = "bottom", uv = { off - 0.35, v }, sink = 0.05, color = "bar" })
	table.insert(body, { "box", { 0.32, 0.1, 0.1 }, on = "belly", face = "right", uv = { -v, -0.2 + ((i % 2 == 0) and 0.12 or 0) }, sink = 0.05, color = "bar", mirror = true })
end

return {
	archetype = "Flyer",
	name = "Falcon",
	scale = 0.85,
	palette = { base = "3D3F46", hood = "181614", cream = "EFE3C6", bar = "4A3F36", yellow = "F2C230", tipc = "24262C", beak = "3C4250", black = "141416" },
	body = { len = 2.6, w = 1.5, h = 1.5, float = 3.0, belly = { color = "cream", h = 0.5 } },
	head = { len = 1.2, w = 1.3, h = 1.2, up = 0.3, color = "hood", beak = { len = 0.55, w = 0.4, h = 0.4, v = 0.0, color = "beak" } },
	wing = { span = 2.0, chord = 1.25, t = 0.18, at = 0.35, v = 0.3, back = 0.1, tip = { span = 2.1, chord = 0.85, back = 0.55, color = "tipc" } },
	tail = { len = 1.2, w = 0.9, t = 0.2, up = 0.15 },
	feet = { len = 0.5, t = 0.2, color = "yellow", at = 0.75 },
	add = {
		Body = body,
		Head = {
			-- cream cheek / throat on the lower front and both sides
			{ "box", { 0.8, 0.36, 0.14 }, on = "skull", face = "front", uv = { 0, -0.66 }, sink = 0.07, color = "cream", name = "throat" },
			{ "box", { 0.7, 0.45, 0.14 }, on = "skull", face = "right", uv = { -0.2, -0.45 }, sink = 0.07, color = "cream", name = "cheek", mirror = true },
			-- moustache stripe under the eye, front and side
			{ "box", { 0.18, 0.5, 0.2 }, on = "skull", face = "front", uv = { 0.62, -0.42 }, sink = 0.08, color = "hood", mirror = true },
			{ "box", { 0.18, 0.5, 0.2 }, on = "skull", face = "right", uv = { -0.65, -0.42 }, sink = 0.08, color = "hood", mirror = true },
			-- yellow eye ring with the eye on it
			{ "box", { 0.4, 0.4, 0.1 }, on = "skull", face = "front", uv = { 0.65, 0.38 }, color = "yellow", mat = "smooth", name = "ring", mirror = true },
			{ "box", { 0.24, 0.24, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, sink = 0.04, color = "cream", mat = "smooth", mirror = true },
			-- yellow cere round the beak root, hooked tip under the beak front
			{ "box", { 0.5, 0.5, 0.12 }, { 0, 0, 0.03 }, "yellow", rel = "beak", mat = "smooth" },
			{ "box", { 0.3, 0.2, 0.26 }, on = "beak", face = "bottom", uv = { 0, 0.6 }, sink = 0.08, color = "beak", mat = "smooth" },
		},
		WingTip = {
			-- narrowing point at the outer end, set further back
			{ "box", { 0.8, 0.12, 0.5 }, { 1.2, 0, 0.18 }, "tipc", rel = "wingtip" },
		},
		Tail = {
			{ "box", { 0.98, 0.28, 0.25 }, { 0, 0, 0.5 }, "tipc", rel = "tail" },
		},
	},
}
