--!nonstrict
-- Rebuilds the classic animal library (Workspace.ClassicAnimals) from the files alone (2026-11-27).
-- Every animal in _index.luau is built in its slot from ClassicRigs/Animals/<Name>.luau; an existing model of the
-- same name is replaced. Use after a Studio crash, or to prove the files reproduce the library.
--
-- Usage (robloxstudio execute_luau, Edit; file server on port 34911):
--   local H = game:GetService("HttpService")
--   local function load(f) return assert(loadstring(H:GetAsync("http://127.0.0.1:34911/" .. f .. "?t=" .. os.clock(), true), f))() end
--   return load("ClassicRigs/Animals/_rebuild.luau")(load)                       -- everything
--   return load("ClassicRigs/Animals/_rebuild.luau")(load, { missing = true })   -- only animals not in the place
--   return load("ClassicRigs/Animals/_rebuild.luau")(load, { only = { "Dog" } }) -- named animals
-- Returns one report line per animal. With many animals, run it with { missing = true } again if the call times out.
return function(load, opts)
	opts = opts or {}
	local R = load("ClassicRig.luau")
	local L = load("ClassicRigs/Animals/_lib.luau")
	local index = load("ClassicRigs/Animals/_index.luau")
	local folder, out, built = L.folder(), {}, 0
	for _, e in index do
		local wanted = not opts.only or table.find(opts.only, e.name)
		if wanted and not (opts.missing and folder:FindFirstChild(e.name)) then
			local ok, model, report = pcall(L.buildAt, R, load, e.name, e.slot, e.span)
			table.insert(out, ok and report or (e.name .. " FAILED: " .. tostring(model)))
			if ok then built += 1 end
			task.wait()
		end
	end
	table.insert(out, ("rebuilt %d of %d indexed animals"):format(built, #index))
	return table.concat(out, "\n")
end
