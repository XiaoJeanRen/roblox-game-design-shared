# The player's staff animations, on the MrXen0 R15 rig (the owner's animation .blend; armature Roblox_R15).
# Run inside that Blender. Makes two actions: Staff_Hold (48 frames, loop) and Staff_Cast (24 frames = 1 s at 24 fps, loop).
# Angles are degrees on the rig's control bones (euler XYZ):
#   arms (FK_*)      X = swing, negative is forward; Z = out to the side (right arm +, left arm -)
#   TORSO / UpTorso  X = lean, negative is forward; Y = turn, positive brings the right shoulder forward
#   TORSO location   (x, up, back): -up bends the knees (the legs are on IK), -back steps the body forward
import bpy, math

arm = bpy.data.objects["Roblox_R15"]
ROT = ["FK_UpperArm.R", "FK_LowerArm.R", "FK_Hand.R", "FK_UpperArm.L", "FK_LowerArm.L", "UpTorso", "TORSO", "LowTorso", "HEAD"]
HOLD = {"FK_UpperArm.R": (-12, 0, 16), "FK_LowerArm.R": (-78, 0, 0), "FK_UpperArm.L": (4, 0, -5), "FK_LowerArm.L": (-8, 0, 0)}


def reset():
    for pb in arm.pose.bones:
        pb.location = (0, 0, 0); pb.rotation_euler = (0, 0, 0); pb.rotation_quaternion = (1, 0, 0, 0)


def pose(loc=(0, 0, 0), **o):
    d = dict(HOLD); d.update({k.replace("__", "."): v for k, v in o.items()}); d["_loc"] = loc
    return d


def make(name, keys, end):
    """keys: {frame: pose(...)}; a bone a pose does not name gets its HOLD value."""
    old = bpy.data.actions.get(name)
    if old: bpy.data.actions.remove(old)
    act = bpy.data.actions.new(name); act.use_fake_user = True
    reset()
    arm.animation_data.action = act
    props = arm.pose.bones["PROPERTIES"]
    for f in sorted(keys):
        for side in ("L", "R"):  # legs on IK: the feet stay planted while the body moves
            props["LEG_IK_FK." + side] = 1.0
            props.keyframe_insert('["LEG_IK_FK.%s"]' % side, frame=f)
        t = arm.pose.bones["TORSO"]
        t.location = keys[f]["_loc"]
        t.keyframe_insert("location", frame=f)
        for b in ROT:
            pb = arm.pose.bones[b]
            pb.rotation_euler = [math.radians(v) for v in keys[f].get(b, (0, 0, 0))]
            pb.keyframe_insert("rotation_euler", frame=f)
    act.frame_start, act.frame_end, act.use_frame_range = 0, end, True
    return act


U, L = "FK_UpperArm", "FK_LowerArm"
make("Staff_Hold", {
    0: pose(),
    24: pose((0, -0.06, 0), **{U + "__R": (-14, 0, 18), L + "__R": (-74, 0, 0), U + "__L": (6, 0, -9), "UpTorso": (-2, 3, 0),
                               "HEAD": (2, -3, 0)}),
    48: pose(),
}, 48)

make("Staff_Cast", {
    0: pose(),
    # wind-up: the body sinks back, the staff shoulder turns away
    5: pose((0, -0.1, 0.14), **{U + "__R": (8, 0, 18), L + "__R": (-96, 0, 0), U + "__L": (-28, 0, -6), L + "__L": (-45, 0, 0),
                                "TORSO": (6, -8, 0), "UpTorso": (4, -16, 0), "LowTorso": (0, -6, 0), "HEAD": (-4, 20, 0)}),
    # thrust: a lunge from the waist, the staff head swings at the enemy, the left hand reaches out
    9: pose((0, -0.34, -0.38), **{U + "__R": (-70, 0, 8), L + "__R": (-6, 0, 0), U + "__L": (-82, 0, 4), L + "__L": (-10, 0, 0),
                                  "TORSO": (-15, 10, 0), "UpTorso": (-12, 22, 0), "LowTorso": (0, 8, 0), "HEAD": (16, -26, 0)}),
    # pull: energy is drawn in; the body rocks back, the left fist comes to the chest
    16: pose((0, -0.14, 0.16), **{U + "__R": (-16, 0, 18), L + "__R": (-70, 0, 0), U + "__L": (16, 0, -12), L + "__L": (-112, 0, 0),
                                  "TORSO": (9, -8, 0), "UpTorso": (7, -18, 0), "LowTorso": (0, -6, 0), "HEAD": (-8, 22, 0)}),
    24: pose(),
}, 24)  # the thrust lands on frame 9: the game times the hit to it
arm.animation_data.action = bpy.data.actions["Staff_Cast"]
bpy.context.scene.frame_start, bpy.context.scene.frame_end = 0, 24
