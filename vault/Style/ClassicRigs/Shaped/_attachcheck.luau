-- Attachment check (2026-11-28): every jointed bone must touch its parent bone. A limb pushed out with a negative
-- sink, or a thin splayed leg, can float beside the body; the walk check and zscan do not see that.
--
-- Use: local A = load("ClassicRigs/Shaped/_attachcheck.luau")
--      local model, stats = R.build(spec, cf, opts)
--      local loose = A(model, stats)   -- list of "Child(gap)" strings; empty = every bone touches its parent
--
-- With `stats` it tests the boxes the compiler recorded (stats.boxes, exact oriented boxes, separating-axis test,
-- gap tolerance 0.03). Union collision shapes are too coarse for this: a hull or box fidelity union "touches" a
-- floating arm (missed Therizinosaurus). Wedges, cylinders and balls are not in stats.boxes; a bone made only of
-- those is skipped. Without `stats` it falls back to GetPartsInPart on the built unions (coarse).
local function axes(cf)
	return { cf.RightVector, cf.UpVector, cf.LookVector }
end

-- separation distance along the worst axis (<= 0 means overlap) for two oriented boxes
local function gap(a, b)
	local A, B = axes(a.cf), axes(b.cf)
	local ha, hb = a.size / 2, b.size / 2
	local d = b.cf.Position - a.cf.Position
	local test = {}
	for _, x in A do table.insert(test, x) end
	for _, x in B do table.insert(test, x) end
	for _, x in A do
		for _, y in B do
			local c = x:Cross(y)
			if c.Magnitude > 1e-4 then table.insert(test, c.Unit) end
		end
	end
	local worst = -math.huge
	for _, ax in test do
		local ra = math.abs(A[1]:Dot(ax)) * ha.X + math.abs(A[2]:Dot(ax)) * ha.Y + math.abs(A[3]:Dot(ax)) * ha.Z
		local rb = math.abs(B[1]:Dot(ax)) * hb.X + math.abs(B[2]:Dot(ax)) * hb.Y + math.abs(B[3]:Dot(ax)) * hb.Z
		local s = math.abs(d:Dot(ax)) - ra - rb
		if s > worst then worst = s end
	end
	return worst
end

local function boneOf(p)
	if p.Parent:IsA("BasePart") then return p.Parent end
	return p
end

return function(model, stats)
	local loose = {}
	local pairsList = {}
	for _, j in model:GetDescendants() do
		if j:IsA("Motor6D") and j.Part0 and j.Part1 and j.Part0.Name ~= "RootPart" then
			table.insert(pairsList, { child = j.Part1, parent = j.Part0 })
		end
	end
	if stats and stats.boxes then
		-- 1) islands: every box must connect (gap <= 0.03) through other boxes to the body's boxes. Catches a
		-- piece floating inside its own bone (a forearm placed apart from its upper arm).
		local bs = stats.boxes
		local seen, queue = {}, {}
		for i, b in bs do
			if b.bone == "Body" then seen[i] = true table.insert(queue, i) end
		end
		local qi = 1
		while qi <= #queue do
			local i = queue[qi]
			qi += 1
			for k, b in bs do
				if not seen[k] and gap(bs[i], b) <= 0.03 then seen[k] = true table.insert(queue, k) end
			end
		end
		if #queue > 0 then
			for k, b in bs do
				if not seen[k] then table.insert(loose, ("island %s.%s"):format(b.bone, tostring(b.name))) end
			end
		end
		local byBone = {}
		for _, b in stats.boxes do
			byBone[b.bone] = byBone[b.bone] or {}
			table.insert(byBone[b.bone], b)
		end
		for _, p in pairsList do
			local cb, pb = byBone[p.child.Name], byBone[p.parent.Name]
			if cb and pb then
				local best = math.huge
				for _, x in cb do
					for _, y in pb do
						best = math.min(best, gap(x, y))
					end
				end
				if best > 0.03 then table.insert(loose, ("%s(%.2f)"):format(p.child.Name, best)) end
			end
		end
		return loose
	end
	local params = OverlapParams.new()
	params.FilterType = Enum.RaycastFilterType.Include
	params.FilterDescendantsInstances = { model }
	for _, p in pairsList do
		local pieces = { p.child }
		for _, q in p.child:GetChildren() do
			if q:IsA("BasePart") then table.insert(pieces, q) end
		end
		local touch = false
		for _, q in pieces do
			for _, h in workspace:GetPartsInPart(q, params) do
				if boneOf(h) == p.parent then touch = true break end
			end
			if touch then break end
		end
		if not touch then table.insert(loose, p.child.Name) end
	end
	return loose
end
