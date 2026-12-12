---
type: guide
---

# AI Guide

Rules for AI agents (Claude Code etc.) reading and writing this vault. The owner may edit this at any time.

## Location
- Vault: `<vault>` (the folder that holds your copy of this vault).
- Path placeholders used in notes: `<vault>` = this vault, `<projects>\<Project>` = a project's code folder, `<tests>` = the original owner's 3D test folder (outside the vault, not shared), `<user home>` = your user folder.
- Read/write `.md` files directly; no MCP needed. Obsidian picks up changes automatically.
- Don't touch `.obsidian/` (Obsidian overwrites it while open) unless the owner asks.

## Writing rules
- Language: **English** for all notes, file names and properties. The owner rarely reads these; they exist so future AI sessions follow the right workflow. Chat with the owner stays in their language.
- Start new notes from `Templates/`, keep the frontmatter (Properties); leave unknown values empty, don't guess.
- File names: `Assets/<model name>.md` (e.g. `Assets/Wooden Chair.md`), `Atmosphere/<preset name>.md` (e.g. `Atmosphere/Hotel Lobby Warm.md`).
- Links: `[[Note Name]]`; images in `Attachments/`, embedded with `![[file.png]]`.
- **Link generously inside a topic, sparingly across topics** (owner's wish, so the graph view forms one cluster per topic):
  - Every topic has a **map note (MOC)**: the list of maps is in [[Home]] "Topics". [[Home]] links only to the maps.
  - Every note ends with a `## Related` section: first its topic map, then the notes of the same topic it depends on or relates to (workflow, tests, assets, prompts).
  - Cross-topic links only when the other note is really needed to understand this one (e.g. a prop test → the material library it used), at most one or two, marked with the other topic's name.
  - A new note is added to its topic map, so nothing is orphaned. A new topic gets a new map, linked from Home.
  - (Reading rule below still applies: links are not a reading list.)
- Workflow notes (SOPs) hold conclusions only. When a better method is found, update the SOP and add a dated line to its Changelog. Test results go in the matching Asset / Atmosphere / research note.
- **Record general rules, not every detail or failure (owner rule, 2026-11-24).** Workflow and knowledge notes
  (SOPs, Systems, Tools, UI Rules, Studio know-how, design lessons, this guide) take only rules that hold across
  projects. Before writing one, ask: "Will this apply next time, in another project?"
  - One project's details, decisions and test results go only in that project's own note (e.g. the game design
    doc and its build log), never into a workflow note as a rule.
  - A single failure or a one-off workaround is not a rule. Leave it out, or note it in the project note as a
    one-time finding.
  - It becomes a general rule only when we are very sure: it happened more than once, or its cause is understood
    and clearly not tied to one project or one session. A rule we are not sure of, if written at all, is marked
    "unverified, seen once".
  - Keep rules short and general. Replace or merge an old rule instead of stacking a new exception under it.
- **Current note + archive (owner, 2026-12-06).** A project's long-running notes (design doc, hand-over) hold only
  what is true now: the design, the rules in force, open and in-review items, open checks. Finished work is logged
  in full in an archive note beside it (`<Note> Archive`, one heading per entry), with a one-line pointer in the
  current note (what, done date, commit, link to the heading). Sessions do not read an archive unless a link or a
  brief sends them to one section.
- Mark guesses as unverified; record verification results when tested.
- Never write API keys, passwords or credentials.

## Folders by topic
- `3D Pipeline/`, `Assets/`, `Prompts/`: models and gear (AI generation, Blender, upload, accessories).
- `Style/`, `Atmosphere/`, `Materials/`: visual direction, lighting presets, material library.
- `UI/`: UI design notes, layouts, reusable UI patterns, UI styles.
- `Audio/`: sound effect / music rules, the owner-approved sound library and sound tools.
- `Tools/`: the owner's tools (Rat, Food) and Open Cloud / MCP usage.
- `Systems/`: gameplay and code systems (data, combat, inventory, networking...), one note per system.
- `Game Design/`: game design knowledge (market research, ideas, loops, monetization, live ops), postmortems; outside sources in `Game Design/Sources/` (one note per source item, paraphrased, never full transcripts).
- `Roblox Updates/`: DevForum digests (one note per day) written by a scheduled task; its map holds the current list of recent Roblox changes.
- Add new top-level folders only for a genuinely new topic, and add a line here and in [[Home]].

## Skills
- The Claude skills named in these notes (`roblox-ui`, `roblox-plate-creatures`, `roblox-classic-rig`, `roblox-props-blender`, `roblox-held-gear`, `roblox-thumbnails`) are separate from the vault and must be installed separately.

## Several sessions at once
- Different AI sessions may work in the vault in parallel. Each session edits the notes of its own topic; when touching a shared note ([[Home]], this guide), make a small targeted edit, not a rewrite.

## Reading links
- `[[Links]]` are for navigation and the owner's graph view, not a reading list. Don't crawl them: open a linked note only when the current task needs what it holds, and don't re-open a note already read in this session unless it may have changed.

## When to read
- Before making a model: [[3D Model Workflow]] (main method and Studio import steps) and [[3D Generation Prompts]] (reference images, brief template). [[3D Method Evaluation]] only for why the method was chosen. Props in Blender: skill `roblox-props-blender`; creatures and minions: skill `roblox-plate-creatures` (see the classic stud line below).
- Before making or fitting wearable gear: [[Wearable Gear Workflow]] (rules only; test history in [[Gear Fitting Log]]).
- Before making an item a player holds (staff, weapon, tool) or a custom player animation in Blender: skill `roblox-held-gear`, rules in [[Blender R15 Animation Workflow]] (used once, 2026-12-03).
- Before building a scene or tuning lighting: [[Atmosphere Workflow]] (principles from the approved presets, scene scripts, light events).
- Before building anything in the Roblox classic stud look (Studs / Inlet / Universal / Weld materials): [[Classic Stud Style]] (3D / world; for UI see the UI line below). Rigged models (animals, creatures, robots) in that look: skill `roblox-classic-rig`, findings in [[Classic Rigged Models]]. Big, detailed creatures built as Blender plate meshes: skill `roblox-plate-creatures`. Attack / summoned / downed / idle animations for those creatures: [[Creature Action Animations]].
- Before Studio work that needs screenshots, playtests, inserts of uploaded assets, or moving assets between places: [[Studio MCP Know-how]].
- Before visual / style work for a project in the semi-realistic look (not the classic stud look): [[Semi-Realistic Atmosphere Style]].
- Before building a system that has its own note: [[Localization]] (translated text), [[Onboarding Funnel]] and
  [[Game Analytics]] (analytics events), [[Characters and Ragdolls]] (rigs, ragdolls), [[Teleports]].
- Before writing code for a new project: [[Code Stack]] and [[Code Sync Workflow]]; before building a system, check [[Reusable Modules]].
- Before any UI work: [[UI Rules]] and [[StarterGui UI Build Workflow]] (general, every project). A visual style
  is applied **only when the owner names it** or the project already uses it: [[UI Styles]] lists the styles and
  their notes (Classic Stud; Dark Candy, in use in one game, not formally registered). Motion and button
  feedback: [[UI Interaction and Motion]]. Any UI or icon that sells something: [[Selling UI]].
- Before adding, choosing or replacing any sound: [[Sound Rules]]. AI never picks the final sound; it loads
  [[Sound Library]] into Studio and the owner picks.
- Before designing a game or judging a game idea: [[Game Design Process]] (follow its phases and gates), then [[Roblox Game Design Lessons]] and [[Earlier Game Postmortem]].
- Before any Open Cloud upload / change: [[Open Cloud Tools]].
- Before planning a launch, ads or reading analytics: [[Roblox Discovery and Analytics]].
- Before making a thumbnail or game icon: [[Thumbnail and Icon Design]] (what to show), then the skill `roblox-thumbnails` (two ways to make it; the no-generation way is [[Thumbnail Pipeline - Blender and Figma]]).
- Before making a game page video: [[Game Page Video]].
- Before making or choosing a particle effect (VFX): if your team owns a VFX library, write a note for it in `Tools/` and look there first.
- Before relying on a Roblox API, Studio MCP tool, Open Cloud endpoint or Luau feature you are not sure is current: the "Current knowledge" list in [[Roblox Updates]].
- To find past work: recent work lives in the project notes (Home "Your projects") and the skills; older sandbox
  models and lighting presets in the frontmatter of `Assets/` and `Atmosphere/`.
- 3D production method decided 2026-11-17: Claude + Blender MCP, one mesh per material, Studio materials ([[3D Method Evaluation]] conclusion). Tripo is no longer used.
- The Game-Design place is a **workflow sandbox**: it proves methods and feeds this vault. No real game content there, and no fine-tuning of a game direction that isn't decided.
