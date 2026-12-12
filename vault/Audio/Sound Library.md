---
type: reference
---

# Sound Library

Sounds the owner has listened to and approved. All are free Creator Store audio. The Luau block below is the
**single source of truth**: to add or remove a sound, edit the `LIBRARY` table there.

## How to use
- When the owner needs sounds (new game, or replacing sounds in an existing one): run the script below with
  Studio MCP `execute_luau` in **Edit**. It rebuilds `SoundService.SoundLibrary` with one folder per tier and
  returns a list. Sounds that fail to load (moderated / removed) are reported and left out.
- The owner previews each Sound in Studio (select it, Properties > Preview) and says which to use.
- After picking, delete `SoundService.SoundLibrary` (it is a picking tray, not part of the game).
- Tiers are explained in [[Sound Rules]]. Names end with the measured length.

## Installer script
```lua
local SoundService = game:GetService("SoundService")

-- { tier, name, assetId }   tier: 1 Constant, 2 Frequent, 3 Occasional, 4 Milestone
local LIBRARY = {
	{ 1, "Tick Sound", 75290320204186 },
	{ 1, "TickSFX V4", 137872392480008 },
	{ 1, "UI Click 2", 116080744084010 },
	{ 1, "UI Clicks Hover", 139719503904449 },
	{ 1, "ui simple button click", 88442833509532 },
	{ 1, "Pop Sound Effect", 140323850218372 },
	{ 1, "bubble pop", 132948338000932 },
	{ 1, "cartoon pop", 6586979979 },
	{ 1, "popHi", 140515349341063 },
	{ 2, "1 tick", 140206660137491 },
	{ 2, "Pop Up Sound", 106879573498735 },
	{ 2, "Roblox UI Bright Click", 15675059323 },
	{ 2, "UI_click", 122835655736085 },
	{ 2, "ui bubble click", 77120543307812 },
	{ 2, "success C", 88777016324165 },
	{ 3, "Tick", 137727855471828 },
	{ 3, "UI Click 1", 87437544236708 },
	{ 3, "ui menu click 03", 139804904213958 },
	{ 3, "Success A", 124743961969068 },
	{ 3, "Success Correct", 135165335432475 },
	{ 3, "SuccessSfx", 136993031050456 },
	{ 3, "badge earned", 114941766588264 },
	{ 3, "cash reward", 104003605923230 },
	{ 3, "Key Jingle", 98951520319300 },
	{ 3, "levelup_sfx", 98785419586527 },
	{ 3, "LevelUp C", 120374265837254 },
	{ 4, "UI levelup", 105625891237078 },
	{ 4, "Chime SFX", 81933188942245 },
	{ 4, "victory sounds", 74143057061450 },
	{ 4, "Correct Ding", 100767074657294 },
	{ 4, "levelup A", 91919995512968 },
	{ 4, "Goal Success", 127613720380706 },
	{ 4, "Rewards", 96102213526905 },
	{ 4, "Double Ding Reverb", 107978604605265 },
	{ 4, "bell jingle", 116968929570638 },
	{ 4, "jingle chime positive", 99980076888596 },
	{ 4, "Quest Rewards", 119804136935260 },
	{ 4, "Marimba bloop", 106145041472451 },
	{ 4, "Success B", 115778296381875 },
	{ 4, "Announcement Chime", 138718776377217 },
	{ 4, "Reward audio 2", 113890702074571 },
	{ 4, "LevelUp D", 85188102085028 },
	{ 4, "Rewards Next Tier", 134821092416328 },
	{ 4, "Reward Claim", 80854650043151 },
}
local TIERS = { "1 Constant", "2 Frequent", "3 Occasional", "4 Milestone" }

local old = SoundService:FindFirstChild("SoundLibrary")
if old then old:Destroy() end
local root = Instance.new("Folder")
root.Name = "SoundLibrary"
local folders = {}
for i, name in ipairs(TIERS) do
	local f = Instance.new("Folder")
	f.Name = name
	f.Parent = root
	folders[i] = f
end
local sounds = {}
for _, e in ipairs(LIBRARY) do
	local s = Instance.new("Sound")
	s.Name = e[2]
	s.SoundId = "rbxassetid://" .. e[3]
	s.Volume = 0.5
	s.Parent = folders[e[1]]
	table.insert(sounds, s)
end
root.Parent = SoundService

local t0 = os.clock()
while os.clock() - t0 < 10 do
	local all = true
	for _, s in ipairs(sounds) do
		if not s.IsLoaded then all = false end
	end
	if all then break end
	task.wait(0.25)
end

local out = {}
for _, s in ipairs(sounds) do
	if s.IsLoaded and s.TimeLength > 0 then
		table.insert(out, string.format("%s | %s | %.2fs | %s", s.Parent.Name, s.Name, s.TimeLength, s.SoundId))
		s.Name = string.format("%s (%.2fs)", s.Name, s.TimeLength)
	else
		table.insert(out, "FAILED TO LOAD | " .. s.Name .. " | " .. s.SoundId)
		s:Destroy()
	end
end
for _, f in ipairs(folders) do
	if #f:GetChildren() == 0 then f:Destroy() end
end
table.sort(out)
return "SoundLibrary: " .. #out .. " entries\n" .. table.concat(out, "\n")
```

## Rejected (don't offer again)
| Sound | Id | Owner's reason |
|---|---|---|
| Synth Sparkle Tone High Pitch Bell Tone Ding (Pro Sound Effects) | 9126073001 | too flat |
| LevelUp (Crazyblox) | 983016958 | none given |
| levelup (UltimateCandyCan) | 89866353308435 | none given |
| snd_levelup | 79427471225161 | none given |

## Gaps
- No loops, ambience or music yet.
- The owner approved this batch as "basically all fine" without assigning uses; treat it as a pool to pick from,
  not as per-event recommendations.

## Changelog
- 2026-11-28: first batch, 22 sounds approved from a 23-sound audition.
- 2026-11-28: second batch (milestone search), 22 of 25 approved: 18 in tier 4, and 4 that measured under 1.2 s
  filed in tier 3. Library total 44.

## Related
- [[Audio]]
- [[Sound Rules]]
- [[Sound Tools]]
