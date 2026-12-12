---
type: workflow
topic: game-design
created: 2026-12-10
---

# Thumbnail and Icon Design

How to think about a game's thumbnail (16:9) and icon (1:1) while designing the game and when packaging it.
Rules come from reading 20 competitor thumbnails and building one set without image generation (2026-12-10);
how to produce the image: [[Thumbnail Pipeline - Blender and Figma]] (Tools) or the Codex path in the skill
`roblox-thumbnails`. Outside source that agrees: [[Tizzy - Thumbnails with AI]].

## 1. Decide the hook before any picture
- Write one sentence: **what happens to the player that does not happen in the neighbouring games.** The thumbnail
  shows that sentence and nothing else. "A fun collecting game" is not a hook; "the boss you beat becomes yours" is.
- Test: a stranger sees the image for one second at 300 px wide. Can they finish the sentence "in this game I ..."?
- If the hook cannot be drawn in one picture, that is a game design finding, not an art problem: raise it during
  design (Game Design Process, concept phase), when the hook can still change.
- A game has one hook and several beats. Slide 1 = the hook. Later slides = the next beats (scale of the world, the
  collection, the rare find). Do not put two beats in one image.

## 2. The one glance: what to show, what to leave out
- **Show:** one focal subject filling 60-80 % of the frame; the player as the plainest Roblox avatar (the viewer
  reads it as "me"), under 15-20 % of the frame; one supporting cue (arrow, "!!", "?", a number).
- **Words:** 0-4, and they state the verb or the promise ("BEAT IT. KEEP IT."), never the game's name (the page
  already prints the name). Two colours at most: white for the set-up, yellow for the pay-off.
- **Leave out:** UI, stats, more than two kinds of effect, scenery detail, a second story.
- **Daylight wins.** Even dark-themed games (shadows, undead) put the dark subject on a bright, saturated
  background (blue sky, green ground, sunburst). All-dark images were the weakest of the set at small size.
- Emotion is carried by big simple faces and by scale (low camera under a giant). Rigid creature models cannot
  act, so the player figure's face and pose do the acting.
- Every subject is separated from the background by a rim light, an outline or a glow behind it.

## 3. Patterns and when each fits
| Pattern | What it promises | Fits when |
| --- | --- | --- |
| Before -> after split (two panels, opposite colour moods, an arrow) | change of state | the hook is a transformation or a growth |
| Tiny hero, giant thing (low camera) | awe, a big fight | the game has a real giant to show; weak alone if "big boss" is not the hook |
| The verb as lettering or as the game's own prompt | what you will press / do | the mechanic is new and can be said in 2-4 words |
| A number (odds "1 in N", level 1 / 999, "+1") | a ladder to climb | RNG and incremental games; needs a visibly rare subject beside it |
| Mystery silhouette with "?" | curiosity | there is a secret prize; cheapest to make, reads at any size |
| Horde behind the player | ownership, quantity | army / collection games; needs depth layers or it turns to one blob |
| "You" + arrow, riding or commanding | self-insert | the fantasy is being someone / owning something |
| First-person hands | immersion, abundance | "be a ___" role games |
A bolder idea outside these (an unusual camera, the viewer as the subject) is worth one slot in a test set, never
slot 1: it costs readability, and only the click data can say whether it pays.

## 4. Icon
- One face or one object filling the square, a plain two-tone background, no words. It must read at 64 px.
- A creature face alone can read as "a box"; the player's face in front of the creature reads faster (yellow
  face = Roblox) and keeps the creature as the promise behind it. Seen once; test both.
- Keep everything that matters away from the corners (Roblox rounds them).

## 5. Judging a result
- Always look at it **at page size beside real competitors** (a row of 300 px tiles, icons at 150 and 64 px), not
  full-screen alone. What loses there: low saturation, mid-grey or brown subjects, thin lettering, small faces.
- Ask "which tile do I look at first?" If it is not ours, raise contrast or simplify before adding anything.
- Make 2-3 different concepts, not three versions of one; real choice comes from click data after launch
  ([[Roblox Discovery and Analytics]]).

## Changelog
- 2026-12-10: first version, from one project's thumbnails.

## Related
- [[Game Page Video]]: the video that follows the same hook
- [[Game Design]]
- [[Game Design Process]]
- [[Tizzy - Thumbnails with AI]]
- [[Roblox Discovery and Analytics]]
- Tools: [[Thumbnail Pipeline - Blender and Figma]]

## More patterns (second reference set, 2026-12-10)
- **Simpler wins more often than richer.** Many top thumbnails are a flat sky, flat ground, one avatar and one
  creature, each with a thick outline: two or three elements in all.
- **Hide most of the monster:** a giant eye in a pit, a shadow under water, the view from inside its mouth, a
  black silhouette with "?". Scale is implied instead of drawn.
- **The player is the plain default avatar** (often bacon hair), smooth, large, with an exaggerated face.
- **Odds as the headline** (three tiers with rising odds, "1 in ????????"), **UI as proof** (an item card or a
  button with a cursor hand), a **depth / ladder diagram**, a **six-panel grid** of plain creature shots.
- For a click-rate test make many images that differ in pattern and rendering style, not many versions of one.

## Owner's taste (seen once, 2026-12-10)
- The Blender + Figma path gave correct concepts but not attractive enough finals; image generation did.
- The player character should not look like a stud / brick figure, even when creatures and world are brick-built.

## Colour and the AI look (2026-12-10)
- Generated images drift warm: cream whites, brown shadows, yellow skin, everything beige. Ask for neutral-to-cool daylight, pure white whites, cool shadows, and keep warm colours to small accents. The cure is NOT to remove warm colour from the game's own creatures: they keep their true colours (a whitened creature no longer shows the real game). Fix the cast around them: skin, whites, shadows, background.
- If the hero, the creature and the hair all sit in one hue family the picture reads as one beige mass; make at least one main subject neutral or cool.
- A reference render is copied faithfully, colour cast included: check its colour before attaching it.
- What reads as AI-made: 3D mouths and shaded brows on a Roblox face, glossy gradients, glow on everything, a background in the same hue as the subject, many effects, a creature that is not the game model. What reads as real: the real model, a flat decal face, matte plastic, one sun, a plain daylight background, at most one effect.
