---
name: roblox-thumbnails
description: Make Roblox game thumbnails (16:9) and game icons (1:1), two ways - (A) the owner's Codex CLI image generation, where Claude reads the references, writes a brief, gathers the project's assets and Studio screenshots and hands Codex a full prompt; (B) no image generation, where Claude poses and renders the game's own models in the live Blender and composites and letters in Figma. Both start from the same thinking (hook, one glance, reference patterns). Use whenever the owner asks for a thumbnail, cover, banner, game icon, store/promo image or "縮圖 / 遊戲 Icon", in any project.
---

# Roblox thumbnails and icons

## Requirements

- **Codex CLI** with a ChatGPT subscription that includes image generation: Path A. Without it Path A stops.
- **Blender MCP** and **figma-console MCP** (Figma Desktop Bridge plugin): Path B. Without them Path B stops.
- **Roblox_Studio MCP** / **robloxstudio MCP** (`capture_screenshot`): Studio screenshots of the game.
- **The Roblox-Game-Design vault** (`<vault>` = the folder in `ROBLOX_VAULT`): the thinking note and the Path B note.
- **PowerShell** (Windows): `scripts/contact_sheet.ps1`.

Setting: `<thumbnails folder>` = a folder of your choice for run folders, on a drive with room to spare.

"The owner" below means the person you are working for.

## Start here: think first, then pick a path
1. Read the vault note `Game Design/Thumbnail and Icon Design.md` (hook, the one glance, patterns, judging at
   page size). Write the game's hook in one sentence and 3-5 concepts before making anything. Every run, both paths.
2. Pick the path:
   - **Path A, Codex image generation** (the rest of this file): needs the owner's Codex subscription. Best for
     painterly light, expressive faces, soft effects, scenes the game has no models for.
   - **Path B, Blender + Figma, no generation**: vault `Tools/Thumbnail Pipeline - Blender and Figma.md` (steps,
     what worked, limits, traps). Best when the game's own 3D models exist in Blender and must be shown as they
     are, or there is no image-generation subscription. The original author's working example
     (`lib.py`, `hero.py`, `scenes.py` for Blender, `figma_*.js` for Figma, `sheet.mjs` for the contact sheet) lived
     in one game's `tools/thumbs/` folder and is not included here.
   - Neither is available: say so and ask the owner which to set up. When one clearly is, do not ask: say which
     you chose and why.
3. Both paths end the same way: a contact sheet with the results at page size beside the references, the owner
   picks, and nothing is uploaded to Roblox before the owner says so.

# Path A: with Codex

Two stages, both run by you (Claude):

1. **Understand the references.** The owner gives reference images (other games' thumbnails, YouTube covers). You
   analyse them and write a style brief: only broad, shared principles. Nothing from any single reference is copied.
2. **Generate from our own game.** You pick the project's assets and take Studio screenshots, write the prompt, and
   run Codex with the references, the assets and the prompt. Codex returns variants; the owner picks.

Defaults: no text in the image, 3 variants per format, thumbnail 1920x1080 (16:9), icon 1024x1024 (uploaded as 512).

## Fresh every run (the owner cares about this)

The owner may come back days later with new references. Old references must never leak in:

- Use only the references the owner names **in this request**. Never reuse a previous run's references or brief
  unless the owner says so.
- Every run gets its own folder (below); never read another run's folder unless asked.
- Every Codex call is a new, unsaved session: always pass `--ephemeral --disable memories`, never `resume` / `fork`,
  and run it with `-C <run folder>` so it sees nothing else.

## 1. Set up the run

Run folder: `<thumbnails folder>\<project>\<YYYY-MM-DD>-<topic>\` (on a drive with room to spare) with `refs\` (copies of this run's references),
`assets\` (project images and screenshots), `out\` (results), `brief.md`, one `prompt-<n>.txt` per Codex call.

## 2. Read the references

- Copy the references into `refs\`, every one of them, so Codex gets the real images (`-i refs\...`), not only a
  description. Images pasted into the chat are saved by the app under the session's `images\` folder (the path shows
  on the image); copy those. If a pasted image has no file there, ask the owner once to drop it into `refs\` and wait.
- For more than a handful, make contact sheets with `scripts/contact_sheet.ps1`
  (numbered grid, 12 per sheet) and read the sheets instead of every file.
- Group them: they are often mixed (real-life footage vs. Roblox cartoon renders). Say which groups you see.
- Write `brief.md`: per group, the shared principles only: story shape (before → after, rare reveal, action shot),
  focal point and size, camera angle and distance, character placement and expressions, lighting and colour
  contrast, background treatment and effects, how readable it stays at small size, where text sits. Then the
  direction you suggest for this game and 2-3 concrete concepts, one per variant.
- Show the owner the groups and concepts in a few lines; if they are unsure of a style, the 3 variants can be the 3
  concepts so they choose by looking.

## 3. Gather the game's own assets

- Existing item / icon renders in the project (look for an Icons folder, ItemIcons, uploaded PNGs).
- Studio screenshots through the Studio MCP (`capture_screenshot`): frame the scene with the camera in edit mode
  (edit-mode shots show no UI, which is what we want). Take the hero objects up close and a wide shot of the setting.
  Screenshots can't show BillboardGuis.
- Pick 3-6 images that carry the game's look; more makes Codex average them out. Copy them into `assets\`.

## 4. Write the prompt and run Codex

One Codex call per variant (one concept each, so the variants really differ). Run all the calls at once, in
parallel (one background command that starts each `codex exec` with `&` and then `wait`). Prompt contents, in this
order:

1. What to make: "Use your built-in image generation tool to create one original Roblox game thumbnail (16:9,
   1920x1080)" or "... game icon (square, 1024x1024)". Save as PNG at an exact path in `out\`; no questions.
2. The game in one or two sentences (what the player does, the setting).
3. Which attachments are references and which are our assets (by file name). References: "only for broad style
   (lighting, colour contrast, energy); do not copy their composition, characters, logos, text or any distinctive
   element". Assets: "this is our game: keep its look, objects and colours".
4. The style brief, condensed to its principles.
5. This variant's concept: subject, story, composition, camera, focal point, mood, effects.
6. Format rules. Thumbnail: strong single focal point, readable when small, colourful and dramatic, leave clear space
   (say where) for a short bold title. Icon: one bold subject filling most of the square, simple background, still
   clear at 150 px, nothing important near the corners (Roblox rounds them).
7. "No text, letters, numbers or logos anywhere" (unless this is the text version).

Command (from the run folder). Use the current CLI at `%APPDATA%\npm\codex` (in Git Bash `"$APPDATA/npm/codex"`): on the
original author's machine the `codex` first on PATH was an old copy that could not see new models; check which
one yours runs (`codex --version`). If a model is rejected ("not supported when using
Codex with a ChatGPT account"), update with `npm i -g @openai/codex@latest`, then read the model list in
`~/.codex/models_cache.json`. A stale login ("refresh token was revoked") needs the owner to run `codex logout` and
`codex login`.

```
"$APPDATA/npm/codex" exec -m gpt-6.2-sol -c model_reasoning_effort=high --ephemeral --disable memories --skip-git-repo-check -s workspace-write -C "<run folder>" -i refs\a.jpg -i assets\b.png ... - < prompt-1.txt
```

Run it in the background; it takes a few minutes per image. If a call fails, say which one failed and why. Send
stdout / stderr of each call to `out\log-<n>.txt`: the reason for a failure is at the end of that file.

- **Newer models** (seen 2026-12-12 with `gpt-6.3-astra`): a model missing from `~/.codex/models_cache.json` is rejected until the
  CLI is updated; test with a one-word prompt first. A strong model can be the art director for part of a batch: give
  the hook, the rules, the assets and the list of ideas already used, ask it to think of three and render the boldest.
- **Usage limit.** Codex has a 5-hour limit; the log then ends with "You've hit your usage limit ... try again at
  <time>". Before starting a large batch, write a status file in the run folder (the owner's rules, what each
  round is, the command to rerun each missing image) so another session can finish it after the reset.
- **A call cut off after the image was made** still left the image in `~/.codex/generated_images/<id>/`: the log
  names the path. Copy it out (it may be smaller than asked, e.g. 1672x941; resize it).
- **Changing one thing in a finished image** (the player's look, a wrong creature): a new call with that image
  attached, "EDIT the attached image, change ONLY <thing>, everything else must stay exactly as it is", plus a
  second image showing the wanted look. It keeps composition and lettering; test on two images before a batch.
- **Many variants for a click-rate test:** one concept per call, a different composition pattern each, and say the
  rendering style per call (brick render, smooth Roblox render, flat cartoon, low-poly); an earlier result can go
  in as the layout to keep when only the cast changes.
- **The player character** is a smooth Roblox avatar unless the owner says otherwise: say "no studs, no brick
  seams, not a toy minifigure" even when the creatures and world are brick-built, and attach one image of the
  wanted avatar (for example the classic bacon hair) so it stays the same across images.

- **Colour: no warm / beige cast** (owner, 2026-12-10). Image models drift warm: cream whites, brown shadows, yellow
  skin. Put a colour block in every prompt: neutral-to-cool daylight, pure white whites (teeth, clouds, lettering),
  cool blue-violet shadows, near-white avatar skin, warm colours only as small accents. The game's own creatures and objects KEEP
  their true colours, warm ones too (owner, same day: whitening the creatures stops showing the real game): attach a
  render in the true colours and say so; apply the anti-warm rules to skin, whites, shadows and background only, and
  give the warm subject a cool saturated background to stand against. Check that the subjects are not all in one hue family, and check the
  reference renders you attach: a yellowish render is copied faithfully.
- **Less AI-looking:** attach real renders of the game model as ground truth (Blender, plain light), describe the avatar
  as a real Roblox build (box body, flat decal face, block hands), ask for matte plastic, one sun light, a plain
  daylight background in a different hue from the subject, and at most one effect.

## 5. Show and refine

- Check each result yourself first (format, no text when none was asked, our game's look, nothing copied). Redo a
  clear failure once before showing.
- Show the owner all variants (a contact sheet works) with one line each on the concept.
- Text version of a picked image: a new Codex call with that image attached, asking to keep the image exactly and
  add the given title (the owner's words, spelling exact), big, bold, outlined, in the space left for it.
- Save picked finals as `out\final-thumbnail.png` / `out\final-icon.png`; resize the icon to 512x512 for upload.
- **Clean up once the owner confirms the images:** copy the finals into the project (for example `docs/<task>/`),
  then empty `~/.codex/generated_images` (Codex keeps a copy of every image it ever made there and never removes
  them). Leave the rest of `~/.codex` alone.

## Communicating

Use the owner's language: the groups you saw, the concepts, then the images.
Prompts for Codex are written in English.
