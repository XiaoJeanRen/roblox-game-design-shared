-- Pufferfish (v1, 2026-11-27): Swimmer template, side-to-side swim. Short round yellow-brown body with a cream
-- belly, covered in small dark spikes (45-degree boxes half sunk), big eyes, tiny pouty mouth, tiny fins and tail.
local body, head = {}, {}
local S = { 0.24, 0.24, 0.24 }
local function spike(list, host, face, u, v, rot)
	table.insert(list, { "box", S, on = host, face = face, uv = { u, v }, sink = 0.12, rot = rot, color = "spike", mirror = (face == "right") or nil })
end
for _, u in { -0.55, 0, 0.55 } do
	for _, v in { -0.6, 0, 0.6 } do
		spike(body, "body", "top", u, v, { 45, 0, 0 })
		spike(body, "belly", "bottom", u, v, { 45, 0, 0 })
	end
end
for _, u in { -0.6, 0, 0.6 } do
	for _, v in { 0.55, -0.05 } do
		spike(body, "body", "right", u, v, { 0, 0, 45 })
	end
end
for _, u in { -0.5, 0.5 } do
	spike(head, "skull", "top", u, 0, { 45, 0, 0 })
	-- the flat face gets spikes at its upper corners and cheeks
	spike(head, "skull", "front", u * 1.4, 0.7, { 45, 0, 0 })
	spike(head, "skull", "front", u * 1.4, -0.2, { 45, 0, 0 })
end
-- brown spots on the back
for _, uv in { { -0.5, 0.5 }, { 0.3, 0.15 }, { -0.1, 0.9 }, { 0.75, 0.6 } } do
	table.insert(body, { "box", { 0.3, 0.3, 0.09 }, on = "body", face = "right", uv = { uv[1], uv[2] }, color = "spot", mirror = true })
end
return {
	archetype = "Swimmer",
	name = "Pufferfish",
	scale = 0.85,
	palette = { base = "D6A436", belly = "F2E6B8", spike = "6A4A20", spot = "9C6A2A", fin = "BE8428", lip = "D97E34", black = "111418", white = "F8F8F2" },
	body = { len = 2.2, w = 2.0, h = 2.0, float = 1.4, belly = { color = "belly", h = 0.38 } },
	head = { len = 1.0, w = 1.9, h = 1.9,
		snout = { len = 0.35, w = 0.6, h = 0.45, v = -0.35, sink = 0.3, color = "lip" } },
	tail = { len = 0.5, w = 0.6, h = 0.6 },
	fluke = { span = 1.2, len = 0.55, t = 0.15, fork = 0, color = "fin" },
	fin = { len = 0.55, w = 0.4, t = 0.12, at = 0.12, v = 0, droop = 15, sweep = 35, color = "fin" },
	dorsal = { h = 0.35, len = 0.45, t = 0.15, at = 0.85, shape = "box", color = "fin" },
	add = {
		Body = body,
		Head = (function()
			table.insert(head, { "box", { 0.8, 0.8, 0.2 }, on = "skull", face = "right", uv = { 0.15, 0.3 }, color = "white", mat = "smooth", name = "eye", mirror = true })
			table.insert(head, { "box", { 0.44, 0.44, 0.09 }, on = "eye", face = "right", uv = { 0.25, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true })
			table.insert(head, { "box", { 0.13, 0.13, 0.06 }, on = "pupil", face = "right", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true })
			table.insert(head, { "box", { 0.3, 0.16, 0.09 }, on = "snout", face = "front", uv = { 0, 0 }, color = "black", mat = "smooth" })
			table.insert(head, { "box", { 1.6, 0.7, 0.12 }, on = "skull", face = "bottom", uv = { 0, 0 }, sink = 0.06, color = "belly" })
			table.insert(head, { "box", { 1.6, 0.5, 0.09 }, on = "skull", face = "front", uv = { 0, -0.72 }, color = "belly" })
			return head
		end)(),
	},
}
