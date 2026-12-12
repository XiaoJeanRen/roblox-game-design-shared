# Cloth test pieces for a wool-and-bandage creature (2026-12-02). Three body sections, each ~3 studs long, same wool, same glow,
# three different ways to wear a bandage. One rig, three bones (A, B, C) side by side, so one upload shows all.
#   A  wide parallel courses on a BOXY body: one long brick per face (the stacked-brick limbs of the reference
#      creatures), courses stepping in and out, one slipped turn lying across them.
#   B  criss-cross wraps on a round body: every turn tilted differently and layered, two diagonals crossing in an X.
#   C  mostly wool: a wide X and one double band with a knot pressed into chunky wool.
# Shared rules (learned from the first try, where stepped rings of short bricks read as a brick wall):
#   - a band is CONTINUOUS along its length: long bricks end to end, ONE tone for the whole turn, no random tone
#     or random height per brick. Contrast lives ACROSS bands (tone, a step, a dark gap, a crossing).
#   - a torn band leaves a narrow frayed stub at each cut; loose ends start on a band and hang straight down.
# The cloth is kind "smooth" in its own mesh (merge="keep_smooth") so Studio can show it smooth or with studs.
exec(open(__import__("os").path.join(__import__("os").environ.get("ROBLOX_SKILLS") or __import__("os").path.expanduser("~/.claude/skills"), "roblox-plate-creatures", "scripts", "plates.py")).read())

start("ClothTest", final_scale=1.0, seed=7, merge="keep_smooth")
CLOTH = "smooth"
LINEN = ["2B2319", "4A3D2B", "73624A", "9A8868", "BBAA86"]  # aged linen: darker and yellower than the wool
WOOL = ["4E4840", "736B60", "9C9486", "C2BBAA", "E2DCCB"]  # dirty white, greyer than the linen
DARK = ["0B0E16", "121826", "1C2638"]  # family blue-black core
GL0, GL1, GL2 = "4B1F9E", "9A5CFF", "EBDCFF"  # violet accent: dark -> light -> near-white
RX, RZ, BZ, HL = 1.4, 1.3, 1.95, 1.5  # body half-width, half-height, centre height, half-length of the section


def lin(t): return ramp(LINEN, t, 0.012)
def wool(t): return ramp(WOOL, t, 0.06)
def dark(): return ramp(DARK, 0.4, 0.3)


def surf(ox, f, a, off=0.0):
    """Point on the round body's surface: f along the body, a degrees round it (0 = left, 90 = top), off = proud."""
    r = math.radians(a)
    return V(ox + (RX + off) * math.cos(r), f, BZ + (RZ + off) * math.sin(r))


def core(tg, ox, shrink=0.15):
    n = 8
    for i in range(n):
        zc = -RZ + 2 * RZ * (i + 0.5) / n
        w = 2 * (RX - shrink) * math.sqrt(max(0.05, 1 - (zc / RZ) ** 2))
        box(tg, ox, 0, BZ + zc * (RZ - shrink) / RZ, w, 2 * HL - 0.1, 2 * (RZ - shrink) / n + 0.02, dark())
    box(tg, ox, 0, (BZ - RZ) / 2 + 0.1, 0.9, 1.6, BZ - RZ, "1A1D24")  # stand


def wool_patch(tg, ox, f0, f1, a0, a1, off=0.05, step=0.46, skip=None):
    """Chunky wool: upright cubes of uneven size on the surface, outer faces at off .. off + 0.16."""
    nf = max(1, int(round((f1 - f0) / step)))
    na = max(1, int(round(math.radians(a1 - a0) * (RX + RZ) / 2 / step)))
    for i in range(nf + 1):
        f = f0 + (f1 - f0) * i / nf
        for k in range(na + 1):
            a = a0 + (a1 - a0) * (k + (0.5 if i % 2 else 0)) / na
            if a > a1 + 1: continue
            if skip and skip(f, (a + 180) % 360 - 180): continue
            s = rng.uniform(0.44, 0.62)
            p = surf(ox, f + rng.uniform(-0.05, 0.05), a, off - s / 2 + rng.uniform(0, 0.16))
            box(tg, p.x, -p.y, p.z, s, s, s, wool(0.62 + 0.3 * math.sin(math.radians(a))))


def wool_cap(tg, ox, sign):
    for i in range(-3, 4):
        for k in range(-3, 4):
            x, z = i * 0.42, k * 0.4
            r2 = (x / RX) ** 2 + (z / RZ) ** 2
            if r2 > 0.86: continue
            s = rng.uniform(0.44, 0.6)
            box(tg, ox + x, sign * (HL - 0.22 + 0.18 * math.sqrt(1 - r2) + rng.uniform(0, 0.1)), BZ + z, s, s, s, wool(0.6 + 0.3 * z / RZ))


def seg(tg, ox, p0, p1, width, thick, col, kind=CLOTH, over=0.08):
    """One long brick of a band from p0 to p1, lying on the body (its thickness points away from the axis)."""
    mid = (p0 + p1) / 2
    X = p1 - p0
    L = X.length
    X.normalize()
    rad = Vector((mid.x - ox, 0, mid.z - BZ))
    Zv = (rad - X * rad.dot(X)).normalized()
    Yv = Zv.cross(X)
    M = Matrix.Translation(mid) @ Matrix((X, Yv, Zv)).transposed().to_4x4()
    rig.box(tg, (L + over, width, thick), M, col, kind)


ROUND = [15 + 30 * i for i in range(12)]  # a round body: twelve bricks to a turn
BOXY = [-32, 32, 58, 122, 148, 212, 238, 302]  # a boxy body: one long brick per face, a short one per corner


def wrap(tg, ox, f0, th, ps, off, width, t, angs=ROUND, sq=1.0, thick=0.12, a_skip=None):
    """A whole turn of bandage round the body through f0, tilted th degrees about the sideways axis and ps about
    the vertical one; every corner is on the body's surface + off. sq < 1 squares the cross-section (0.5 = boxy).
    ONE tone for the whole turn (a little lighter on top): the eye must read the band, not its bricks.
    Where a_skip(angle) is true the band is torn away, and a narrow frayed stub is left at each cut."""
    nrm = (R("Z", ps) @ R("X", th)).to_3x3() @ Vector((0, 1, 0))
    c = Vector((ox, -f0, BZ))
    pts = []
    for a in angs:
        r = math.radians(a)
        cs, sn = math.cos(r), math.sin(r)
        dx = (RX + off) * math.copysign(abs(cs) ** sq, cs)
        dz = (RZ + off) * math.copysign(abs(sn) ** sq, sn)
        pts.append(c + Vector((dx, -(nrm.x * dx + nrm.z * dz) / nrm.y, dz)))
    n = len(angs)
    nr = [Vector((p.x - ox, 0, p.z - BZ)).normalized() for p in pts]
    am = [((angs[i] + ((angs[(i + 1) % n] - angs[i]) % 360) / 2) + 180) % 360 - 180 for i in range(n)]
    gone = [bool(a_skip and a_skip(am[i])) for i in range(n)]
    tone = [lin(t + 0.09 * math.sin(math.radians(am[i]))) for i in range(n)]
    # the kept bricks are written as mitred runs (ribbon with one facet per brick): neighbours share their end
    # face, so a tilted turn has no corners poking out at the joints
    if not any(gone):
        s = min(range(n), key=lambda i: pts[i].z)  # the seam goes under the belly
        idx = [(s + j) % n for j in range(n + 1)]
        ribbon(tg, [pts[i] for i in idx], [nr[i] for i in idx], width, thick, [tone[i] for i in idx], CLOTH)
        return
    g = next(i for i in range(n) if gone[i])
    run = []
    for j in range(1, n + 1):
        i = (g + j) % n
        if not gone[i]:
            run.append(i)
        if run and (gone[i] or j == n):
            idx = run + [(run[-1] + 1) % n]
            ribbon(tg, [pts[q] for q in idx], [nr[q] for q in idx], width, thick, [tone[q] for q in idx], CLOTH)
            run = []
    for i in range(n):  # frayed stubs at the cuts
        if not gone[i]: continue
        p0, p1 = pts[i], pts[(i + 1) % n]
        d = p1 - p0
        k = min(0.45, 0.34 / max(d.length, 0.01))
        c = lin(t - 0.18)
        if not gone[i - 1]: ribbon(tg, [p0, p0 + d * k], [nr[i], nr[i]], width * 0.5, thick * 0.8, [c, c], CLOTH)
        if not gone[(i + 1) % n]: ribbon(tg, [p1 - d * k, p1], [nr[(i + 1) % n]] * 2, width * 0.5, thick * 0.8, [c, c], CLOTH)


def dangle(tg, p, n, w, t, df=0.05, h=0.44):
    """A loose end hanging straight down from p (a point on a band): a stepped chain of long bricks."""
    for k in range(n):
        box(tg, p.x, -p.y + df * k * (1 if k % 2 else -1), p.z - h * (k + 0.5) + 0.06 * k, 0.12, w * (1 - 0.08 * k), h, lin(t - 0.07 * k), CLOTH)
    box(tg, p.x, -p.y, p.z - h * n + 0.1, 0.1, w * 0.45, 0.3, lin(t - 0.3), CLOTH)  # frayed tip


def glow_left(tg, ox, f, lf, hz):
    """The glow seen through a tear on the left flank: stepped violet, the brightest standing proudest."""
    box(tg, ox + RX - 0.36, f, BZ + 0.05, 0.3, lf, hz, GL0, "neon")
    box(tg, ox + RX - 0.27, f, BZ + 0.05, 0.3, lf * 0.66, hz * 0.66, GL1, "neon")
    box(tg, ox + RX - 0.2, f + 0.03, BZ + 0.08, 0.3, lf * 0.3, hz * 0.3, GL2, "neon")


# ================================================================ A: wide parallel courses on a BOXY body
OX = -4.6
rig.bone("A", V(OX, 0, BZ))
box("A", OX, 0, BZ, 2.2, 2 * HL - 0.1, 2.0, dark())
box("A", OX, 0, (BZ - RZ) / 2 + 0.1, 0.9, 1.6, BZ - RZ, "1A1D24")
tearA = lambda a: -32 < a < 32
COURSES = [(-1.2, 3, 0.5, 0.0), (-0.66, -4, 0.72, 0.1), (-0.1, 2, 0.56, 0.0), (0.44, -3, 0.8, 0.1), (1.0, 4, 0.5, 0.0)]
for i, (f0, th, t, proud) in enumerate(COURSES):
    sk = tearA if i in (1, 2) else ((lambda a: 50 < a < 130) if i == 3 else None)
    wrap("A", OX, f0, th, 0, proud, 0.5, t, angs=BOXY, sq=0.5, a_skip=sk)
for x in (-0.6, -0.1, 0.42, 0.8):  # wool bursting through the torn course on top
    s = rng.uniform(0.46, 0.62)
    box("A", OX + x, 0.44 + rng.uniform(-0.06, 0.06), BZ + RZ * 0.92 + 0.1 + rng.uniform(0, 0.14), s, s, s, wool(0.9))
glow_left("A", OX, -0.38, 0.8, 1.0)
wrap("A", OX, 0.2, 15, 0, 0.2, 0.42, 0.95, angs=BOXY, sq=0.5)  # one turn that has slipped: it lies across the others
dangle("A", V(OX - RX * 0.92 - 0.2, 0.2, BZ - 0.3), 3, 0.34, 0.86)
wool_cap("A", OX, 1)
wool_cap("A", OX, -1)

# ================================================================ B: criss-cross tilted wraps, layered, round body
OX = 0.0
rig.bone("B", V(OX, 0, BZ))
core("B", OX)
hole = lambda a: -40 < a < 40
BASE = [(-1.25, 5, 0.5), (-0.75, -6, 0.64), (-0.25, 5, 0.46), (0.25, -4, 0.6), (0.75, 6, 0.5), (1.25, -5, 0.66)]
for i, (f0, th, t) in enumerate(BASE):
    sk = hole if i in (2, 3) else ((lambda a: 50 < a < 130) if i == 4 else None)
    wrap("B", OX, f0, th, 0, 0.0, 0.48, t, a_skip=sk)
wool_patch("B", OX, 0.75, 0.75, 62, 118, off=0.32, step=0.44)  # wool bursting through the torn wrap on top
glow_left("B", OX, 0.0, 0.95, 1.2)
wrap("B", OX, -0.5, 27, 0, 0.11, 0.46, 0.82)  # the X: two diagonals over the base wraps, crossing behind the tear
wrap("B", OX, -0.4, -25, 0, 0.21, 0.46, 0.94)
wrap("B", OX, 0.95, 4, 17, 0.21, 0.4, 0.86)  # one skewed across the top
dangle("B", surf(OX, -0.55, 200, 0.2), 3, 0.34, 0.82)
wool_cap("B", OX, 1)
wool_cap("B", OX, -1)

# ================================================================ C: mostly wool, a few wide wraps over it
OX = 4.6
rig.bone("C", V(OX, 0, BZ))
core("C", OX)
wool_patch("C", OX, -1.35, 1.35, 0, 359, off=0.06, skip=lambda f, a: 0.12 < f < 0.66 and -24 < a < 24)
glow_left("C", OX, 0.4, 0.42, 0.8)  # in the triangle in front of the X
wrap("C", OX, -0.1, 27, 0, 0.28, 0.56, 0.6)  # a wide X pressed into the wool
wrap("C", OX, -0.1, -27, 0, 0.38, 0.56, 0.84)
wrap("C", OX, 1.0, 0, 0, 0.28, 0.62, 0.5)  # a wide double band behind the shoulders
wrap("C", OX, 1.06, 5, 0, 0.38, 0.3, 0.9)
# the knot on that band (right side), with two tails that follow the body down, then hang
KA = 128
K = surf(OX, 1.0, KA, 0.5)
box("C", K.x, -K.y, K.z, 0.4, 0.5, 0.34, lin(0.95), CLOTH, rot=R("Y", -KA - 90))
box("C", K.x - 0.1, -K.y - 0.05, K.z + 0.14, 0.24, 0.26, 0.24, lin(0.75), CLOTH)
for (df, a_end, n, t) in ((0.14, 178, 3, 0.9), (-0.24, 156, 2, 0.74)):
    aa = [KA + (a_end - KA) * j / n for j in range(n + 1)]
    for j in range(n):
        seg("C", OX, surf(OX, 1.0 + df * (j / n), aa[j], 0.48), surf(OX, 1.0 + df * ((j + 1) / n), aa[j + 1], 0.48), 0.3, 0.1, lin(t - 0.04 * j))
    dangle("C", surf(OX, 1.0 + df, a_end, 0.48), 2 if a_end > 170 else 1, 0.3, t - 0.1)
wool_cap("C", OX, 1)
wool_cap("C", OX, -1)

objs = rig.build()
show_only("ClothTest_Parts")
report(objs)
