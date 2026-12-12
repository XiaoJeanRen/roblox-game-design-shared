---
type: reference
---

# Sound Tools

Where new candidate sounds come from. Only the Creator Store route has been used so far; the rest is desk
research from 2026-11-28 and **untested**.

## Creator Store (used)
- Studio MCP `search_asset` with `assetType = "Audio"`, `scope = "creator_store"`.
- One-word queries (`click`, `tick`, `pop`, `ding`, `success`) returned results. Multi-word queries combined with
  a fractional `audioMaxDuration` (0.3, 0.6) returned nothing (unverified, seen once; cause not isolated).
  Search wide with a whole-number cap, then measure `Sound.TimeLength` in Studio and sort by the tiers in
  [[Sound Rules]].
- Results do not include length; the only reliable length is `TimeLength` after the Sound loads in Studio.
- Pro Sound Effects uploads state their length in the description, but many are long and layered.

## Free packs to upload ourselves (untested)
- Kenney audio packs (Interface Sounds, UI Audio, Digital Audio): reported as CC0. Would need uploading to
  Roblox as our own audio. Confirm the license on kenney.nl before use.

## Generators (untested)
- jsfxr / ChipTone / Bfxr: retro 8-bit style effect makers, free. ChipTone states its output is CC0.
  Good fit for short tier 1-2 blips.
- AI text-to-sound (ElevenLabs sound effects, Stable Audio): can make non-retro sounds. Free plans are
  reported as non-commercial; check each vendor's own terms before putting a result in a game.

## Related
- [[Audio]]
- [[Sound Rules]]
- [[Sound Library]]
