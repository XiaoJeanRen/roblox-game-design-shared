# Brief template: start a session that builds one creature alone

Your team fills in its own roster row, set palette, config places and hand-over file.

For the session that plans the work. Copy the block, fill the angle brackets, and start the creature session
with it (a strong model, effort high, fresh context: not a fork of a long conversation). The brief is short on
purpose: everything the builder needs is in the playbook, and every extra paragraph is carried on every call.

One creature per session, so each starts with an empty context. A row of four is four sessions one after
another (one Blender, one Studio), unless they build headless (playbook section 5).

Before sending: check the creature against `references/playbook.md` section 9. A boss, one of the two rarest
rows, a new body type, a new animation or a surface with no recipe does not get this brief.

```
Task: build <Display Name> (<set>, <row: common / rarer>, <Tier>) for <game>, alone, from the
skill roblox-plate-creatures.

Roster row (the whole design input):
| Slot | Name | Tier | Look, body, size | Rare cue |
| <s> | <Display Name> | <Tier> | <look>; <body>; <size> | <rare cue or empty> |

"Rarer" row only: its new material (one that no common-row creature of the set has; the set's marker material
does not count): <material, or "choose it by playbook 2.1 and say so">.
Set palette: <your palette row, or "No row yet: choose it by the rule in playbook 2.4 and say so in your report.">
Neighbours already built in this set (sizes in your section 1 table): <names and W / L / H>.
Batch folder: <docs/<batch>/> (sheet in specs/, render in renders/). Show folder in the place: <workspace.<Folder>>,
at (<X>, 0, <Z>) (playbook section 7 step 5 says how the line continues).
Body script: <examples/ExampleQuadruped.py or one of yours>. Borrowed blocks (at most two): <"arm() and the
shield of ExampleBiped.py", or none>.
Config places to register in: <file and the places, or "none: do not register">.

Read, in this order, and nothing else:
1. ~/.claude/skills/roblox-plate-creatures/references/playbook.md (follow it top to bottom; its
   first section lists the few other skill files to read and which parts).
Do NOT read: the project's design doc, the hand-over file beyond what the playbook points to, other creatures'
scripts or sheets beyond the body script, the borrowed blocks (by line range) and one closest sheet, the vault's
history notes.
Images: one render sheet per build at size 384; never re-open an image you have seen; collect every fault of
a build before fixing, then fix them all and build once.

Authorised: one model upload of this creature to group <your group id> after your own review passes; the config
places above; a solo playtest to check it. Not authorised: any other upload, any other game file, publishing
animations, committing, pushing, opening another Studio place or window.

Rules: no time estimates anywhere. No chores for the owner. One Blender and one Studio, shared: check both
before using them (playbook sections 5 and 7). Studio captures one at a time. Stage nothing; commit only if the
owner says so in this session.

Stop and send me one line instead of building if the playbook's section 9 applies.

Done means: the sheet, the script, the render sheet and one Studio capture are on disk; the creature is in the
game's model folder and registered; the playtest checks of section 7 step 9 are done or listed as not checked;
roster row and a hand-over entry are written; your report starts with what was built, the asset id and what is
not checked, then lists every place the playbook made you guess.
```

What the planner decides in the brief, because the first solo build had to guess them: the body script and the
borrowed blocks (an animal head on a sword-holding body has two close scripts); the "rarer" row's new material
when the roster's rare cue names the set's marker material; the show spot.

What to leave out of a brief, and why:
- The history of earlier batches, the owner's reasons, measurements of token use: the builder cannot act on them.
- Design hints beyond the roster row ("make the armour ornate"): either it is a number in the roster row's rare
  cue, or it is taste the builder cannot spend. If you have a real constraint, write it as a number.
- A reading list. The playbook's list is the list.

After the session reports: look at its render sheet and Studio capture yourself (two images), read its "guessed"
list, and put anything that would repeat into the playbook (section 6's table, your palette table, your section 1
table).
