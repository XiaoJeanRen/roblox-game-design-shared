-- Fish (v1, 2026-11-27): Swimmer template, side-to-side swim. A tall, narrow reef fish: orange with white bands
-- edged in black, big side eyes, forked tail fin. First example of the Swimmer archetype.
local add = { Body = {}, Head = {}, Tail = {} }
-- bands wrap the body: a white ring standing 0.07 proud, with a thinner black ring on each edge
for _, z in { -0.75, 0.85 } do
	table.insert(add.Body, { "box", { 1.54, 2.54, 0.55 }, { 0, 0, z }, "white", rel = "body" })
	table.insert(add.Body, { "box", { 1.6, 2.6, 0.12 }, { 0, 0, z - 0.3 }, "black", rel = "body" })
	table.insert(add.Body, { "box", { 1.6, 2.6, 0.12 }, { 0, 0, z + 0.3 }, "black", rel = "body" })
end
return {
	archetype = "Swimmer",
	name = "Fish",
	scale = 0.7,
	palette = { base = "F2761B", white = "FAFAF5", black = "16181D", fin = "E0590B" },
	body = { len = 3.0, w = 1.4, h = 2.4, float = 1.6 },
	head = { len = 1.5, w = 1.3, h = 2.0, snout = { len = 0.5, w = 1.0, h = 1.2, v = -0.15 } },
	tail = { len = 1.1, w = 0.8, h = 1.3 },
	fluke = { span = 2.6, len = 1.1, t = 0.3, fork = 28, color = "fin" },
	fin = { len = 1.0, w = 0.8, t = 0.2, at = 0.25, v = -0.45, droop = 30, sweep = 30, color = "fin" },
	dorsal = { h = 0.8, len = 1.7, t = 0.3, at = 0.5, color = "fin" },
	add = {
		Body = add.Body,
		Head = {
			{ "box", { 0.7, 0.7, 0.1 }, on = "skull", face = "right", uv = { 0.25, 0.3 }, color = "white", mat = "smooth", name = "eye", mirror = true },
			{ "box", { 0.4, 0.4, 0.08 }, on = "eye", face = "right", uv = { 0.2, 0 }, color = "black", mat = "smooth", name = "pupil", mirror = true },
			{ "box", { 0.12, 0.12, 0.06 }, on = "pupil", face = "right", uv = { 0.4, 0.45 }, color = "white", mat = "smooth", mirror = true },
			{ "box", { 0.6, 0.14, 0.08 }, on = "snout", face = "front", uv = { 0, -0.35 }, color = "black", mat = "smooth" },
			{ "box", { 1.44, 2.14, 0.12 }, { 0, 0, 0.45 }, "black", rel = "skull" },
		},
		Tail = {
			{ "box", { 0.94, 1.44, 0.4 }, { 0, 0, 0.1 }, "white", rel = "tail" },
		},
	},
}
