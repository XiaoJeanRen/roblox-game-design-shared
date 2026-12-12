# Updating an existing copy (instructions for the member's AI)

You are updating a team member's copy of this repository to the newest shared version. The member may have
changed notes and skills for their own games. Your job: take what is new and better, keep what is theirs, and
ask when the two disagree. Work in the member's clone (`<repo>`). Reply to the member in their language.

Branches: `main` follows the shared repository and is never edited by hand. `local` holds the member's copy
with their own changes. (If the clone has no `local` branch, the member worked on `main`: create `local` at the
current commit first, then reset `main` to `origin/main` after fetching.)

## Steps

1. **Save the member's work.** On `local`: if `git status` shows changes, commit them
   (`git add -A && git commit -m "my changes before update"`). Never discard uncommitted work.
2. **Fetch.** `git fetch origin --tags`. Read `VERSION` on `local` (the member's version) and
   `git show origin/main:VERSION` (the newest). If they are equal, say so and stop.
3. **Read what changed.** `git show origin/main:CHANGELOG.md`: read every entry newer than the member's
   version. Each line names a file, a KIND and the reason.
4. **Find the three sides.** `BASE=$(git merge-base local origin/main)`.
   - what the shared version changed: `git diff --name-status $BASE origin/main`
   - what the member changed: `git diff --name-status $BASE local`
5. **Merge.** `git merge --no-commit --no-ff origin/main` on `local`. Git takes every file only one side
   changed. Then go through the files **both** sides changed (conflicts, and clean auto-merges of the same
   file) one by one, using the CHANGELOG KIND:
   - `NEW`, `FIX`: take the shared version; re-apply the member's own additions if they still make sense.
   - `REPLACE`: the old rule is withdrawn. Take the new text. Keep the member's own additions (their examples,
     their project notes) on top of it. If the member's change was built on the old rule, tell them what was
     replaced and why, and ask whether to keep their variant.
   - `ADD`: keep both: the member's text plus the new sections.
   - `REMOVE`: if the member edited or relied on the removed part, do not delete silently: tell them it was
     withdrawn (and where it moved, if it moved) and ask.
   - `REWORD`: keep the member's version unless they did not really change it.
   - A file the member changed that the CHANGELOG does not mention: keep the member's version.
   Never touch the member's own game documents in `vault/Game Design/Games/` (the shared version only ships
   that folder's `README.md`).
6. **When the two sides contradict** (the member's rule says one thing, the new shared rule says the opposite),
   do not decide. Show both in two or three lines, say what the CHANGELOG gives as the reason, give your
   recommendation, and let the member choose. Ask all such questions together, at the end of the merge.
7. **Check.** No conflict markers left (`git grep -n "^<<<<<<<\|^>>>>>>>"`), no `[[link]]` in `vault/` pointing
   to a note that no longer exists, `VERSION` equals the new version.
8. **Commit** on `local`: `git commit -m "update to v<N>"`. Then move `main` forward:
   `git branch -f main origin/main`.
9. **Skills.** For each folder in `skills/`: compare it with the installed copy in `~/.claude/skills/<name>`.
   - Installed copy equals the previous shared version (no member edits): replace it with the new one.
   - The member edited the installed copy: merge by the same KIND rules, and tell them which files you merged.
   If the member's tool has no skills feature and `ROBLOX_SKILLS` points at `<repo>/skills`, the merge in
   step 5 already updated them: nothing to copy.
   Also do what the CHANGELOG lists under "Action for members".
   **Instruction file.** If the CHANGELOG lists a change to `templates/agent-instructions.md`, compare it with
   the member's own instruction file (`CLAUDE.md`, `AGENTS.md`, `GEMINI.md`, ...; `SETUP.md` step 5) and
   carry the change in by hand. Show the member what you add or change; never overwrite their own rules.
10. **Report** to the member, short: the new version; what was taken; what of theirs was kept; what you
    merged by hand (file by file, one line each); anything they must do themself; anything left undecided.

## Rules

- Never push to `origin`. The shared repository is changed only by its owner.
- Never rewrite or delete the member's commits; never use `git reset --hard` on `local`.
- If the merge goes wrong, `git merge --abort` returns to the state after step 1, and nothing is lost.
- Asset ids: the shared version uses `<your asset id>` placeholders and empty animation ids. Never overwrite an
  id the member filled in with a placeholder.
