--!strict
-- StaffController: every player's character holds the staff (Config.Staff), and the local character plays its
-- animations (owner 2026-12-03). The staff is put in the hand on each client (the server keeps to data); the
-- animations play on the local character's Animator, which sends them to the other players by itself.
--   Hold       loops on the right arm whenever the character exists
--   Cast       one cast per attack (AttackController): the whole-body one while standing, the upper-body one
--              while walking, at the speed that fits Config.AttackInterval
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local StaffController = {}

local GRIP = "StaffGrip"

local hold: AnimationTrack? = nil
local cast: AnimationTrack? = nil
local castUpper: AnimationTrack? = nil
local humanoid: Humanoid? = nil

local function giveStaff(character: Model)
	local gear = ReplicatedStorage:FindFirstChild("PlayerGear")
	local template = gear and gear:FindFirstChild(Config.Staff.Model)
	local hand = character:WaitForChild("RightHand", 10) :: BasePart? -- R15 only
	if template == nil or hand == nil or character:FindFirstChild(Config.Staff.Model) then
		return
	end
	local staff = (template :: Model):Clone()
	local handle = staff.PrimaryPart
	local grip = handle and handle:FindFirstChild("Grip") :: Attachment?
	local handGrip = hand:WaitForChild("RightGripAttachment", 10) :: Attachment?
	if handle == nil or grip == nil or handGrip == nil then
		return
	end
	local joint = Instance.new("Motor6D")
	joint.Name = GRIP
	joint.Part0, joint.Part1 = hand, handle
	joint.C0, joint.C1 = handGrip.CFrame, grip.CFrame
	joint.Parent = hand
	staff.Parent = character
end

local function load(animator: Animator, id: string): AnimationTrack
	local animation = Instance.new("Animation")
	animation.AnimationId = id
	return animator:LoadAnimation(animation)
end

local function ownCharacter(character: Model)
	hold, cast, castUpper, humanoid = nil, nil, nil, nil
	local hum = character:WaitForChild("Humanoid", 10) :: Humanoid?
	local animator = hum and hum:WaitForChild("Animator", 10) :: Animator?
	if hum == nil or animator == nil then
		return
	end
	humanoid = hum
	local h = load(animator, Config.Staff.Hold)
	-- above every avatar animation pack (their idles and walks go up to Movement / Action), below the casts
	h.Priority = Enum.AnimationPriority.Action
	h.Looped = true
	h:Play(0.2)
	hold = h
	cast = load(animator, Config.Staff.Cast)
	castUpper = load(animator, Config.Staff.CastUpper)
	for _, t in { cast, castUpper } do
		(t :: AnimationTrack).Priority = Enum.AnimationPriority.Action2;
		(t :: AnimationTrack).Looped = false
	end
end

local function watch(player: Player)
	local function added(character: Model)
		task.spawn(giveStaff, character)
		if player == Players.LocalPlayer then
			task.spawn(ownCharacter, character)
		end
	end
	player.CharacterAdded:Connect(added)
	if player.Character then
		added(player.Character)
	end
end

-- Plays one cast on the local character. Returns the seconds until its thrust lands (the moment to show the hit).
function StaffController:Cast(): number
	local speed = Config.Staff.CastLength / Config.AttackInterval
	local hum = humanoid
	local moving = hum ~= nil and hum.MoveDirection.Magnitude > 0.05
	local track = if moving then castUpper else cast
	local other = if moving then cast else castUpper
	if other and other.IsPlaying then
		other:Stop(0.1)
	end
	if track then
		track:Play(0.08, 1, speed)
	end
	return Config.Staff.HitTime / speed
end

-- Whether the local character is standing still (the attack turns it to its target only then).
function StaffController:Standing(): boolean
	local hum = humanoid
	return hum ~= nil and hum.Health > 0 and hum.MoveDirection.Magnitude <= 0.05
end

function StaffController:Start()
	Players.PlayerAdded:Connect(watch)
	for _, player in Players:GetPlayers() do
		watch(player)
	end
end

return StaffController
