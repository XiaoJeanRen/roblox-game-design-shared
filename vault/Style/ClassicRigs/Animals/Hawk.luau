-- Hawk (v1, 2026-11-27): Flyer template, red-tailed hawk. Brown back, head and broad rounded wings (wide tip bone,
-- little sweep) with two dark bands across each tip, pale cream chest with dark vertical streaks, rust-red fanned
-- tail (a wide fan plate on the tail end with a dark band), yellow cere and a dark hooked beak, yellow feet.
local body = {
	{ "box", { 1.28, 0.85, 0.14 }, on = "body", face = "front", uv = { 0, -0.4 }, sink = 0.07, color = "cream", name = "bib" },
	{ "box", { 0.1, 0.36, 0.1 }, on = "bib", face = "front", uv = { 0.45, -0.1 }, sink = 0.05, color = "streak", mirror = true },
	{ "box", { 0.1, 0.36, 0.1 }, on = "bib", face = "front", uv = { 0, 0.05 }, sink = 0.05, color = "streak" },
}
for i, v in { -0.6, -0.2, 0.2, 0.6 } do
	local off = (i % 2 == 0) and 0.15 or -0.15
	table.insert(body, { "box", { 0.1, 0.34, 0.1 }, on = "belly", face = "bottom", uv = { off + 0.35, v }, sink = 0.05, color = "streak" })
	table.insert(body, { "box", { 0.1, 0.34, 0.1 }, on = "belly", face = "bottom", uv = { off - 0.35, v }, sink = 0.05, color = "streak" })
end

return {
	archetype = "Flyer",
	name = "Hawk",
	scale = 0.95,
	palette = { base = "4A3020", hood = "3E2818", cream = "E6D8BC", streak = "4A3222", yellow = "E8B828", tipc = "3A2618", band = "1E1610", rust = "8A3216", beak = "2A2A30", black = "141416" },
	body = { len = 2.8, w = 1.6, h = 1.6, float = 3.2, belly = { color = "cream", h = 0.5 } },
	head = { len = 1.2, w = 1.35, h = 1.2, up = 0.3, color = "hood", beak = { len = 0.5, w = 0.42, h = 0.42, v = 0.0, color = "beak" } },
	wing = { span = 2.2, chord = 1.6, t = 0.2, at = 0.35, v = 0.3, back = 0.0, tip = { span = 1.6, chord = 1.4, back = 0.1, color = "tipc" } },
	tail = { len = 1.2, w = 1.1, t = 0.2, up = 0.15, color = "rust" },
	feet = { len = 0.5, t = 0.22, color = "yellow", at = 0.75 },
	add = {
		Body = body,
		Head = {
			-- pale brow / eye patch so the eye reads on the dark head
			{ "box", { 0.42, 0.42, 0.1 }, on = "skull", face = "front", uv = { 0.62, 0.35 }, color = "cream", mat = "smooth", name = "ring", mirror = true },
			{ "box", { 0.26, 0.26, 0.1 }, on = "ring", face = "front", uv = { 0, 0 }, sink = 0.05, color = "black", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.08, 0.08, 0.09 }, on = "eye", face = "front", uv = { 0.4, 0.4 }, sink = 0.04, color = "cream", mat = "smooth", mirror = true },
			{ "box", { 0.8, 0.34, 0.14 }, on = "skull", face = "front", uv = { 0, -0.66 }, sink = 0.07, color = "cream", name = "throat" },
			-- yellow cere and the hooked tip
			{ "box", { 0.52, 0.52, 0.12 }, { 0, 0, 0.03 }, "yellow", rel = "beak", mat = "smooth" },
			{ "box", { 0.32, 0.24, 0.26 }, on = "beak", face = "bottom", uv = { 0, 0.6 }, sink = 0.08, color = "beak", mat = "smooth" },
		},
		WingTip = {
			-- rounded end: a slightly shorter-chord cap past the tip, and two dark bands across the feathers
			{ "box", { 0.4, 0.16, 1.1 }, { 0.95, 0, 0 }, "tipc", rel = "wingtip" },
			{ "box", { 0.2, 0.28, 1.48 }, { 0.05, 0, 0 }, "band", rel = "wingtip" },
			{ "box", { 0.2, 0.28, 1.48 }, { 0.55, 0, 0 }, "band", rel = "wingtip" },
		},
		Tail = {
			-- fanned end, wider than the tail root, with a dark band near the end
			{ "box", { 1.7, 0.14, 0.6 }, { 0, 0, 0.45 }, "rust", rel = "tail" },
			{ "box", { 1.78, 0.22, 0.14 }, { 0, 0, 0.5 }, "band", rel = "tail" },
		},
	},
}
