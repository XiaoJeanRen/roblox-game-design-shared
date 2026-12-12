# Changelog

Read by each member's AI when updating (see `UPDATE.md`). Newest version on top. Line format:
`path | KIND | what changed | why`. KIND is one of NEW, REPLACE, ADD, REMOVE, REWORD, FIX:

- `NEW`: a new note or file. Take it.
- `REPLACE`: a rule or section was replaced by a better one; the old text is withdrawn.
- `ADD`: rules or sections were added; nothing was withdrawn.
- `REMOVE`: a note or section was withdrawn (the line says whether it was wrong or only moved).
- `REWORD`: wording, structure or links only; the meaning is the same.
- `FIX`: a factual correction, or a bug fix in a script.

## v1 (2026-12-12)

Summary: first shared version. Everything is new. A new member copies the whole repository and follows the
setup in `README.md`; there is nothing to merge.

### Vault
- `vault/**` | NEW | the whole knowledge base: AI Guide, Home, and the topic folders 3D Pipeline, Assets,
  Atmosphere, Audio, Game Design, Materials, Prompts, Roblox Updates, Style, Systems, Templates, Tools, UI |
  first release

### Skills
- `skills/roblox-ui`, `skills/roblox-classic-rig`, `skills/roblox-plate-creatures`, `skills/roblox-props-blender`,
  `skills/roblox-held-gear`, `skills/roblox-thumbnails` | NEW | first release

### Action for members
- Follow "New member: first setup" in `README.md`.
- Publish the shared creature animations under your own account or group before using the classic rigs in a
  live game: the animation ids in `vault/Style/ClassicRigs/` are empty on purpose.
- Recreate the stud MaterialVariants described in `vault/Style/Classic Stud Style.md` in your own place.
- Replace every `<your asset id>` you need with an id of your own upload.
