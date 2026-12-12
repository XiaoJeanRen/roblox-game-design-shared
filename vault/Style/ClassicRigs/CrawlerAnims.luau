-- Crawler archetype (2026-11-27): fixed bone names and hierarchy + animations shared by every crawler.
-- Required chain: Body -> Head, Body -> Seg1 -> Seg2 -> ... (as many as the model has, up to Seg12). Optional leaf: Jaw.
-- Rest pose: a straight chain on the ground. Pose = {rx, ry, rz, px, py, pz}.
-- The keys are generated: a wave that travels down the chain, one phase step per joint.
--   Walk  (Archetype "Crawler"):  side-to-side slither.   Idle:  holds an S-curve and sways, head raised a little.
--   WalkV (Archetype "CrawlerV"): up-down inching wave.    IdleV: straight body, head looks around, slow ripple.
-- Sequences in the place: CrawlerWalk, CrawlerIdle, CrawlerVWalk, CrawlerVIdle. Not published.
local MAX = 12
local hierarchy = { Body = "RootPart", Head = "Body", Jaw = "Head", Seg1 = "Body" }
for i = 2, MAX do hierarchy["Seg" .. i] = "Seg" .. (i - 1) end

-- f(key, phase 0..1) fills one keyframe; steps + 1 keyframes, the last equal to the first
local function make(length, priority, steps, f)
	local keys = {}
	for k = 0, steps do
		local key = { t = length * k / steps }
		f(key, (k % steps) / steps)
		table.insert(keys, key)
	end
	return { length = length, loop = true, priority = priority, keys = keys }
end
local sin, tau = math.sin, math.pi * 2

return {
	assets = {},
	hierarchy = hierarchy,
	sets = { Crawler = { Walk = "Walk", Idle = "Idle" }, CrawlerV = { Walk = "WalkV", Idle = "IdleV" } },
	anims = {
		Walk = make(1.0, "Movement", 8, function(key, p)
			local step = math.rad(75)
			key.Body = { 0, -13 * sin(tau * p + 0.6), 0 }
			key.Head = { 4, 9 * sin(tau * p + 0.6), 0 }
			for i = 1, MAX do key["Seg" .. i] = { 0, 30 * sin(tau * p - i * step), 0 } end
		end),
		Idle = make(3.2, "Idle", 4, function(key, p)
			local step = math.rad(100)
			key.Body = { 0, -10 + 3 * sin(tau * p), 0 }
			key.Head = { 10 + 4 * sin(tau * p), 8 * sin(tau * p), 0 }
			key.Jaw = { (p == 0.5) and -14 or 0 }
			for i = 1, MAX do key["Seg" .. i] = { 0, 24 * sin(i * step) + 5 * sin(tau * p - i * 0.8), 0 } end
		end),
		WalkV = make(1.0, "Movement", 8, function(key, p)
			local step = math.rad(90)
			key.Body = { 7 * sin(tau * p + 0.8), 0, 0, 0, 0.1, 0 }
			key.Head = { -6 * sin(tau * p + 0.8), 0, 0 }
			for i = 1, MAX do key["Seg" .. i] = { 14 * sin(tau * p - i * step), 0, 0 } end
		end),
		IdleV = make(3.2, "Idle", 4, function(key, p)
			key.Body = { 2 + 2 * sin(tau * p), 0, 0, 0, 0.05, 0 }
			key.Head = { 6 + 5 * sin(tau * p), 12 * sin(tau * p), 0 }
			for i = 1, MAX do key["Seg" .. i] = { 1.5 * sin(tau * p - i * 1.6), 0, 0 } end
		end),
	},
}
