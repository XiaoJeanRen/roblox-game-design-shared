-- T-Rex (v1, 2026-11-26): Biped template. Leaning body, knee legs, big head with a jaw bone, tiny arms, two-part tail.
local add = { Body = {}, Head = {}, Tail = {}, Tail2 = {} }
table.insert(add.Body, { "box", { 1.8, 3.6, 0.14 }, on = "body", face = "front", uv = { 0, 0 }, sink = 0.07, color = "belly" })
for _, v in { -0.6, -0.2, 0.2, 0.6 } do
	table.insert(add.Body, { "box", { 0.4, 0.9, 0.9 }, on = "body", face = "back", uv = { 0, v }, sink = 0.45, rot = { 45, 0, 0 }, color = "dark" })
end
for _, v in { -0.4, 0.3 } do
	table.insert(add.Tail, { "box", { 0.36, 0.8, 0.8 }, on = "tail", face = "back", uv = { 0, v }, sink = 0.4, rot = { 45, 0, 0 }, color = "dark" })
end
table.insert(add.Tail2, { "box", { 0.3, 0.7, 0.7 }, on = "tail2", face = "back", uv = { 0, 0.2 }, sink = 0.35, rot = { 45, 0, 0 }, color = "dark" })
-- eyes, brow, nostrils, upper teeth
table.insert(add.Head, { "box", { 0.42, 0.42, 0.08 }, on = "skull", face = "right", uv = { 0.3, 0.4 }, color = "eye", mat = "smooth", name = "eye", mirror = true })
table.insert(add.Head, { "box", { 0.16, 0.3, 0.06 }, on = "eye", face = "right", uv = { 0.1, 0 }, color = "black", mat = "smooth", mirror = true })
table.insert(add.Head, { "box", { 0.5, 0.9, 0.3 }, on = "skull", face = "top", uv = { 0.7, 0.35 }, sink = 0.1, color = "dark", mirror = true })
table.insert(add.Head, { "box", { 0.2, 0.2, 0.08 }, on = "muzzle", face = "front", uv = { 0.5, 0.5 }, color = "dark", mat = "smooth", mirror = true })
for _, v in { 0.75, 0.25, -0.25 } do
	table.insert(add.Head, { "box", { 0.2, 0.22, 0.34 }, on = "muzzle", face = "bottom", uv = { 0.8, v }, sink = 0.08, color = "white", mat = "smooth", mirror = true })
end

return {
	archetype = "Biped",
	name = "TRex",
	scale = 0.88, -- library copy: fits a 16-stud cell (the example in Style/ClassicRigs/ stays at 1)
	palette = { base = "5DA545", dark = "3A7A2C", belly = "DCE9A9", eye = "F5D33B", black = "14161C", white = "FBFBF4", claw = "2E3A22" },
	body = { w = 2.4, h = 4.8, d = 2.8, lean = 68, hipAt = 0.42 },
	leg = { len = 3.6, thick = 1.15, depth = 1.6, out = 0.25, knee = true, shin = 0.7, footLen = 2.2, footH = 0.5, foot = "dark" },
	neck = { len = 2.2, w = 1.9, d = 2.2, angle = 40, rise = 0.2 },
	head = { w = 2.1, h = 2.0, len = 2.6, pitch = 8, up = 0.2, fwd = 0.3,
		muzzle = { w = 1.8, h = 1.3, len = 1.8, v = 0.2, sink = 0.3 },
		jaw = { w = 1.7, h = 0.6, len = 3.2, fwd = 0.35 } },
	arm = { len = 1.3, thick = 0.45, at = 0.82, angle = 35, hand = { size = 0.5, color = "claw" } },
	tail = { len = 3.4, w = 1.7, t = 1.8, angle = 78, seg2 = { len = 3.0, w = 1.0, t = 1.1, angle = 86 } },
	add = add,
}
