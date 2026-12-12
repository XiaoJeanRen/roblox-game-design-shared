---
type: reference
source: moved from the global CLAUDE.md on 2026-11-17
---

# Teleports

Multi-place experiences: teleport code and how to test it in Studio.

## Testing in Studio
- Studio tests teleports (since Nov 2026, latest Studio): in a Test / Team Test playtest, `TeleportService:TeleportAsync`
  to another place of the same experience (same GameId) runs in Studio; the destination opens as a new test server in
  the same Studio scope, no publishing needed. Source: devforum.roblox.com/t/test-teleports-in-studio/4977640
- The destination test server runs the destination place's **last saved (cloud) version**, not unsaved Studio edits:
  after changing the destination place's code, have it saved (File → Save to Roblox / Ctrl+S in that window, or wait for
  Team Create's autosave) before testing a teleport into it. The starting place runs its local edits as usual.
- With the robloxstudio MCP: after the teleport, the same instance id's `server` / `client-1` roles become the destination
  (check `game.PlaceId` there); between the two servers the roles are briefly missing, so wait with
  `solo_playtest action=status` and retry. The source server's logs are gone once it closes: capture what you need first.

## Code rules
- Only `TeleportAsync` (with `TeleportOptions`: `ShouldReserveServer`, `ReservedServerId`, `SetTeleportData`; groups of
  players). Never the deprecated `Teleport` / `TeleportPartyAsync` / `TeleportToPlaceAsync`.
- VIP-server teleports and `GetPlayerPlaceInstanceAsync` don't work in Studio tests.
- Wrap `TeleportAsync` in pcall (it can fail live).
- In a local Test, `game.JobId` and `game.PrivateServerId` are empty; in Team Test every server is private. Don't detect
  reserved servers by `PrivateServerId`; read the party's settings from `player:GetJoinData().TeleportData`.
- The places share one code project: pick the side by `game.PlaceId` (a `Places` module with both ids), so shared code
  stays single-sourced and goes into whichever place is open (push flow, or Script Sync per [[Code Sync Workflow]]).

## Related
- [[Systems]]
- [[Code Sync Workflow]]
