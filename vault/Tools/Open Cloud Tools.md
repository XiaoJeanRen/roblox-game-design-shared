---
type: workflow
status: routing rule approved by the owner 2026-11-17
---

# Open Cloud Tools

Two ways for AI to do Roblox Open Cloud work (upload assets, game passes, developer products, badges, place settings...).

## Rat (owner's CLI)
- Source `<projects>\Rat` (the original owner's private repo, a Traditional Chinese fork of twistedsignal/raven; not shared with this vault). README there.
- Installed globally and logged in with an API key from the owner's other account. `rat auth status` shows enabled commands.
  Key in `%APPDATA%\rat\credentials.json`: **never read, print or copy it.**
- Commands: `asset upload|update|get|versions|rollback|download`, `product --type gamepass|devProduct`,
  `badge add|list|get|update`, `publish`, `datastore`, `server restart|message`. Add `--json` for machine output.
- Upload: `rat --json asset upload --path <file> --type Decal --name "<name>" --description "<desc>" --creator group:<id>`
  (your group's id). A Decal upload returns the decal id; a UI ImageLabel needs the
  image id under it (Studio: `InsertService:LoadAsset(decalId)` → the Decal's Texture).
- Works without Studio open; usable from scripts; Food uploads through it.
- Animations: `--type Animation` takes an `.rbxm` holding one KeyframeSequence (robloxstudio `export_rbxm`). Upload
  under the creator that owns the game. Verified 2026-11-26 (Style topic: [[Classic Rigged Models Archive]] spike 5).
- After changing Rat's source run `npx tsc` there (the global install links to it).

## Studio MCP Open Cloud (`open_cloud_invoke`)
Docs: https://create.roblox.com/docs/studio/mcp-open-cloud. Tool of the **Roblox_Studio** MCP (Studio's built-in one).
- No API key: Studio signs the request; AI never sees credentials.
- Needs a **published** place of that game open in Studio. Permissions are per game, per person, set by the owner in
  Studio (bottom-right MCP → MCP Permissions; levels Safe / Balanced (default) / Full). AI cannot enable them itself.
- Call: `method`, `endpoint` (path under `https://apis.roblox.com`), `body`, `scopes`, `files` (uploads only from
  folders the owner approved).
- Uploads are owned by the **game's owner** (the group for a group game). Can't pick another creator.
- A file can only be uploaded from a directory the owner approved in Studio (Assistant Settings → MCP
  Permissions → upload directories). The vault's `Attachments` folder is approved (2026-11-27); for another
  folder, ask the owner to approve it rather than copying the file.
- Covers: game / place settings, publish, server restart, instances, assets (upload, permissions, Creator Store,
  thumbnails), developer products, game passes, ad campaigns, user notifications, bans, secrets, cloud Luau execution.
- DataStores / MemoryStores go through `execute_luau` (DataStoreService) and hit **live player data**; needs the scope
  and Game Settings → Security → Studio access to API services.
- **Badges work (verified 2026-12-10, five created):** POST `/legacy-badges/v1/universes/<id>/badges` as multipart
  (`name`, `description`, `paymentSourceType` 1, `expectedCost` 0 so a fee fails instead of charging, `isActive`,
  file field `files`), scope `legacy-universe.badge:manage-and-spend-robux` (Money & monetization, high risk: ask
  the owner to switch it on; the icon folder must be an approved upload directory). The response holds the badge id.
  Rat's key had no badge write permission on that day (403).
- **Game passes and developer products work (verified 2026-12-10, 5 + 28 created):** POST
  `/game-passes/v1/universes/<id>/game-passes` (scope `game-pass:write`) and POST
  `/developer-products/v2/universes/<id>/developer-products` (scope `developer-product:write`), multipart fields
  `name`, `description`, `isForSale`, `price`, `isManagedPricingEnabled`, icon as file field `imageFile` (from an
  approved upload directory). The response holds the id. They cannot be deleted, only taken off sale.
- **Checking products in a Studio playtest:** `MarketplaceService:GetProductInfoAsync(id, InfoType)` gives the
  name, `UserBasePriceInRobux` (the price set) and `PriceInRobux` (what this account pays: lower with Roblox
  Plus). Roblox's purchase prompt is CoreGui: no capture tool shows it and the input tools refuse to click it, so
  it cannot be closed and a second prompt is ignored (one prompt per playtest). Its text can be read with
  Roblox_Studio `execute_luau` on the Client (`CoreGui.FoundationOverlay`, labels `ItemName`, `ItemCost`,
  `OriginalPrice`). Do not `require` game modules from that tool: it makes a second copy of them.
- **The creating account owns the game's passes in Studio** (`UserOwnsGamePassAsync` true as soon as they exist,
  seen 2026-12-10 on a group game): its playtests run with every pass on and no pass prompt can be opened.
- **Which scopes exist changes:** list them with GET `/cloud-authentication/v1/scopes?locale=en_US` (needs no scope)
  and probe a scope with a harmless GET before saying something is unavailable.
- **Not available (2026-11, re-check with the list above):** asset download, `universe-datastores.control`,
  `universe-datastores.objects:create`. Some endpoints reject the Studio token even with the scope (403/401).
- **No way to list a group's (or user's) uploaded images**: Open Cloud has no "list assets" endpoint, Creator Store
  search only returns distributed assets, and the Toolbox listing endpoints (`/toolbox-service/v1/creations|inventory/...`)
  reject the Studio token (401). The list lives in the Creator Dashboard (needs a signed-in browser). Keep the ids of
  what you upload in the project / vault. `search_asset` with scope `group` or `user` returned nothing for assets that
  exist (unverified, seen once, 2026-11-24).
- To see who owns a universe, read `group` from `GET /cloud/v2/universes/<id>` (scope `universe:read`);
  `search_asset`'s `context.creatorType` said "User" for a group-owned universe (unverified, seen once).
- Built-in skills: `rbx-open-cloud-usage`, `rbx-permissions`, `rbx-import-asset` (exports from Blender etc., checks
  triangle limits, uploads, inserts and fixes scale / rotation / textures).

## Which to use (owner-approved 2026-11-17)
No need to ask the owner which tool each time; still only upload / change what the owner asked for.
If the needed MCP permission is off, tell the owner which one to enable (AI can't enable it).
| Situation | Use |
|---|---|
| The game's place is open in Studio and the task is covered (asset upload, game pass, dev product, badges, settings, thumbnails) | Studio MCP `open_cloud_invoke` |
| Asset download, Studio not open, scripted / batch jobs, upload under a creator other than the game owner | Rat |
| Item icons rendered from models | Food ([[Food]]), which uploads via Rat |
Both publish to Roblox: only upload / change what the owner asked for. Uploaded assets can't be deleted via Open Cloud.

## Related
- [[Tools]]
- [[Food]]
