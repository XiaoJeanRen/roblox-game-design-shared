-- Maggot (v1, 2026-11-27): Crawler template, inching (crawl = "inch"). Short fat cream-white grub that grows toward the
-- back (taper > 1 from the first segment), so it is pointed at the head end and blunt at the back. Clear rings in two
-- cream tones, two tiny dark mouth hooks on the small head. No eyes, no legs.
return {
	archetype = "Crawler",
	name = "Maggot",
	crawl = "inch",
	scale = 0.8,
	palette = { base = "F1E8CC", alt = "C9B98E", hook = "1E1612", mouth = "6E5A40" },
	body = { segs = 6, len = 0.68, w = 0.6, h = 0.4, overlap = 0.14, taper = 1.18, taperFrom = 1, alt = "alt" },
	head = { len = 0.42, w = 0.5, h = 0.44, up = 0.05 },
	add = {
		Head = {
			{ "box", { 0.07, 0.2, 0.12 }, on = "skull", face = "front", uv = { 0.3, -0.25 }, sink = 0.04, color = "hook", mat = "smooth", mirror = true },
			{ "box", { 0.2, 0.06, 0.08 }, on = "skull", face = "front", uv = { 0, 0.2 }, sink = 0.03, color = "mouth", mat = "smooth" },
		},
	},
}
