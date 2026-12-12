---
type: prompts
area: 3d
updated: 2026-11-17
---

# 3D Generation Prompts

Prompts and briefs for making 3D models, labelled by tool. The main method is Claude + Blender MCP from reference images ([[3D Model Workflow]]); image AI only makes the references. Record failures too.

## Reference images (Codex image generation): proven 2026-11-16/17
- Command: `codex exec -m gpt-5.6-sol --ephemeral --disable memories --skip-git-repo-check -s workspace-write -C <folder> [-i <ref.png>] - < prompt.txt`, at most 2 at a time (3 hit 429 rate limits). `gpt-6.1-sol` is rejected on the owner's ChatGPT account.
- Two steps: one **single** 3/4 image to settle the design, then **four views** (front/left/right/back) with the single attached (`-i`), saying "the same object, consistency first, right view is the physical other side, not a mirror".
- Prompt generator with the full wording: `3D-Tests/Tripo/RefGen/batch2/make_prompts.py` (rules below are its `COMMON_OBJ` block). Rules that worked:
  - Generic original design: no logos, text, symbols, flags; **no weapons or ammo** (image AI refuses firearms; weapons need owner-provided refs).
  - Semi-realistic game asset, clean PBR-render look, slightly chunky proportions for a blocky Roblox world.
  - Solid, closed, real thickness: no frayed fringes, loose straps, dangling cords; strap ends sewn down.
  - Each material a clearly different, mostly flat colour; light wear only; no camouflage patterns.
  - The object alone, floating, not worn (no body or mannequin), whole object in frame with margin, centred.
  - Plain light grey background `#D9D9D9`, soft even light, no cast shadow, no depth of field.
  - Wearables: describe the **R15 shape** they wrap (torso and hips twice as wide as deep; head a rounded cube; thigh a square column; no neck). Real-proportion (oval) gear needed heavy reshaping.
- Game screenshots work as references too ([[Industrial Props Claude]] came from Pressure screenshots).

## Claude + Blender MCP brief (template)
```
Make <object> for <scene/use>. Size about <W × D × H> studs (character ≈ 5 tall), front faces <side>.
References: <paths> (front/left/right/back). Style: semi-realistic, clean bevelled shapes, Doors/Pressure mood.
Parts by material: <Body (painted metal), Trim (rubber), Glow (neon strip), ...>.
Must keep: <key details>. Skip: <details too small to read at game distance>.
Budget: under 20k tris per part (no low-poly totals). Then export per material, upload with Rat, set materials in Studio.
```

## Historical: Tripo
No longer used (2026-11-17). Settings and verdict: [[3D Method Evaluation]]. The one failed Tripo text-to-3D prompt (a pistol, result messy, not used) was dropped on 2026-12-12.

## Changelog
- 2026-12-12: the historical Tripo section reduced to a pointer (its settings are in 3D Method Evaluation).

## Related
- [[3D & Gear]]
- [[3D Model Workflow]]
- [[3D Method Evaluation]]
- [[Industrial Props Claude]]
- [[Tier Gear Set]]
