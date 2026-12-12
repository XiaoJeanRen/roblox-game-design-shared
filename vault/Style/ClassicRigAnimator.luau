--!strict
-- ClassicRigAnimator (prototype, 2026-11-27): game-side animation for models built by ClassicRig.
-- Loads an archetype's published Idle / Walk on a model and switches between them from how the model moves.
-- Framework-neutral ModuleScript: no remotes, no packages. Works on the server (motion replicates to every client)
-- or on a client (local only). Move the model however the game likes (PivotTo, tween, physics): the module only
-- watches the RootPart.
--
--   local Rig = require(path.ClassicRigAnimator)
--   local handle = Rig.attach(model)          -- animation set chosen from model:GetAttribute("Archetype")
--   Rig.attach(model, Rig.Sets.Quadruped, { walkAt = 1 })
--   handle.destroy()                          -- or Rig.detach(model); models that are destroyed detach themselves
--
-- Walk speed follows the model: one walk loop moves the body about 4 x legLength x sin(swing), so the track is
-- sped up or slowed down until the feet roughly keep pace with the ground (stops most foot sliding).
--
-- Actions (2026-12-03): one-shots on top of Idle / Walk at priority Action (attack, summoned, downed).
--   handle.action("AttackBite")          -- plays once and blends back into Idle / Walk
--   handle.action("Downed", true)        -- hold: stays on its last frame until handle.stopAction("Downed")
-- Their tracks load on first use. An action whose id is still "" (not published) is played in Studio from the
-- KeyframeSequence ReplicatedStorage.ClassicRigAnims.<Archetype><Action>; in a live game it is skipped.
--
-- Overlays (2026-12-05): a small set for extra bones the archetype's animations do not key (a hydra's two side
-- necks). Chosen from model:GetAttribute("Overlay"). Its Loop always plays; an overlay action plays together
-- with the archetype action of the same name (handle.action / stopAction need no change). An overlay keys only
-- its own bones, so it never fights the archetype's tracks. Unpublished ("") ones preview in Studio from
-- ReplicatedStorage.ClassicRigAnims.Overlay<Overlay><Name> and are skipped in a live game.
local ContentProvider = game:GetService("ContentProvider")
local KeyframeSequenceProvider = game:GetService("KeyframeSequenceProvider")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

export type AnimSet = {
	Actions: { [string]: string }?, -- action name -> published id ("" = not published yet)
	Calm: string?, -- a calmer Idle played instead of Idle ("" = not published yet: Studio preview, else Idle)
	Fidgets: { string }?, -- names in Actions played now and then while the model stands (Options.fidgets)
	Idle: string, -- published animation ids, owned by the creator that owns the game
	Walk: string,
	walkCycle: number, -- seconds of one Walk loop at speed 1
	swing: number?, -- walking legs: degrees a leg swings each way in Walk
	legBone: string?, -- walking legs: a leg bone that exists on every model of the archetype
	stride: number?, -- hoppers: distance one loop covers, in spec units (x Model:GetScale() = studs); replaces swing / legBone
}
export type Overlay = {
	Loop: string, -- published id ("" = not published yet)
	Actions: { [string]: string }, -- archetype action name -> the overlay's animation played with it
}
export type Options = {
	walkAt: number?, -- studs per second above which the model counts as walking (default 0.4)
	fade: number?, -- seconds to blend between Idle and Walk (default 0.2)
	matchStride: boolean?, -- false = always play Walk at speed 1 (default true)
	maxRate: number?, -- fastest Walk playback when matching stride (default 3); raise it for creatures that sprint
	fidgets: { number }?, -- { min, max } seconds between fidgets (AnimSet.Fidgets); nil = none
	-- the model's own travel speed in studs per second, asked every step; nil = measured from the RootPart
	-- (which also counts every shake and push the game adds to the drawn model)
	speed: (() -> number)?,
}
export type Handle = {
	model: Model,
	destroy: () -> (),
	isWalking: () -> boolean,
	walkSpeed: () -> number,
	action: (name: string, hold: boolean?, from: number?) -> boolean, -- false = this model has no such action
	stopAction: (name: string, fade: number?) -> (),
}

type Entry = {
	animator: Animator,
	archetype: string,
	set: AnimSet,
	actions: { [string]: AnimationTrack },
	held: AnimationTrack?, -- an action waiting on its last frame
	overlay: Overlay?,
	overlayName: string,
	overlayLoop: AnimationTrack?,
	overlayActions: { [string]: AnimationTrack },
	overlayHeld: AnimationTrack?, -- an overlay action waiting on its last frame
	fidgets: { number }?, -- { min, max } seconds between fidgets
	fidget: AnimationTrack?, -- the fidget playing now
	nextFidget: number, -- os.clock() of the next one
	root: BasePart,
	speedOf: (() -> number)?,
	idle: AnimationTrack,
	walk: AnimationTrack,
	last: Vector3,
	speed: number,
	walking: boolean,
	natural: number,
	rate: number,
	walkAt: number,
	fade: number,
	matchStride: boolean,
	maxRate: number,
	conn: RBXScriptConnection,
}

local Rig = {}

-- Published sets. Asset ids are per creator: publish the animations under your own account or group (the
-- roblox-classic-rig / roblox-plate-creatures skills explain how) and paste the ids here. "" = not published yet:
-- Studio previews it from the KeyframeSequences in ReplicatedStorage.ClassicRigAnims; in a live game an unpublished
-- action / Calm / overlay is skipped, and an unpublished Idle or Walk makes Rig.attach error.
-- Keys: the vault's Style/ClassicRigs/<Archetype>Anims.luau. The published copies were smooth bakes of those keys
-- (R.smoothSequence), except the calm idles and the SideNecks loop.
Rig.Sets = {
	Quadruped = {
		Idle = "",
		Walk = "",
		walkCycle = 0.8,
		swing = 28,
		legBone = "LegFR",
		-- actions published 2026-12-03
		Actions = {
			AttackBite = "",
			AttackRam = "",
			AttackSlam = "",
			Summoned = "", -- 2 s version
			Downed = "",
			FidgetLook = "", -- idle set published 2026-12-03
			FidgetShake = "",
			FidgetSniff = "",
		},
		Calm = "",
		Fidgets = { "FidgetLook", "FidgetShake", "FidgetSniff" },
	} :: AnimSet,
	Biped = {
		Idle = "",
		Walk = "",
		walkCycle = 0.7,
		swing = 30,
		legBone = "LegR",
		Actions = {
			AttackPeck = "",
			AttackSwing = "", -- bipeds with arms (sword, fist, claws), published 2026-12-05
			Summoned = "", -- 2 s version
			Downed = "",
			FidgetLook = "", -- idle set published 2026-12-03
			FidgetShake = "",
			FidgetStretch = "",
		},
		Calm = "",
		Fidgets = { "FidgetLook", "FidgetShake", "FidgetStretch" },
	} :: AnimSet,
	Hopper = {
		Idle = "",
		Walk = "", -- one hop per loop
		walkCycle = 0.7,
		stride = 4.0,
		Actions = {
			AttackButt = "",
			Summoned = "", -- 2 s version
			Downed = "",
			FidgetLook = "", -- idle set published 2026-12-03
			FidgetEars = "",
			FidgetShake = "",
		},
		Calm = "",
		Fidgets = { "FidgetLook", "FidgetEars", "FidgetShake" },
	} :: AnimSet,
	-- published 2026-12-01
	Flyer = {
		Idle = "",
		Walk = "", -- flying beat
		walkCycle = 0.5,
		stride = 3.0,
		Actions = {
			AttackSwoop = "",
			Summoned = "", -- 2 s version
			Downed = "",
			FidgetLook = "", -- idle set published 2026-12-03
			FidgetDip = "",
			FidgetShake = "",
		},
		-- no Calm: the hover Idle has no head turning
		Fidgets = { "FidgetLook", "FidgetDip", "FidgetShake" },
	} :: AnimSet,
	Insect = {
		Idle = "",
		Walk = "",
		walkCycle = 0.5,
		swing = 17,
		legBone = "LegAR",
		Actions = {
			AttackStab = "",
			Summoned = "", -- 2 s version
			Downed = "",
			FidgetLook = "", -- idle set published 2026-12-03
			FidgetLegs = "",
			FidgetShake = "",
		},
		Calm = "",
		Fidgets = { "FidgetLook", "FidgetLegs", "FidgetShake" },
	} :: AnimSet,
	-- A reared snake (2026-12-06): Body -> Neck -> Neck2 -> Head -> Jaw, HoodL / HoodR, Tail .. TailN.
	-- Keys: the vault Style/ClassicRigs/SerpentAnims.luau. Published 2026-12-06 as smooth copies
	-- (R.smoothSequence), owner's yes.
	Serpent = {
		Idle = "",
		Walk = "",
		walkCycle = 1.0,
		stride = 8.4, -- one tail wave per loop: at this speed the wave stands still on the ground
		Actions = {
			AttackStrike = "",
			Summoned = "",
			Downed = "",
			FidgetLook = "",
			FidgetHiss = "",
		},
		Fidgets = { "FidgetLook", "FidgetHiss" },
	} :: AnimSet,
} :: { [string]: AnimSet }

-- Overlay sets (ids per creator, as above). Keys: the vault's Style/ClassicRigs/<Overlay>Anims.luau.
Rig.Overlays = {
	-- two extra neck chains on a Quadruped (NeckL/R -> Neck2L/R -> HeadL/R -> JawL/R): a hydra
	SideNecks = {
		-- published 2026-12-05
		Loop = "",
		Actions = {
			AttackBite = "",
			Summoned = "",
			Downed = "",
		},
	},
} :: { [string]: Overlay }

local entries: { [Model]: Entry } = {}
local heartbeat: RBXScriptConnection? = nil

local function track(animator: Animator, id: string): AnimationTrack
	local a = Instance.new("Animation")
	a.AnimationId = id
	return animator:LoadAnimation(a)
end

-- Studs per second at which the moving loop plays at speed 1 on this model.
local naturalOf

-- Height of the hip joint above the model's lowest point, in studs (follows Model:ScaleTo).
local function legLength(model: Model, legBone: string): number
	local cf, size = model:GetBoundingBox()
	local bottom = cf.Position.Y - size.Y / 2
	for _, d in model:GetDescendants() do
		if d:IsA("Motor6D") and d.Name == legBone and d.Part0 then
			return math.max(0.1, (d.Part0.CFrame * d.C0).Position.Y - bottom)
		end
	end
	return math.max(0.1, size.Y * 0.4)
end

function naturalOf(model: Model, set: AnimSet): number
	if set.stride then return set.stride * model:GetScale() / set.walkCycle end
	return 4 * legLength(model, set.legBone or "LegFR") * math.sin(math.rad(set.swing or 28)) / set.walkCycle
end

-- Studio only: temporary ids of the unpublished action sequences kept in the place.
local previewIds: { [string]: string } = {}
local function previewId(name: string): string?
	if not RunService:IsStudio() then return nil end
	if previewIds[name] == nil then
		local folder = ReplicatedStorage:FindFirstChild("ClassicRigAnims")
		local ks = folder and folder:FindFirstChild(name)
		previewIds[name] = if ks and ks:IsA("KeyframeSequence") then KeyframeSequenceProvider:RegisterKeyframeSequence(ks) else ""
	end
	return if previewIds[name] ~= "" then previewIds[name] else nil
end

local function actionTrack(e: Entry, name: string): AnimationTrack?
	local have = e.actions[name]
	if have then return have end
	local id = e.set.Actions and e.set.Actions[name]
	if id == nil then return nil end
	if id == "" then
		local temp = previewId(e.archetype .. name)
		if temp == nil then return nil end
		id = temp
	end
	local a = Instance.new("Animation")
	a.AnimationId = id
	local t = e.animator:LoadAnimation(a)
	t.Priority = Enum.AnimationPriority.Action
	t.Looped = false
	e.actions[name] = t
	return t
end

local function overlayTrack(e: Entry, name: string): AnimationTrack?
	local have = e.overlayActions[name]
	if have then return have end
	local id = e.overlay and e.overlay.Actions[name]
	if id == nil then return nil end
	if id == "" then
		local temp = previewId("Overlay" .. e.overlayName .. name)
		if temp == nil then return nil end
		id = temp
	end
	local t = track(e.animator, id)
	t.Priority = Enum.AnimationPriority.Action
	t.Looped = false
	e.overlayActions[name] = t
	return t
end

local function step(dt: number)
	if dt <= 0 then return end
	for model, e in entries do
		if model.Parent == nil then
			continue -- not in the world (a creature parked in another area): nothing to drive
		end
		local held = e.held
		if held and held.Length > 0 and held.TimePosition >= held.Length - 0.05 then
			held:AdjustSpeed(0) -- wait on the last frame
			e.held = nil
		end
		local overlayHeld = e.overlayHeld
		if overlayHeld and overlayHeld.Length > 0 and overlayHeld.TimePosition >= overlayHeld.Length - 0.05 then
			overlayHeld:AdjustSpeed(0)
			e.overlayHeld = nil
		end
		-- fidgets: one now and then while it stands with nothing else playing; walking cuts one short
		if e.fidgets then
			local fidget = e.fidget
			if fidget and not fidget.IsPlaying then
				e.fidget = nil
			elseif fidget and e.walking then
				fidget:Stop(0.15)
				e.fidget = nil
			elseif fidget == nil and not e.walking and os.clock() >= e.nextFidget then
				e.nextFidget = os.clock() + e.fidgets[1] + math.random() * (e.fidgets[2] - e.fidgets[1])
				local busy = false
				for _, t in e.actions do
					if t.IsPlaying then
						busy = true
						break
					end
				end
				local names = e.set.Fidgets
				if not busy and names and #names > 0 then
					local t = actionTrack(e, names[math.random(#names)])
					if t then
						t:Play(0.25, 1, 1)
						e.fidget = t
					end
				end
			end
		end
		local pos = e.root.Position
		local d = pos - e.last
		e.last = pos
		local now = if e.speedOf then e.speedOf() else Vector3.new(d.X, 0, d.Z).Magnitude / dt
		e.speed += (now - e.speed) * math.min(1, dt * 10) -- smooth single-frame jumps
		if not e.walking and e.speed > e.walkAt then
			e.walking = true
			e.walk:Play(e.fade)
		elseif e.walking and e.speed < e.walkAt * 0.6 then
			e.walking = false
			e.walk:Stop(e.fade)
		end
		if e.walking and e.matchStride then
			e.rate = math.clamp(e.speed / e.natural, 0.35, e.maxRate)
			e.walk:AdjustSpeed(e.rate)
		end
	end
end

function Rig.detach(model: Model)
	local e = entries[model]
	if not e then return end
	entries[model] = nil
	e.conn:Disconnect()
	e.idle:Stop(0)
	e.walk:Stop(0)
	e.idle:Destroy()
	e.walk:Destroy()
	for _, t in e.actions do
		t:Stop(0)
		t:Destroy()
	end
	for _, t in e.overlayActions do
		t:Stop(0)
		t:Destroy()
	end
	if e.overlayLoop then
		e.overlayLoop:Stop(0)
		e.overlayLoop:Destroy()
	end
	if next(entries) == nil and heartbeat then
		heartbeat:Disconnect()
		heartbeat = nil
	end
end

function Rig.attach(model: Model, set: AnimSet?, options: Options?): Handle
	Rig.detach(model)
	local archetype = model:GetAttribute("Archetype")
	local chosen: AnimSet? = set or (if typeof(archetype) == "string" then Rig.Sets[archetype] else nil)
	if not chosen then
		error(("ClassicRigAnimator: no published animation set for '%s' (archetype '%s')"):format(model.Name, tostring(archetype)), 2)
	end
	local root = model.PrimaryPart
	local controller = model:FindFirstChildWhichIsA("AnimationController")
	local animator = controller and controller:FindFirstChildWhichIsA("Animator")
	if not root or not animator then
		error(("ClassicRigAnimator: '%s' has no PrimaryPart or no AnimationController.Animator"):format(model.Name), 2)
	end
	local opts: Options = options or {}
	local idleId = chosen.Idle
	if chosen.Calm ~= nil then
		local calm = if chosen.Calm ~= "" then chosen.Calm else previewId((if typeof(archetype) == "string" then archetype else "") .. "IdleCalm")
		idleId = calm or idleId
	end
	-- a set whose Idle / Walk are not published yet ("") plays them in Studio from the sequences in the place
	local archName = if typeof(archetype) == "string" then archetype else ""
	local walkId = chosen.Walk
	if idleId == "" then idleId = previewId(archName .. "Idle") or "" end
	if walkId == "" then walkId = previewId(archName .. "Walk") or "" end
	if idleId == "" or walkId == "" then
		error(("ClassicRigAnimator: the Idle / Walk of archetype '%s' are not published"):format(archName), 2)
	end
	local idle, walk = track(animator, idleId), track(animator, walkId)
	idle:Play(0, 1, 0.9 + math.random() * 0.2) -- a little faster or slower each: a group drifts out of step
	local overlayName = model:GetAttribute("Overlay")
	local overlay: Overlay? = if typeof(overlayName) == "string" then Rig.Overlays[overlayName] else nil
	local overlayLoop: AnimationTrack? = nil
	if overlay and typeof(overlayName) == "string" then
		local loopId = if overlay.Loop ~= "" then overlay.Loop else previewId("Overlay" .. overlayName .. "Loop")
		if loopId then
			local t = track(animator, loopId)
			t.Priority = Enum.AnimationPriority.Idle
			t.Looped = true
			t:Play(0, 1, 0.9 + math.random() * 0.2)
			overlayLoop = t
		end
	end
	local entry: Entry = {
		animator = animator,
		archetype = if typeof(archetype) == "string" then archetype else "",
		set = chosen,
		actions = {},
		held = nil,
		overlay = overlay,
		overlayName = if typeof(overlayName) == "string" then overlayName else "",
		overlayLoop = overlayLoop,
		overlayActions = {},
		overlayHeld = nil,
		fidgets = opts.fidgets,
		fidget = nil,
		nextFidget = os.clock() + (if opts.fidgets then opts.fidgets[1] * math.random() + math.random() * opts.fidgets[2] else 0),
		root = root,
		speedOf = opts.speed,
		idle = idle,
		walk = walk,
		last = root.Position,
		speed = 0,
		walking = false,
		natural = naturalOf(model, chosen),
		rate = 1,
		walkAt = opts.walkAt or 0.4,
		fade = opts.fade or 0.2,
		matchStride = opts.matchStride ~= false,
		maxRate = opts.maxRate or 3,
		conn = model.Destroying:Connect(function()
			Rig.detach(model)
		end),
	}
	entries[model] = entry
	if not heartbeat then heartbeat = RunService.Heartbeat:Connect(step) end
	return {
		model = model,
		destroy = function()
			Rig.detach(model)
		end,
		isWalking = function()
			return entry.walking
		end,
		walkSpeed = function()
			return entry.rate
		end,
		action = function(name: string, hold: boolean?, from: number?): boolean
			if entries[model] ~= entry then return false end
			-- out of the world (parked): a track loaded now would never get its asset and stay broken
			if not model:IsDescendantOf(game) then return false end
			local t = actionTrack(entry, name)
			if t == nil then return false end
			-- one action at a time: the new one takes over from any other
			for other, track in entry.actions do
				if other ~= name and track.IsPlaying then track:Stop(0.1) end
			end
			entry.fidget = nil
			t:Play(0.06, 1, 1)
			t.TimePosition = from or 0 -- `from`: join an action another model of this creature already started
			entry.held = if hold then t else nil
			-- the overlay's part of this action (extra bones), in step with it
			for other, track in entry.overlayActions do
				if other ~= name and track.IsPlaying then track:Stop(0.1) end
			end
			entry.overlayHeld = nil
			local o = overlayTrack(entry, name)
			if o then
				o:Play(0.06, 1, 1)
				o.TimePosition = from or 0
				entry.overlayHeld = if hold then o else nil
			end
			return true
		end,
		stopAction = function(name: string, fade: number?)
			local t = entry.actions[name]
			if t then
				if entry.held == t then entry.held = nil end
				t:Stop(fade or 0.2)
			end
			local o = entry.overlayActions[name]
			if o then
				if entry.overlayHeld == o then entry.overlayHeld = nil end
				o:Stop(fade or 0.2)
			end
		end,
	}
end

-- Fetches a published action of the model's archetype ahead of time, so its first play starts on the frame it
-- is asked for (a first load takes a few tenths of a second). Returns at once.
function Rig.preload(model: Model, name: string)
	local archetype = model:GetAttribute("Archetype")
	local set = if typeof(archetype) == "string" then Rig.Sets[archetype] else nil
	local id = set and set.Actions and set.Actions[name]
	local overlayName = model:GetAttribute("Overlay")
	local overlay = if typeof(overlayName) == "string" then Rig.Overlays[overlayName] else nil
	local overlayId = overlay and overlay.Actions[name]
	if overlayId and overlayId ~= "" then
		task.spawn(function()
			local a = Instance.new("Animation")
			a.AnimationId = overlayId
			pcall(function()
				ContentProvider:PreloadAsync({ a })
			end)
			a:Destroy()
		end)
	end
	if id == nil or id == "" then return end
	task.spawn(function()
		local a = Instance.new("Animation")
		a.AnimationId = id
		pcall(function()
			ContentProvider:PreloadAsync({ a })
		end)
		a:Destroy()
	end)
end

-- Studs per second at which Walk plays at speed 1 on this model (useful for picking a wander speed).
function Rig.naturalSpeed(model: Model, set: AnimSet?): number
	local archetype = model:GetAttribute("Archetype")
	local chosen = set or (if typeof(archetype) == "string" then Rig.Sets[archetype] else nil)
	if not chosen then return 0 end
	return naturalOf(model, chosen)
end

return Rig
