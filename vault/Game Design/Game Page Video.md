---
type: workflow
topic: game-design
created: 2026-12-10
---

# Game Page Video

How to plan, shoot and cut the short video on a Roblox game page, with the AI doing the camera work in a Studio
playtest. Method from reading three competitor videos and making one (2026-12-10). The still images come first:
[[Thumbnail and Icon Design]] (the video starts from the same hook).

## 1. Roblox's rules (read the page again before each video; they change)

Source: Creator docs, Publishing > Thumbnails > Videos (read 2026-12-10).
- Free to upload. Quota: 3 uploads a month, and a rejected one still counts. A person reviews it.
- Must be the game's real play. Camera work, light post-processing, a curated sequence, the game's logo and
  the game's own UI text are fine.
- Overlay text: sparingly, and only to describe what is happening in the game. No claims, no ads, no voice-over.
- Music: only from the Roblox catalog, no lyrics. The game's own sounds, or silence, is the safe choice.
- Not shown on Xbox, PlayStation or VR. File format, length and size limits are not published: use MP4 H.264,
  1920x1080, about 30 seconds.

## 2. What the reference videos do

- All read with the sound off, run 25 to 35 seconds, and have no logo end card.
- The verb, the action and the result are on screen within the first 2 seconds.
- The loop is shown twice: once small, then again far bigger (same action, bigger reward).
- Several zones flash by early so the game looks large.
- The game's own numbers (odds, damage, money) do the job of captions; added text is rare and short.
- The peak (a jackpot, a boss falling, a rare reveal) sits near one third, not at the end.

## 0. Process: gated, one step at a time (owner rule, 2026-12-10)

Shooting everything and cutting it in one go was rejected three times. The order that worked:
1. Write the full shot script first: per shot what the viewer learns, picture, camera, staging, length, pass condition. The owner approves it.
2. One repeatable script file per shot (staging + camera), so every reshoot leaves a trace; a take log with a verdict per take.
3. Shoot one shot, show a trimmed review clip, wait for the owner's OK, then shoot the next. Never shoot ahead.
4. Rough cut: trim only, no titles or logo. The owner approves it.
5. Then titles, logo, sound.

## 3. Storyboard

1. Start from the thumbnail's hook; the first shot is the strongest picture of it, not a logo and not a menu.
2. Write each shot as: what the viewer learns, what feels good, seconds. Cut any shot that teaches nothing new.
3. Order: hook payoff -> how you do it (the starter loop with the real HUD) -> how big it gets (zones, the
   full collection) -> logo. If the game already has a cinematic (a reveal, a boss intro), build around it.
4. Two to four words per title, 4 to 6 titles in the whole video, each naming the action on screen.
5. HUD off by default, health bars off in crowd fights; keep only the one piece of UI a shot is about (a prompt card, the enemy's bar).
6. The thing the game is about (its creatures, cars, builds) fills the frame; the player character is small. No low angles that put the player in front of it.
7. Never cut inside the game's key moment (a reveal, a jackpot): show it whole and make its result as rare as the game allows. If it is long, speed the whole of it up evenly and mildly (about 1.3x, numbers still readable); shorten other shots instead.
8. Titles never count content ("5 zones"): updates make them wrong.
9. A progression montage goes weak to strong, and what the player owns changes with it.

## 4. Shooting in a Studio playtest

- Record the Studio window with OBS through its WebSocket (v5). The MCP's own video capture is viewport-sized
  and low bitrate: fine for checking motion, not for the final picture.
- Get a true 16:9 view with the device simulator (a 1080p device, fit to window), then crop the OBS source to
  the game view: draw a full-screen marker colour from the client, find it in an OBS screenshot, set the crop.
  A larger Studio viewport means less upscaling; check the size before the first take.
- Studio renders at about 15 fps while its window is not in the foreground, and the recording keeps that stutter. Bring the Studio window to the front before every take, keep it there until the take ends, and measure the client's frame rate (count RenderStepped for 3 s) once before the first take.
- Start the recording first, then run the staging code, then stop. Wait a few seconds before copying the file.
- All staging code (grant creatures, set power, skip the tutorial, camera paths) lives in the project's
  `tools/` folder and is pasted into the playtest's server / client eval. Nothing goes into the game's code.
- The camera rig: `CameraType = Scriptable`, a `BindToRenderStep` after the camera priority, keyframes of
  position / look-at / field of view where each value may be a function (so the camera follows a moving
  character), smoothstep between keys. Hard cuts are two keys 0.01 s apart.
- Things that hide or fade models for the normal follow camera (camera-inside fades, distance culling tied to
  the character) must be switched off for scripted cameras and back on for follow-camera shots.
- A crowd that follows the player trails behind: shoot a march from the front, low for power, high for scenery.
- After a teleport, wait for transitions and for followers to arrive before the action starts.
- Drive real gameplay (the real attack, the real prompt, the real reveal) through the game's own controllers,
  so effects, numbers and UI are the game's. A forced outcome (a rare roll) is fine; a faked effect is not.
- Roblox's top bar cannot be hidden in Studio: crop it away in the edit on clean shots.
- Check a camera position with ONE still before recording (owner rule): a screenshot of what the recorder sees, both ends of a moving shot. Do not find framing by recording takes and reading their sheets.
- A staged fight needs the game tuned inside the playtest only: scale damage at the game's single damage entry for a target that must survive, protect the player and followers, raise power mid-fight when a bar must empty on cue. Changing a stored health number may not hold.
- After every take, make a contact sheet (1 to 2 frames a second with timestamps) and read it before going on.
  Most first takes fail for a reason only the picture shows (camera inside a wall, subject too small, UI in
  the way, a transition still on screen).

## 5. Cutting with ffmpeg

- A sequence is a process, not a set of good frames: write its beats first (approach, contact, result, reward), and make sure a take holds every beat, the result most of all (the enemy falling, the prize appearing). A missing beat is a reshoot, not an edit.
- Pick cut points from strips at 6 or more frames a second, never from 1-a-second sheets: those find pretty frames and hide broken continuity.
- Record fights long (20 s) with the camera changing every 4 to 5 s, then choose; tune the game so the fight lasts.
- A ring of large followers around a target blocks close cameras: go above them or far to the side.

- One script with one line per shot (take, start, length, speed, crop, title) that renders each segment and
  joins them. Changing the cut is editing a line and running the script again.
- A long cinematic is sped up evenly from start to end (about 1.3x), never faster in one part than another and never cut (owner rule).
- Rough cut: do not take in / out points from the script's lengths. Look at each clip's first frames and its last half second frame by frame, plus one frame past the out point: a repeated frame from the shot before, a camera jump, UI coming back, something walking in, an effect still fading. Measure motion per frame to find where a walk really starts and stops.
- One continuous action (a fight into its reward) comes from one take; two takes of it at different spots jump place at the cut.
- Titles in the logo's colours with a thick dark outline; `drawtext` needs an explicit `fontfile`.
- End on the logo over a blurred live shot.
- Keep the game's own sound: short fades at each cut, loudness normalised at the end. Check the recorder's audio source is on before the first take.
- Final check: the contact sheet of the finished file, single frames at each cut point (a wrong first
  frame of a segment is the common fault), and one frame inside every title (read the words: a script bug can print the same text on all of them).

## 6. Judging the result

- Watch without sound: does a stranger know the verb and the reward by second 3?
- Is the best picture in the first shot?
- Does every title describe what is on screen?
- Say plainly where it is weaker than the references (sharpness, sound, clutter) when handing it over.

## Changelog

- 2026-12-10: added the foreground-window rule (most takes of the first video were 15 fps for this reason).
- 2026-12-10: fourth cut approved. Added the gated process (section 0), still before recording, playtest-only fight tuning, even speed-up instead of 2x with a full-speed end, rough-cut edge checks, one take per continuous action, reading every title.
- 2026-12-10: owner rejected the second cut's opening as random cutting; added: beats first, 6 fps strips for cut points, long fight takes.
- 2026-12-10: owner's review of the first cut added (HUD and health bars off, subject over player, key moment at full length, no counts in titles, weak-to-strong montage, blurred logo card, sound).
- 2026-12-10: note created from the first video made this way (one project).

## Related

- [[Thumbnail and Icon Design]]: the hook and the stills
- [[Roblox Discovery and Analytics]]: what the game page has to do
- [[Game Design]]: topic map
