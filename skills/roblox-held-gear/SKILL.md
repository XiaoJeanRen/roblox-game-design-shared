---
name: roblox-held-gear
description: Make an item a Roblox player character holds in its hand (staff, wand, sword, axe, tool, book, torch, shield) in the classic stud / plate look, and the character animations that go with it (hold, cast, swing, any custom R15 animation), end to end - model the item in Blender as plate meshes, pose the animations on an R15 rig in Blender, show the owner, upload, put the item in the hand and play the animations from game code. Use whenever the owner wants the player to hold or carry something ("玩家拿著 / 手持 / 長杖 / 武器 / 法杖 / 劍 / 工具"), wants a custom player animation made in Blender ("做一個攻擊 / 施法 / 揮砍動畫", "用 Blender 做玩家動畫"), wants a Blender R15 animation brought into Roblox, or wants to change, resize or re-time an item or animation made this way - even if they never say "skill". For creatures and minions use roblox-plate-creatures; for worn gear (helmets, vests, backpacks) the vault's Wearable Gear Workflow; for props and scenery roblox-props-blender.
---

# Roblox held gear and its animations

## Requirements

- **Skill `roblox-plate-creatures`** installed beside this one: the item is modelled, exported and assembled with
  its `plates.py`, `assemble.luau` and `serve.mjs`.
- **Blender MCP** (modelling Blender) and a second Blender with an R15 control rig reachable on its MCP add-on
  port (`scripts/bl.mjs`): posing the animations. Without them nothing is modelled or posed.
- **robloxstudio MCP** (`execute_luau`, `eval_client_runtime`, `export_rbxm`): template, keyframes, preview.
- **rat** (the original author's own Open Cloud CLI, not public): the model and animation uploads as written. Without
  it, upload another way (for example Studio MCP `open_cloud_invoke`, see the vault's `Tools/Open Cloud Tools.md`).
- **The Roblox-Game-Design vault** (`<vault>` = the folder in `ROBLOX_VAULT`): the notes named below.
- **node**: `scripts/bl.mjs`, `serve.mjs`.

"The owner" below means the person you are working for.

**Status (2026-12-05): two owner-approved uses**: a staff (`ExampleStaff`) in one project, with three
animations (hold, cast, upper-body cast), and another project's one-arm animal hold (an existing Tool, no model). The route worked first time, but it is one item on one rig: treat the
rules as a starting point, and when one fails on your item fix the item, then fix the rule here (section 8).

The item is a small plate creature with one bone, so the modelling, upload and assembly are those of skill
`roblox-plate-creatures`: **read its SKILL.md first** (design rules, `plates.py`, export, `assemble.luau`,
`serve.mjs`). This skill adds what a held item needs on top: the grip, the game template, the animations and
the game code.

| What | Where |
|---|---|
| Send Python to a second Blender (the animation file) | `scripts/bl.mjs` |
| Viewport stills of chosen frames | `scripts/shots.py` |
| Bake Blender actions to Motor6D transforms | `scripts/bake_r15.py` |
| Build KeyframeSequences in Studio | `scripts/build_keyframes.luau` |
| Studio snippets: template, preview, export and upload | `references/studio.md` |
| The finished example | `examples/ExampleStaff.py` (model), `ExampleStaff_anims.py` (poses), `StaffController.luau` (game code) |
| Rules in the vault | `3D Pipeline/Blender R15 Animation Workflow.md` |

Read first, once per session: the vault's `AI Guide.md`, `Tools/Studio MCP Know-how.md`, `Tools/Open Cloud
Tools.md`, and the project's own hand-over / design note.

## 1. Agree before modelling

One question at a time, in the owner's language. Settle:

1. **What the item is and how it is used**: what the character does with it decides the animations (a staff
   that casts, a sword that swings), and whether there is one item for everyone or several to swap.
2. **Model and animation are two reviews.** Model first, shown and approved; then the animations. The owner
   asked for this order, and a pose cannot be judged on an item that may still change length.
3. **A brief**, for a yes: length in studs next to the 5-stud character (a long staff: about 7; the first build
   at 8.7 read too tall and too thin), the one signature feature (the staff: a horned skull cradling a gem),
   the palette with one accent colour, what glows.
4. **Which animations**: almost always a looping hold plus one action. Ask what the action is timed to (an
   attack interval, a cooldown), because that decides its length.

## 2. Model the item

Follow `roblox-plate-creatures` sections 2-4, with these differences:

- **One bone, with its pivot where the hand holds it.** `rig.bone("Handle", V(0, 0, GRIP_Z))`. The item stands
  upright along z with its foot at z = 0. Everything downstream reads the grip from this pivot, so the grip is
  never a guessed offset in game code.
- **`merge=False`, true size** (`final_scale=1.0`). An item is small: its smooth and neon kinds are worth their
  own meshes (the staff: 3 meshes, 876 triangles, 73 boxes).
- **Thicker than a real one.** Next to a blocky character a realistic shaft reads as a wire: the staff's
  shaft is 0.4-0.46 studs wide with 0.6 knuckles.
- **Keep the hand's place clear and marked**: a plain grip section longer than a hand (about 1 stud) with the
  wrap or bands on it, and nothing sticking out there. Check where bands and knuckles land: they overlapped on
  the first build.
- **Detail on every side.** The player sees the item from behind most of the time, and it turns in the hand.
- The item's **face is +f** in `plates.py` terms, like a creature's front (it comes out as -Z in Roblox): the
  side that points where the character looks when the item is held upright.

Show the Blender renders with the brief's numbers and get a yes before the upload (uploads cannot be deleted).

## 3. Upload, assemble, make the game template

1. Export, upload and assemble exactly as `roblox-plate-creatures` section 5 (`archetype = "Prop"`).
2. Turn the assembled model into a template: `references/studio.md` section 1. Result:
   `ReplicatedStorage.PlayerGear.<Name>`, a Model whose PrimaryPart `Handle` has an Attachment `Grip` at the
   bone pivot; every part unanchored, massless, and not collidable, queryable or touchable.

**The hand joint**: a Motor6D in `RightHand`, `C0 = RightGripAttachment.CFrame`, `C1 = Grip.CFrame`. This is
the standard tool grip, and it is what the preview in Blender must copy: with the arm hanging the item points
forward and its face points down; with the forearm raised to horizontal the item stands upright and faces
forward. Never work out a hand offset by hand: on avatars with other proportions only the attachment is right.

## 4. Pose the animations in Blender

The owner keeps a separate Blender file with an R15 control rig for animation (so far the MrXen0 R15 rig). It
runs beside the modelling Blender on its own port; the Blender MCP only reaches one of them, so talk to the
other with `node scripts/bl.mjs <port> <python file>`. Calls do not share Python state: one file does one whole
job. Leave the owner's own actions, objects and camera as you found them, and do not save their file (say at
the end that it holds unsaved actions).

1. **Learn the rig before posing**, with a probe script: which bones follow the R15 parts (named like them),
   which bones are the controls, what each control's axes do (turn one by 30 degrees and look), where the IK /
   FK switches are. Write what you find at the top of the animation script: the next session needs it.
2. **Put the item in the hand** as a preview object: a joined copy of the item, parented to the hand bone,
   placed by the rule in section 3. The poses are judged with it; it is never exported.
3. **Write the poses as a script, not by hand**: a rest pose dictionary and one line per key pose
   (`examples/ExampleStaff_anims.py`). A script is re-run after every correction, and its numbers are the record.
4. **Look yourself** with `scripts/shots.py` (front and side, the key frames), then show the owner a contact
   sheet of the frames in order.

What the owner corrected, and what worked:

- **Move the whole body, and more than feels right.** Arms alone were rejected ("the waist does not move, the
  motion is too small"). An action needs a wind-up the other way, a turn of the waist and chest, the head
  following, the body's weight shifting (root forward and down in the hit), and the free hand doing something.
  A blocky character's small moves do not read at game camera distance.
- **Legs on IK while the body shifts**, so the feet stay planted and the knees bend by themselves.
- **Timing: fast into the hit, slow out of it.** In a 24-frame (1 s) cast the thrust lands on frame 9 and the
  recovery takes the rest. Evenly spaced keys look like a slide.
- **Make the action as long as the game's interval at normal speed.** The game then plays it at speed
  `length / interval`, so tuning the interval later needs no new animation. First fit the animation to a pace
  that looks good, then ask whether the game's pace should follow (it did: 0.4 s became 1 s, with the damage
  raised to keep the same damage per second).
- **A raised item follows the forearm, not the upper arm.** To lift the item and keep it upright, keep the
  forearm near level (upper + lower arm swing about -90) and roll the hand to stand it straight (`FK_Hand.R` Y,
  positive, about the arm's side angle). An arm raised straight out to the side lays the item flat (training
  pose, 2026-12-05).
- **Note the frame where the hit lands.** The game shows the hit at that moment, not when the action starts.

## 5. From Blender to Roblox

1. **Bake**: `scripts/bake_r15.py` in the animation Blender. Read what it prints: the arms must hang in the rest
   pose, and only `LowerTorso` may slide. Its assumptions are listed at its top; `FACING = "-Y"` is written but
   not yet run on a real rig.
2. **Decide which parts each animation owns** (`only` in `scripts/build_keyframes.luau`):
   - **hold**: the holding arm only, looping. The avatar's own idle and walk keep every other part.
   - **action, standing**: the whole body.
   - **action, moving**: the same action without the root and the legs. A lunge played over a walk slides the
     feet, so the game picks this one while the character walks.
3. **Build** the sequences in Studio: `scripts/build_keyframes.luau` (with `serve.mjs` serving the JSON).
4. **Preview in a playtest before uploading**, and check in numbers: `references/studio.md` section 2. An
   upload cannot be deleted; the preview costs one playtest.
5. **Export and upload**, one sequence per file: `references/studio.md` section 3. Keep the ids in the
   project note and in the game's config.

## 6. Game code

`examples/StaffController.luau` is the whole of it (about 110 lines):

- **Every client puts the item in every character's hand**; the server is not involved. Animations play on the
  local character's Animator only: Roblox sends them to the other players.
- **Priorities are set in code, above the avatar's own animations**: hold = `Action`, actions = `Action2`.
  Avatar animation packs play their idles and walks at up to `Idle` / `Movement`, and a hold at `Idle` loses
  to some of them.
- **One function plays an action and returns the seconds until its hit** (`hit time / speed`, speed =
  `length / interval`). The caller delays the hit feedback and the server call by that.
- A standing character turns to its target; a walking one keeps its walking direction and gets the upper-body
  action.
- Ids, length, hit time: one table in the game's config, never in the controller.
- R15 only: an R6 character has no `RightHand`; the code skips it.

**When the held thing is already a Tool** (seen once, one project 2026-12-05: a caught animal): skip sections 2-3.
Make only the arm-only hold animation and place the item with `Tool.Grip`. With the forearm pointing forward,
`RightGripAttachment` points up, so `Grip = CFrame.new(0, -h, 0)` sits the item upright on the palm, facing forward,
on any avatar. A fixed grip cannot follow a pose that turns the hand far (both hands overhead). The item would then
need its own Motor6D that the animation moves. Ask whether that pose is really wanted first: the owner turned it down.

## 7. Check, then the owner judges

- In a playtest: the item is in the hand, the hold track plays, an action plays once per interval, the hit
  lands, the log has no new errors. Read positions and track states from the client; a contact sheet samples
  about 0.9 s apart, so on a 1-second loop every tile shows the same phase and proves nothing about motion.
- Say plainly what you did not check: the motion by eye, other avatar shapes (the owner's own avatar may be far
  from a block character), phones, a second player's view.
- The owner judges the motion in Studio. Corrections go back to the animation script, then bake, build,
  preview and upload again (a new asset id each time: change the config).

## 8. Keeping this skill right

When the owner corrects an item or an animation, add the correction here as a rule with its reason, in the
section where the next session would have needed it, and update the status line. Rules that hold for any
Blender-to-Roblox animation also go to the vault note `3D Pipeline/Blender R15 Animation Workflow.md`; one
project's ids and numbers stay in that project's note.
