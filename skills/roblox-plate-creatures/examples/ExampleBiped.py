# ExampleBiped: a skeleton biped with a sword and a shield, plate creature (spec: examples/sheets/ExampleBiped.md,
# built by a builder session from that sheet). Common row, Biped, merged. ~11.1 studs tall, round wooden shield on the left arm (signature),
# notched rusty sword in the right hand. Numbers are studs at final size; x sideways (+x = creature's left),
# f forward, z up. Limb parts are written for the left side and mirrored with MIR.
exec(open(__import__("os").path.join(__import__("os").environ.get("ROBLOX_SKILLS") or __import__("os").path.expanduser("~/.claude/skills"), "roblox-plate-creatures", "scripts", "plates.py")).read())

start("ExampleBiped", final_scale=1.0, seed=14, merge=True)

BONE = ["241A14", "45352A", "6B573D", "97815A", "C9B88E"]
DARK = ["0B0E16", "121826", "1C2638"]
WOOD = ["1E130C", "38241A", "553826", "6E4A30", "8A6340"]
RUST = ["2A1A12", "5A341E", "66605C", "7E7E82", "A6A8AC"]  # rust -> grey steel (v1b: the first ramp read as wood)
GL0, GL1, GL2 = "1668B0", "4FB4FF", "D8F0FF"
SOCKET, TOOTH, CLAW = "090B10", "E9E1C8", "1A1612"


def bone(t): return ramp(BONE, t, 0.07)
def dark(t): return ramp(DARK, t)
def wood(t): return ramp(WOOD, t, 0.03)
def rust(t): return ramp(RUST, t, 0.08)


def fletch(tg, p0, p1, t0, base=None):
    """Two crossing fletching plates on the shaft p0 -> p1, from fraction t0 to the end."""
    a = p0 + (p1 - p0) * t0
    stick(tg, a, p1, 0.34, 0.04, bone(0.9), base=base)
    stick(tg, a, p1, 0.34, 0.04, bone(0.9), roll=90, base=base)


# ================================================================ Body
rig.bone("Body", V(0, 0, 5.0))
# pelvis
box("Body", 0, -0.25, 4.95, 0.9, 0.7, 0.9, bone(0.5))  # sacrum
box("Body", 0.78, -0.05, 5.15, 0.7, 0.95, 0.7, bone(0.72), mirror=True)  # iliac wings
box("Body", 0.95, -0.1, 5.5, 0.5, 0.8, 0.22, bone(0.9), mirror=True)  # wing crests
box("Body", 0.75, 0, 4.72, 0.6, 0.6, 0.5, bone(0.42), mirror=True)  # hip socket blocks
box("Body", 0, 0.32, 4.55, 1.0, 0.3, 0.3, bone(0.6))  # pubic bar
box("Body", 0, -0.6, 4.5, 0.36, 0.3, 0.5, bone(0.35))  # tail bone
# belt
box("Body", 0, 0.5, 5.72, 2.2, 0.2, 0.34, wood(0.3))
box("Body", 0, -0.62, 5.72, 2.2, 0.2, 0.34, wood(0.25))
box("Body", 1.12, -0.06, 5.72, 0.2, 1.3, 0.34, wood(0.2), mirror=True)
box("Body", 0, 0.64, 5.72, 0.5, 0.14, 0.5, rust(0.8))  # buckle
box("Body", 0, 0.72, 5.72, 0.2, 0.1, 0.2, rust(0.3))
# lumbar spine (deviation: a core rod joins the vertebrae to the sacrum; the sheet's lowest block left a 0.18 gap)
box("Body", 0, -0.5, 5.95, 0.3, 0.3, 1.1, bone(0.35))
for z in (5.75, 6.15, 6.55):
    f = -0.5
    box("Body", 0, f, z, 0.5, 0.5, 0.34, bone(0.6))
    box("Body", 0.4, f, z, 0.34, 0.26, 0.18, bone(0.75), mirror=True)
    stick("Body", V(0, f - 0.22, z), V(0, f - 0.6, z - 0.15), 0.2, 0.2, bone(0.85), taper=(0.4, 0.4))
# thoracic column
box("Body", 0, -0.78, 7.6, 0.5, 0.44, 2.3, bone(0.5))
# ribs: one connected arc each, column -> side -> sternum
RIBS = [(8.35, 0.90), (7.95, 1.0), (7.55, 1.0), (7.15, 0.90), (6.75, 0.76)]
for i, (z, k) in enumerate(RIBS):
    tone = 0.08 if i % 2 else 0.0
    box("Body", 0.55 * k, -0.74, z, 0.9 * k, 0.3, 0.3, bone(0.7 - tone), mirror=True)  # back
    box("Body", 1.15 * k, -0.52, z, 0.42, 0.52, 0.3, bone(0.62 - tone), mirror=True)  # back corner
    box("Body", 1.38 * k, 0.05, z - 0.05, 0.3, 1.0, 0.3, bone(0.8 - tone), mirror=True)  # side
    box("Body", 1.15 * k, 0.62, z - 0.12, 0.42, 0.5, 0.3, bone(0.86 - tone), mirror=True)  # front corner
    box("Body", 0.6 * k, 0.82, z - 0.18, 0.9 * k, 0.3, 0.3, bone(0.95 - tone), mirror=True)  # front
    box("Body", 0, -0.95, z, 0.62, 0.3, 0.3, bone(0.9))  # column plate
    stick("Body", V(0, -1.0, z), V(0, -1.4, z - 0.2), 0.22, 0.22, bone(0.9), taper=(0.35, 0.35))  # dorsal stub
# sternum
box("Body", 0, 0.9, 7.5, 0.5, 0.28, 2.0, bone(0.85))
box("Body", 0, 0.92, 8.3, 0.8, 0.3, 0.4, bone(0.97))
# core and soul ember
box("Body", 0, -0.05, 7.5, 1.7, 0.9, 1.9, dark(0.4))
box("Body", 0, 0.45, 7.6, 0.9, 0.12, 0.9, GL0, "neon")
box("Body", 0, 0.5, 7.6, 0.56, 0.12, 0.56, GL1, "neon")
box("Body", 0, 0.55, 7.6, 0.24, 0.12, 0.24, GL2, "neon")
# collar bones (deviation: a stick from the sternum's top plate to the shoulder ball; the sheet's box touched neither)
stick("Body", V(0.25, 0.9, 8.42), V(1.85, 0.12, 8.55), 0.28, 0.26, bone(0.92), mirror=True)
# shoulder blades (deviation: 0.22 forward so they lie on the rib backs; the sheet's floated 0.18 behind)
for r in range(3):
    for c in range(2):
        box("Body", 0.75 + 0.5 * c, -0.86 - 0.05 * (2 - r), 8.5 - 0.42 * r, 0.5, 0.22, 0.46,
            bone(0.9 - 0.14 * r - 0.05 * c), mirror=True)
# acromion (deviation: added so the blade reaches the shoulder ball, as the sheet intends)
stick("Body", V(1.3, -0.92, 8.6), V(1.85, -0.12, 8.55), 0.28, 0.22, bone(0.85), mirror=True)
# broken arrow in the left shoulder blade
a0, a1 = V(0.95, -0.9, 8.1), V(1.35, -2.1, 8.75)  # (moved 0.2 forward with the blade)
stick("Body", a0, a1, 0.1, 0.1, wood(0.75))
fletch("Body", a0, a1, 0.55)

# ================================================================ Neck
rig.bone("Neck", V(0, -0.3, 8.6), "Body")
box("Neck", 0, -0.45, 8.85, 0.55, 0.5, 0.34, bone(0.6))
box("Neck", 0, -0.2, 9.15, 0.5, 0.5, 0.34, bone(0.7))

# ================================================================ Head
rig.bone("Head", V(0, 0.05, 9.2), "Neck")
box("Head", 0, 0.2, 9.95, 2.1, 2.3, 1.6, bone(0.8))  # cranium
box("Head", 0, -1.05, 9.85, 1.5, 0.3, 1.0, bone(0.6))  # back of the skull
# deviation (checklist 10, the back the player sees): a stepped occipital boss and a ridge over the neck
box("Head", 0, -1.25, 9.98, 0.9, 0.2, 0.55, bone(0.74))
box("Head", 0, -1.12, 9.3, 1.2, 0.3, 0.24, bone(0.45))
box("Head", 1.08, 0.1, 9.8, 0.14, 1.3, 0.8, bone(0.66), mirror=True)  # temples
box("Head", 0, 1.38, 10.32, 2.14, 0.26, 0.3, bone(0.97))  # brow ridge
box("Head", 0.82, 1.25, 9.52, 0.5, 0.4, 0.34, bone(0.7), mirror=True)  # cheekbones
box("Head", 0, 1.18, 9.3, 1.3, 0.56, 0.44, bone(0.86))  # upper jaw
box("Head", 0.56, 1.38, 9.92, 0.62, 0.16, 0.52, SOCKET, mirror=True)  # sockets
box("Head", 1.0, 1.2, 9.96, 0.16, 0.44, 0.5, SOCKET, mirror=True)  # socket side wrap (0.02 out: proud of the cranium)
box("Head", 0.56, 1.44, 9.92, 0.4, 0.1, 0.32, GL0, "neon", mirror=True)
box("Head", 0.56, 1.48, 9.92, 0.26, 0.08, 0.2, GL1, "neon", mirror=True)  # eyes
box("Head", 0.56, 1.52, 9.93, 0.12, 0.06, 0.1, GL2, "neon", mirror=True)
# deviation: the glow also shows on the side wrap (the sheet's intent "so the eye shows from the side"; the
# front-face eye cannot be seen from the side)
box("Head", 1.08, 1.25, 9.96, 0.06, 0.28, 0.28, GL1, "neon", mirror=True)
box("Head", 0, 1.46, 9.5, 0.3, 0.08, 0.36, SOCKET)  # nose hole
for x in (-0.5, -0.25, 0, 0.25, 0.5):
    box("Head", x, 1.36, 9.02, 0.2, 0.16, 0.22, TOOTH)
# skullcap
box("Head", 0, 0.15, 10.72, 2.3, 2.5, 0.5, rust(0.55))
box("Head", 0, 0.15, 10.44, 2.44, 2.64, 0.22, rust(0.35))
box("Head", 0, 0.15, 11.02, 1.5, 1.7, 0.16, rust(0.75))
box("Head", 0, 0.15, 11.1, 0.26, 2.3, 0.14, rust(0.9))
# v1b: no nasal bar (two square sockets either side of a bar read as spectacles); a scowl instead: a bone wedge
# over each socket's inner top corner
box("Head", 0.36, 1.42, 10.12, 0.34, 0.14, 0.18, bone(0.95), mirror=True)
box("Head", 0, 1.42, 10.02, 0.34, 0.14, 0.4, bone(0.9))
for x in (-0.8, 0.8):
    box("Head", x, 1.5, 10.44, 0.18, 0.1, 0.18, rust(0.9))
    box("Head", x, -1.2, 10.44, 0.18, 0.1, 0.18, rust(0.9))
box("Head", 0.95, -0.7, 10.75, 0.5, 0.7, 0.46, rust(0.15))  # dent (just proud of the cap's side)

# ================================================================ Jaw
# deviation: chin and slab 0.25 lower, lower teeth 0.12 lower, hinge 0.1 lower: in the sheet the lower teeth
# were inside the chin and touched the upper teeth (no gap); now they stand 0.12 above the chin, 0.1 under the uppers
rig.bone("Jaw", V(0, 0.3, 9.3), "Head")
JD = 0.25
box("Jaw", 0, 0.8, 8.62 - JD, 1.2, 1.3, 0.28, bone(0.5))
box("Jaw", 0, 1.38, 8.72 - JD, 0.9, 0.3, 0.44, bone(0.66))
box("Jaw", 0.68, 0.3, 8.85, 0.2, 0.5, 0.8, bone(0.45), mirror=True)
for x in (-0.38, -0.13, 0.13, 0.38):
    box("Jaw", x, 1.36, 8.72, 0.18, 0.14, 0.2, TOOTH)


# ================================================================ Legs
def leg(tag, s):
    global MIR
    MIR = s < 0
    L, Sh = "Leg" + tag, "Shin" + tag
    HP, KN, AN = V(0.75, 0, 4.7), V(0.85, 0.35, 2.6), V(0.85, -0.05, 0.55)
    Ft_, Fs = frame_of(HP, KN), frame_of(KN, AN)
    rig.bone(L, V(s * 0.75, 0, 4.7), "Body", frame=mf(Ft_))
    rig.bone(Sh, V(s * 0.85, 0.35, 2.6), L, frame=mf(Fs))
    Bt, Bs = Matrix.Translation(HP) @ Ft_, Matrix.Translation(KN) @ Fs
    Lt, Ls = (KN - HP).length, (AN - KN).length
    lbox(L, Bt, 0, 0, 0.05, 0.62, 0.62, 0.6, bone(0.8))  # hip ball
    lbox(L, Bt, 0, 0, Lt / 2, 0.46, 0.5, Lt, bone(0.5), taper=(0.8, 0.8))  # femur
    lbox(L, Bt, 0, 0.2, Lt * 0.5, 0.2, 0.12, Lt * 0.7, bone(0.85))  # front ridge
    for sx in (-0.15, 0.15):
        lbox(L, Bt, sx, 0, Lt - 0.05, 0.3, 0.5, 0.4, bone(0.82))  # knee knuckles
    lbox(L, Bt, 0, 0.3, Lt - 0.1, 0.36, 0.2, 0.4, bone(0.97))  # kneecap
    lbox(Sh, Bs, -0.12, 0.06, Ls / 2, 0.3, 0.36, Ls, bone(0.55))  # tibia
    lbox(Sh, Bs, 0.17, -0.08, Ls / 2, 0.14, 0.16, Ls * 0.92, bone(0.4))  # fibula
    lbox(Sh, Bs, 0, 0, 0.18, 0.5, 0.5, 0.24, bone(0.7))  # collar
    lbox(Sh, Bs, 0, 0, Ls - 0.05, 0.5, 0.5, 0.34, bone(0.8))  # ankle block
    if tag == "L":
        lbox(Sh, Bs, 0, 0.26, Ls * 0.5, 0.5, 0.12, 1.1, rust(0.5))  # greave
        for dz in (-0.4, 0.4):
            lbox(Sh, Bs, 0, 0.34, Ls * 0.5 + dz, 0.16, 0.08, 0.16, rust(0.9))
    x, af = 0.85, -0.05
    box(Sh, x, af - 0.25, 0.25, 0.46, 0.5, 0.5, bone(0.5))  # heel
    box(Sh, x, af, 0.52, 0.42, 0.44, 0.3, bone(0.7))  # ankle top
    box(Sh, x, af + 0.45, 0.22, 0.62, 0.8, 0.3, bone(0.65))  # metatarsal slab
    for dx in (-0.22, 0, 0.22):
        box(Sh, x + dx, af + 1.0, 0.15, 0.17, 0.5, 0.26, bone(0.85))
        stick(Sh, V(x + dx, af + 1.2, 0.18), V(x + dx, af + 1.5, 0.06), 0.12, 0.12, CLAW, taper=(0.3, 0.3))
    MIR = False


# ================================================================ Arms
def arm_common(A, s, EL, WR, H):
    SH = V(1.95, 0, 8.45)
    Fu, Ff = frame_of(SH, EL), frame_of(EL, WR)
    rig.bone(A, V(s * 1.95, 0, 8.45), "Body", frame=mf(Fu))
    Bu, Bf = Matrix.Translation(SH) @ Fu, Matrix.Translation(EL) @ Ff
    Lu, Lf = (EL - SH).length, (WR - EL).length
    lbox(A, Bu, 0, 0, 0, 0.66, 0.66, 0.62, bone(0.85))  # shoulder ball
    lbox(A, Bu, 0, 0, Lu / 2, 0.4, 0.44, Lu, bone(0.5), taper=(0.85, 0.85))  # humerus
    lbox(A, Bu, 0, 0, Lu - 0.02, 0.46, 0.5, 0.4, bone(0.8))  # elbow knob
    lbox(A, Bf, -0.1, 0, Lf / 2, 0.18, 0.22, Lf, bone(0.6))  # radius
    lbox(A, Bf, 0.12, 0, Lf / 2, 0.14, 0.18, Lf, bone(0.42))  # ulna
    lbox(A, Bf, 0, 0, Lf - 0.05, 0.42, 0.4, 0.26, bone(0.75))  # wrist block
    hx, hf, hz = H.x, -H.y, H.z
    box(A, hx, hf, hz, 0.42, 0.46, 0.5, bone(0.6))  # palm
    for dz in (-0.15, 0, 0.15):
        box(A, hx, hf + 0.3, hz + dz, 0.46, 0.16, 0.13, bone(0.9))  # fingers
    box(A, hx - 0.26, hf + 0.1, hz + 0.1, 0.14, 0.4, 0.16, bone(0.8))  # thumb


def arm_sword():
    global MIR
    MIR = True
    A = "ArmR"
    EL, WR, H, TIP = V(2.3, 0.2, 6.5), V(2.1, 1.3, 5.35), V(2.1, 1.5, 5.15), V(2.75, 3.42, 10.05)
    arm_common(A, -1, EL, WR, H)
    # pauldron (0.04 lower than the sheet so it sits on the shoulder ball instead of touching its top)
    box(A, 2.05, 0, 8.82, 0.95, 1.0, 0.2, rust(0.65))
    box(A, 2.42, 0, 8.6, 0.5, 0.9, 0.26, rust(0.4))
    box(A, 2.05, 0.52, 8.68, 0.16, 0.08, 0.16, rust(0.9))
    # sword
    Bs = Matrix.Translation(H) @ frame_of(H, TIP) @ T(0, 0, 0) @ Matrix.Diagonal((1.3, 1.3, 1.0, 1.0))  # v1b: flat to the front (no roll), blade 1.3 x wider
    d = (TIP - H).length
    lbox(A, Bs, 0, 0, -0.5, 0.32, 0.32, 0.26, rust(0.7))  # pommel
    lbox(A, Bs, 0, 0, 0, 0.18, 0.18, 0.9, wood(0.3))  # grip
    lbox(A, Bs, 0, 0, 0.56, 1.5, 0.3, 0.24, rust(0.5))  # guard
    for sx in (-0.75, 0.75):
        lbox(A, Bs, sx, 0, 0.56, 0.26, 0.38, 0.34, rust(0.75))
    lbox(A, Bs, 0, 0, 1.6, 0.62, 0.16, 1.9, rust(0.72))
    lbox(A, Bs, 0, 0, 3.25, 0.54, 0.15, 1.5, rust(0.5))
    lbox(A, Bs, 0, 0, 4.4, 0.46, 0.14, 0.9, rust(0.78))
    lbox(A, Bs, 0, 0, d - 0.25, 0.46, 0.13, 0.6, rust(0.9), taper=(0.15, 0.6))  # tip
    lbox(A, Bs, 0, 0, 2.6, 0.16, 0.22, 3.9, rust(0.2))  # fuller
    lbox(A, Bs, 0.1, 0, 2.2, 0.36, 0.2, 0.5, rust(0.1))  # rust patches
    lbox(A, Bs, -0.12, 0, 3.8, 0.36, 0.2, 0.5, rust(0.1))
    # notches: dark bites set into the edge (deviation: 0.1 inward so they sit in the edge, not stick out of it)
    lbox(A, Bs, 0.2, 0, 2.9, 0.14, 0.2, 0.26, SOCKET)
    lbox(A, Bs, -0.16, 0, 4.0, 0.14, 0.2, 0.26, SOCKET)
    MIR = False
    return d


def arm_shield():
    global MIR
    MIR = False
    A = "ArmL"
    EL, WR, H = V(2.5, 0.6, 6.6), V(1.95, 1.85, 6.4), V(1.9, 2.05, 6.4)
    arm_common(A, 1, EL, WR, H)
    B = Matrix.Translation(V(2.0, 2.4, 6.4)) @ R("Z", 30)
    RS = 2.1
    tops = {}
    plank_col = {}
    for i in range(12):
        c = -1.925 + 0.35 * i
        h = 0.35 * round(2 * math.sqrt(RS ** 2 - c ** 2) / 0.35)
        p = i // 2
        if p not in plank_col:
            plank_col[p] = wood((0.55, 0.32, 0.68, 0.42, 0.6, 0.3)[p])  # one tone per plank
        y = -0.02 if p % 2 else 0.0
        cut = {8: 0.7, 9: 0.35}.get(i, 0.0)
        hh = h - cut
        tops[i] = hh - h / 2
        _put(A, (0.35, 0.3, hh), B @ T(c, y, -cut / 2), plank_col[p])
    t8 = tops[8]
    stick(A, Vector((1.05, 0, t8)), Vector((1.2, -0.1, t8 + 0.4)), 0.12, 0.1, wood(0.8), taper=(0.3, 0.3), base=B)
    # rim (deviation: "upper half" taken from the plate's real local z; sin(a) > 0 is the lower half with R("Y", a))
    for k in range(20):
        a = 18 * k
        M = B @ R("Y", a) @ T(2.06, 0, 0)
        lc = (R("Y", a) @ Vector((2.06, 0, 0)))
        if 0.5 <= lc.x <= 1.4 and lc.z > 0:
            continue  # broken at the sword cut
        _put(A, (0.3, 0.46, 0.72), M, rust(0.3 + 0.3 * (lc.z > 0)))
    lbox(A, B, 0, -0.2, 0, 4.0, 0.1, 0.34, rust(0.45))  # iron band
    for x in (-1.65, -0.95, 0.95, 1.65):
        lbox(A, B, x, -0.27, 0, 0.18, 0.1, 0.18, rust(0.9))
    lbox(A, B, 0, -0.3, 0, 1.1, 0.3, 1.1, rust(0.5))  # boss
    lbox(A, B, 0, -0.5, 0, 0.76, 0.2, 0.76, rust(0.7))
    lbox(A, B, 0, -0.63, 0, 0.4, 0.14, 0.4, rust(0.92))
    p0, p1 = Vector((-0.9, -0.1, 0.95)), Vector((-1.25, -1.5, 1.4))  # arrow in the front
    stick(A, p0, p1, 0.1, 0.1, wood(0.75), base=B)
    fletch(A, p0, p1, 1 - 0.5 / (p1 - p0).length, base=B)
    for z in (1.05, -1.05):  # back: battens, grip bar, strap
        lbox(A, B, 0, 0.2, z, 3.3, 0.14, 0.36, wood(0.22))
    lbox(A, B, 0, 0.24, 0, 1.1, 0.14, 0.3, rust(0.4))
    lbox(A, B, 0.75, 0.24, 0, 0.2, 0.14, 0.7, wood(0.15))
    return B


SWORD_D = arm_sword()
SHIELD_B = arm_shield()
for tag, s in (("L", 1), ("R", -1)):
    leg(tag, s)

objs = rig.build()
report(objs)
