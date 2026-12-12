---
type: knowledge
updated: 2026-11-29
---

# Characters and Ragdolls

General rules for code that touches character rigs, ragdolls, first person and physics ownership.
Project details stay in each game's note.

## Rigs (Avatar Joint Upgrade)
- In new places, R15 rigs (player characters and `Players:CreateHumanoidModelFromDescription`) have **no Motor6D**.
  Joints are `AnimationConstraint`s, and every joint already comes with a `BallSocketConstraint` (limits set) and
  `NoCollisionConstraint`s. Seen 2026-11 in two places (a rig built by script, an imported zombie).
- Code that looks for `Motor6D` finds nothing: look for `AnimationConstraint` (official docs: check it first, then
  fall back to Motor6D). `C0` / `C1` / `Part0` / `Part1` are read-only on it.
- **Ragdoll = disable the AnimationConstraints** (keep `Root`, HumanoidRootPart to LowerTorso, enabled so the root
  follows the body), set `Humanoid.PlatformStand = true`, and make the limbs `CanCollide = true`. The built-in ball
  sockets hold the body together; no sockets need to be built. Stand up = the reverse plus
  `ChangeState(GettingUp)`. `PlatformStand` replicates, so it also works while a client simulates the body.
- `Model:ScaleTo` works on these characters (walking still works at 5x).
- **Taking a limb off**: destroy the limb joint's `AnimationConstraint` (e.g. `LeftShoulder`), its
  `BallSocketConstraint` (`LeftShoulderBallSocket`) and every `NoCollisionConstraint` that links a limb part to
  the rest of the body, then move the limb's parts into their own Model. The body stays alive and standing.
  The ball socket's attachments can be nested under the rig attachments, so find their part with
  `FindFirstAncestorWhichIsA("BasePart")`, not `.Parent`.
- A floppy ragdoll gets firmer by raising each built-in ball socket's `MaxFrictionTorque` while limp (4x was
  used; keep the original in an attribute and restore it on stand-up).

## First person
- In first person Roblox sets `LocalTransparencyModifier = 1` on **everything under the local character**, not only
  the body. Parts the player must see (hands, held items, viewmodels) can't be children of the character: parent
  them elsewhere (e.g. a Workspace folder per player) and move them by code or constraints. Seen in two projects.

## Physics ownership
- A part a client must move with no lag: the server creates it, `SetNetworkOwner(player)`, and the client sets the
  targets of its `AlignPosition` / `AlignOrientation` locally. The motion replicates; the property changes don't.
- Joining a server-owned body to a client-owned part with a constraint works: give the body to the same player
  (every unanchored part) when the constraint is made, and back to the server (`SetNetworkOwner(nil)`) when it rests.
- Before the server applies an impulse to a body, make sure the server owns it. (Unverified, seen once: a server
  `ApplyImpulse` on a client-owned body barely moved it.)
- Never trust a client for damage. For impact damage the server can watch the velocity it receives and cap the
  result; require something solid nearby, or fast swinging alone counts as an impact.

## Testing
- MCP `execute_luau` in edit mode caches a failed `require`. To re-run checks on changed modules, clone the module
  folder to a temporary place and require from the clone.
- `eval_server_runtime` in a playtest uses the game's own require cache, so runtime check modules can be required
  directly; no test hook in the bootstrap is needed.

## Changelog
- 2026-11-30: taking a limb off, firmer ragdoll by joint friction (from one project's MVP).
- 2026-11-29: created from one project's grab spike; first-person rule merged from an earlier project.

## Related
- [[Systems]]
- [[Code Sync Workflow]]
