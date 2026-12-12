# Bakes actions of an R15 rig in Blender to JSON that scripts/build_keyframes.luau turns into Roblox animations.
# Use (inside the animation Blender, one call):
#   exec(open(r"<skill>\scripts\bake_r15.py").read())
#   bake_all("Roblox_R15", {"Staff_Hold": range(0, 49, 2), "Staff_Cast": range(0, 25)}, r"<exports>\MyAnims.json")
#
# What it writes: for every sampled frame and every R15 part, the Motor6D Transform of the joint that holds that
# part (position x y z, then a row-major 3x3 rotation), in Roblox axes.
#
# What it relies on (check each on a new rig, the script prints what it can):
#   - the armature has one bone per R15 part, named like the part (HumanoidRootPart, LowerTorso, RightUpperArm...)
#     and following the part: on a control rig these are the deform bones, not the controls;
#   - the rig's rest pose is the rest pose of a Roblox R15 character (arms hanging, no joint turned), so a
#     joint's Transform is simply how the child turned relative to its parent since rest;
#   - each of those bones has its head on the joint it turns about (then only LowerTorso reports a position);
#   - the character faces +Y with Z up (FACING below). A Roblox character faces -Z with Y up.
import bpy, json
from mathutils import Matrix

FACING = "+Y"  # "+Y": Roblox (x, y, z) = Blender (x, z, -y).  "-Y": Roblox (x, y, z) = Blender (-x, z, y).
FPS = 24

PARENT = {"LowerTorso": "HumanoidRootPart", "UpperTorso": "LowerTorso", "Head": "UpperTorso"}
for _s in ("Left", "Right"):
    PARENT.update({_s + "UpperArm": "UpperTorso", _s + "LowerArm": _s + "UpperArm", _s + "Hand": _s + "LowerArm",
                   _s + "UpperLeg": "LowerTorso", _s + "LowerLeg": _s + "UpperLeg", _s + "Foot": _s + "LowerLeg"})


def _axes():
    return Matrix(((1, 0, 0), (0, 0, 1), (0, -1, 0))) if FACING == "+Y" else Matrix(((-1, 0, 0), (0, 0, 1), (0, 1, 0)))


def bake(arm, name, frames):
    A = _axes()
    act = bpy.data.actions[name]
    arm.animation_data.action = act
    ad = arm.animation_data
    if hasattr(ad, "action_slot") and ad.action_slot is None and act.slots:  # Blender 4.4+: an action needs its slot
        ad.action_slot = act.slots[0]
    rest = {n: arm.data.bones[n].matrix_local.copy() for n in set(PARENT) | set(PARENT.values())}
    keys = []
    for f in frames:
        bpy.context.scene.frame_set(f)
        bpy.context.view_layer.update()
        moved = {n: arm.pose.bones[n].matrix @ rest[n].inverted() for n in rest}  # rest -> posed, armature space
        poses = {}
        for n, p in PARENT.items():
            T = moved[p].inverted() @ moved[n]  # the child's move as seen from its parent
            J = arm.data.bones[n].head_local
            t = A @ (T @ J - J)
            R = A @ T.to_3x3().normalized() @ A.transposed()
            poses[n] = [round(v, 5) for v in (t.x, t.y, t.z, *R[0], *R[1], *R[2])]
        keys.append({"t": round(f / FPS, 5), "poses": poses})
    return keys


def bake_all(armature, actions, out):
    arm = bpy.data.objects[armature]
    missing = [n for n in set(PARENT) | set(PARENT.values()) if n not in arm.data.bones]
    if missing:
        raise RuntimeError("no bone for these R15 parts: %s" % missing)
    was = (arm.animation_data.action, bpy.context.scene.frame_current)
    data = {name: bake(arm, name, frames) for name, frames in actions.items()}
    json.dump(data, open(out, "w"))
    arm.animation_data.action = was[0]
    bpy.context.scene.frame_set(was[1])
    drift = {}
    for keys in data.values():
        for k in keys:
            for n, v in k["poses"].items():
                drift[n] = max(drift.get(n, 0), max(abs(c) for c in v[:3]))
    h = arm.data.bones
    print("rest: upper arm %s, lower arm %s, hand %s (arms should hang: z falls, x stays)" % tuple(
        tuple(round(c, 2) for c in h[n].head_local) for n in ("RightUpperArm", "RightLowerArm", "RightHand")))
    print("joints that slide (studs; only LowerTorso should):", {n: round(d, 3) for n, d in drift.items() if d > 0.01})
    print("wrote", out, {name: len(keys) for name, keys in data.items()})
