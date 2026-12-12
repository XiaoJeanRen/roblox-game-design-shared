---
type: workflow
status: first version; direction approved by the owner 2026-11-24 on the sandbox sample; used in one game (since 2026-11-28); chosen for a second game on 2026-12-01, replaced there by Dark Candy on 2026-12-03
updated: 2026-12-12
---

# Classic Stud UI Style

The "Roblox Classic" UI look used by current simulator / tycoon games: bright cartoon panels covered in stud
texture, thick dark outlines, white heavy text with a black stroke, sunbursts and gloss to make items attractive.
Read this before building or restyling any UI in this style. Structure rules (scaling, layout, naming) still come
from [[UI Rules]]; this note only adds the look. Build it with [[Classic Stud UI Kit]].

**One style among several, used only when the owner asks for it** (owner rule 2026-11-25, [[UI Styles]]): it is
not the default look for new games.

- References (16 screenshots of other games): `Attachments/style-ref/classic-ui/classic-ui-ref-01.webp` … `-16.webp`
  (01-11 = game A, glossy outlined; 12-16 = game B, chunky flat). `classic-ui-ref-17.webp` = a third game's full
  HUD with a popup.
- Sample built with the kit (sandbox place "UI and Classic Design", `StarterGui.ClassicUISample`):

![[Classic Stud UI Style - sample top.jpg]]
![[Classic Stud UI Style - sample scrolled.jpg]]

## The four ideas that make the look
1. **Every surface carries a classic texture** (Studs / Inlet / Universal): title bar, body, cards, buttons, bars.
   A plain flat panel reads as "not this style".
2. **Colour is vivid but not harsh**: gradients shift hue at full brightness (lime → green, magenta → violet,
   cyan → blue). They never start near white. Only rarity cells darken: same hue, about 75 % brightness at the bottom.
3. **White is only ever an overlay**: sunbursts, glow, gloss bands and stud highlights are white at 25-75 %
   transparency on top of the colour, never mixed into the base gradient.
4. **Everything is outlined twice**: a dark outer border and a lighter inner border of the panel's own hue.

## Window anatomy
- Window = dark frame (near-black, 5 px padding) holding a bright **header** and a dark **body**. The gaps between
  them show the dark frame, which reads as one thick outline.
- Header: title on the left (white, black stroke, bottom shadow), red square close button on the right, gloss bands.
- Body: dark slate (purple-grey, not neutral grey) with a clearly visible Inlet texture; scrolls vertically.
- Sections inside the body: a centred `-- TITLE --` line in gradient-coloured text, then the content. Each section
  has one theme colour (speed = blue, money = green, premium currency = purple).
- Cards in 2-4 equal columns with a fixed gap; big promotions are a full-width banner.
- A card ends with its button row: small square secondary button (gift) + wide green price button.
- Tabs that switch the whole window sit **outside** the window on the right; the inactive one is dimmed.

## HUD anatomy (ref 17)
![[Classic Stud UI Style - sample hud.jpg]]
**Where each block sits is not part of this style** (owner rule, 2026-11-25). The positions below are one example.
In a real project the owner decides the HUD layout, from their own idea or a reference image, and the AI moves the
blocks accordingly. What stays the same in every project is the look: the surface recipe, colours, text and
components in this note.
- **Top centre**: one or two wide tab buttons, and under them an announcement line (dark band fading at both ends).
- **Left middle**: a promo card (orange-red, icon overflowing its top-right corner, small green Buy) and under it a
  quest list written straight on the world: yellow quest name, orange-red timer, white description, small green
  button.
- **Right middle**: timed offers (timer above, item on a sunburst, price below; no panel) and a red toggle button.
- **Bottom left**: currency as big green stroked text, a white boost line under it. **Bottom right**: small square
  boost buttons.
- **Bottom centre**: the main navigation, square tiles in a row, each a different colour (red, gold, blue, grey)
  with a big icon and the label across the bottom edge.
- **Popup**: same window as a shop but with a see-through dark body, a dark-red warning strip, centred section
  labels, a white-track progress bar and two wide action buttons (purple skip, green confirm).
- HUD buttons carry two small star glints on opposite corners. Windows and tiles here are a little rounder
  (10 px on tiles).
- Only buttons, cards and popups get a textured surface; plain HUD text never sits on a panel.

## Surface recipe (every panel, card and button)
Layer order, bottom to top:
1. Hue-shift `UIGradient` on a white frame (vertical by default; rainbow at ~25°).
2. Stud texture, tiled, same stud size on every surface of the window:
   - **bright surfaces**: a transparent light stud overlay, `ImageTransparency` 0.55, tile 104 px (4x4 studs, 26 px
     per stud). The studs come out lighter than the base, as in the references.
   - **dark surfaces** (body, bar tracks): a white-base classic texture (Inlet) tinted by the **same** gradient on
     the ImageLabel, so the pattern becomes a darker shade of the surface. Tile 22 px.
3. Decor, clipped by the panel: sunburst + glow behind the item, gloss on headers.
4. Inner border: 2 px, lighter tint of the fill.
5. Outer border: 3 px `UIStroke`, near-black (`16,14,22`), or the dark shade of the fill on green buttons.
6. Content (text, icon, buttons) on top, in its own transparent `Content` frame that owns padding and layout.

Corners are almost square: `UICorner` 4 px (6 px on the window). No pills, no large radii.

## Colour (sampled from the reference screenshots)
| Use | Gradient (top → bottom) | Inner border |
|---|---|---|
| Buy / claim button | `131,255,8` → `69,243,0` | `176,255,120` (outer `14,66,8`) |
| Header (lime) | `112,236,76` → `63,222,43` → `89,228,54`, horizontal | `170,250,140` |
| Body (dark) | `64,58,80` → `54,49,68` | `92,86,112` |
| Close button | `255,70,70` → `225,20,45` | `255,140,140` |
| Gift / secondary | `232,60,232` → `157,73,226` | `255,150,250` |
| Blue card | `40,200,255` → `0,138,245` | `120,225,255` |
| Purple card | `120,60,215` → `228,86,250` → `132,56,198` | `150,110,255` |
| Pink card | `255,110,215` → `232,76,200` | `255,160,232` |
| Gold | `255,232,60` → `255,176,0` | `255,246,150` |
| Locked / disabled | `226,226,230` → `160,160,168` | `246,246,250` (outer `52,52,60`) |
| Rainbow (premium) | orange → mint → blue → violet → pink → orange, pastel, 25° | white |
| Header (cyan) | `120,214,252` → `70,196,253` → `96,208,254`, horizontal | `190,238,255` |
| Wide action bar (Claim All) | `140,205,255` → `59,150,249`, horizontal | `200,235,255` |
| Detail / preview panel | `134,134,138` → `70,70,74` | `170,170,176` |
| Reward box (dark green) | `24,72,40` → `16,50,28`, Inlet texture | `60,200,90` |
| Header / top tab (orange) | `255,208,50` → `255,165,50` | `255,236,150` |
| Promo card (VIP) | `255,170,40` → `254,60,24` | `255,214,120` |
| Nav tile red / gold / blue / grey | `248,62,130`→`246,72,67` / `252,226,60`→`255,161,37` / `68,231,240`→`31,117,245` / `230,228,230`→`110,112,114` | lighter tint |
| Warning strip | `100,38,38` → `76,28,28`, Inlet texture | `150,60,60` |
| Popup body (see-through) | `26,30,30` → `14,18,18` at 0.3 transparency | `70,76,80` |
| HUD text | cash `90,255,24`, quest name `255,220,40`, timer `255,90,40`, price `110,255,60` | black stroke |

Saturation stays around 65-100 % and value around 95-100 % for every main colour. Darker tones appear only at card
corners, button lips, the body and rarity cells.

Rarity cells (collection / index grids, sampled from ref 09; `Kit.RARITY`):
| Rarity | Gradient (top → bottom) | Inner border |
|---|---|---|
| Common | `120,120,124` → `78,78,82` | `156,156,162` |
| Uncommon | `100,253,110` → `23,189,51` | `170,255,170` |
| Rare | `20,122,250` → `8,97,192` | `110,176,255` |
| Epic | `253,81,253` → `143,0,189` | `255,160,255` |
| Legendary | `255,238,5` → `189,142,1` | `255,248,140` |
| Mythic | `126,2,162` → `97,0,124` | `176,90,210` |

An undiscovered item is its own icon in black at 0.4 transparency (a darker shade of the cell) named `???`.

![[Classic Stud UI Style - rarity cells and panels.jpg]]

## Text
- Font: Montserrat, weight Heavy. Always white with a black `UIStroke` (3 px; 4 px on titles and big numbers;
  2 px on small labels).
- Titles and big numbers get a black copy 3 px lower, which gives the bottom-heavy outline of the references.
- Emphasis by colour inside one line (RichText): green = the gain (`DOUBLE`, `+150K`), yellow = the result (`x32`),
  red + strikethrough = the old price.
- Section titles: two-colour vertical text gradient (yellow, pink, cyan); the stroke stays black.
- Premium words use a rainbow gradient.
- Prices use the Robux glyph `utf8.char(0xE002)` in the same label.

## What the colours mean
- Green = buy, claim, positive. Red = close, or the "other currency" price. Purple-pink = gift / secondary.
  Silver = locked. Blue = neutral info / navigation. Gold = featured, VIP, best value.
- Rarity ladder: grey → green → blue → magenta → yellow → deep purple (ref 09, `Kit.RARITY`); other games put red
  and rainbow on top. The rarer the item, the busier its
  background (flat gradient → rays → rainbow).

## Making an item attractive
- White sunburst + soft glow centred behind the item, larger than the card and clipped by it.
- The item icon is big (about 90 % of its area), drawn sticker-style with a dark outline, and may overlap the
  label below it.
- A small star glint on the top-left of the icon.
- Corner stickers: `New!` tag (rainbow), tilted `BEST VALUE!` ribbon that overflows the card, countdown timer
  top-right, old price struck through above the button.

## Components (all in the kit)
| Component | How |
|---|---|
| Panel / card | `Kit.panel` = skin + `Content` frame |
| Button | slot frame → `Btn` (skinned TextButton) → `Label`; green buy, red close, purple gift, silver locked |
| Section title | `Kit.sectionTitle`, `-- TEXT --` |
| Spotlight | `Kit.rays` (sunburst + glow) |
| Gloss | `Kit.gloss`: 45° bands drawn by a gradient, two groups on a header (owner's choice 2026-11-24 over the image version `Kit.glossImage`, which stays in the kit unused) |
| Ribbon | `Kit.ribbon` on the card's unclipped slot, rotated 10° |
| Progress bar | `Kit.progress`: dark Inlet track, green fill, centred text |
| Side tabs | buttons in a column outside the window; `Kit.dim` on the inactive one |
| Item icon / silhouette | `Kit.icon(area, image, {tint, scale, silhouette})` |
| HUD locator | `Kit.hudRoot` (one root per screen spot) |
| Nav tile | `Kit.navButton` (icon + bottom label + glints) |
| Announcement line | `Kit.toast` |
| Window / popup | `Kit.window`, `seeThrough` + `POPUP` skin for popups |
| Index / collection screen | world card left, grid of `Kit.RARITY` cells, progress bar under the grid, `DETAIL` panel + `REWARDS` box right, `BAR_BLUE` action bar at the bottom (ref 08-09) |

## Two sub-styles in the references
- **A: glossy outlined** (refs 01-11, the one the kit builds): black outlines, inner tint border, light stud overlay,
  sunbursts, gloss bands.
- **B: chunky flat** (refs 12-16, observed only, not built yet): outlines in a dark shade of the panel's own hue
  instead of black, buttons with a thick darker bottom lip, full square studs, rounder corners (~8 px), card titles
  in a light tint of the card colour.

## Image assets
Uploaded 2026-11-24 with Rat under the original owner's group; those ids are not included: upload your own copy from the
sources below (ids are per creator). Use the **image id** in `ImageLabel.Image`.
| Name | Decal id | Image id | Source (ui-resources.com) |
|---|---|---|---|
| ClassicUI_StudOverlay_Universal | <your asset id> | <your asset id> | #1217 "Stud texture 4" |
| ClassicUI_StudOverlay_Squares | <your asset id> | <your asset id> | #90 "Stud texture" |
| ClassicUI_Sunburst_Broad | <your asset id> | <your asset id> | #34 "Sunburst" by quelly |
| ClassicUI_Sunburst_Soft | <your asset id> | <your asset id> | #38 "Sunburst" by quelly |
| ClassicUI_Sunburst_Fine | <your asset id> | <your asset id> | #40 "Sunburst" by quelly |
| ClassicUI_GlossBands | <your asset id> | <your asset id> | #71 "rays", author unknown |
| ClassicUI_StarGlow | <your asset id> | <your asset id> | #64 "star", author unknown |

Other images used:
| Use | Image id | From |
|---|---|---|
| Inlet (white base, dark surfaces) | <your asset id> | classic surface texture set (also the place's `MaterialService.Inlet` ColorMap) |
| Studs "L" (white base) | <your asset id> | same set, `MaterialService.Studs` |
| Universal (white base) | <your asset id> | same set, `MaterialService.Universal` |
| Soft radial glow | 118302663239247 | Creator Store decal 88881587400917 |
| Item icons | <your asset id> | your own images rendered with Food; white cast items take `ImageColor3` |

Function icons (`Kit.ICON`): free Creator Store decals picked 2026-11-25 as **placeholders**, to be replaced by the
game's own icon set. Sticker style (dark outline), transparent background.
| Icon | Decal id | Image id |
|---|---|---|
| shop (red basket) | 107438014877091 | 101064539544021 |
| rebirth (pink / white arrow) | 15254183851 | 15254183826 |
| index (blue book) | 76264507856207 | 89532674667314 |
| settings (grey gear) | 94730194575645 | 89478528490458 |
| magnet | 82300863559908 | 139961200168481 |
| shield | 128326591595054 | 102299809371388 |
| gift | 128007354692889 | 80131772473021 |

- Licence note: ui-resources.com is a directory. Its terms say a listing grants no licence and "free" does not mean
  cleared for commercial use; rights stay with each creator. The owner chose to upload these on 2026-11-24. Replace
  them with the owner's own images before a commercial release if that matters; sunbursts, stud overlays and gloss
  bands are simple shapes that can be drawn or generated.
- The asset descriptions on Roblox do not hold the source (Roblox filtered the URL text to `#`); this table is the
  record.

## Interaction and motion (this style's parameters)
General rules, the contract and the `UIMotion` module: [[UI Interaction and Motion]]. This section only says how
the Classic look moves. The numbers live in one file, `classic_ui_motion.luau` in [[Classic Stud UI Kit]], passed
as `style` to `UIMotion.start`.

Character: **quick and bouncy**. Things overshoot when they arrive and leave without ceremony.
| Behaviour | Classic value | Neutral default |
|---|---|---|
| Button hover | scale 1.06, white shade at 0.88 transparency, 0.08 s Quad Out | 1.03, no shade, 0.10 s |
| Button press | scale 0.92, black shade at 0.8, 0.05 s Quad Out | 0.96, black at 0.85, 0.06 s |
| Button release | 0.22 s **Back Out** (springs past its target) | 0.14 s Quad Out |
| Disabled / inactive | black shade at 0.5 (the same look as `Kit.dim`) | same |
| Window enter | from scale 0.6, 0.28 s **Back Out** | from 0.92, 0.18 s Quad Out |
| Window exit | to scale 0.6, 0.12 s Quad In | to 0.94, 0.10 s |
| Bump | to 1.2 in 0.06 s, back in 0.30 s Back Out | 1.12, 0.07 / 0.20 s |
| Attention pulse | scale 1.07, 0.45 s per half cycle, Sine | 1.06, 0.6 s |
| Number count | 0.6 s Quad Out | 0.5 s |

- Feedback is scale plus a light shade only: surfaces keep their gradient, texture and borders (no colour swap).
- A locked button keeps the silver `LOCKED` skin (a look, set when built); `Interactable = false` adds the dim.
- Not defined for this style yet: toast, tab switch, claim celebration, sounds.
- Status: played with mouse input on 2026-11-26 on a kit-built Shop (values measured as written above); a first
  proposal the owner has not tuned yet, and not played on a sheet-built screen, touch or gamepad.

## Overrides of UI Rules (this style only)
- Font weight is **Heavy** everywhere (UI Rules default is Regular).
- `UICorner` is used, 4 px (6 px on the window). Corners, strokes, gradients, fonts and textures come from the
  style's StyleSheet, not from properties on the instances ([[Classic Stud UI Kit]]).
- Decor layers (texture, rays, gloss, inner border) are sized to the panel directly; only the `Content` frame
  follows the padding / layout rules.

## Not done / open
- Item icons: the sample now uses the group's Food-rendered icons (dark outline, sticker look) from
  the owner's group asset library. A new game needs its own icons rendered the same way ([[Food]]).
- Sub-style B is not built.
- Ref 06 writes the gain in gold on its three biggest packs, against "green = the gain" above; whether that is a
  tier rule is the owner's call (seen in the blind test of 2026-11-26).
- No creature / pet icons and no scene art (the "Lake" world card) exist yet. Function icons (basket, rebirth arrow,
  book, gear, magnet, shield, gift) are Creator Store placeholders in `Kit.ICON`; globe, cash and shoe are still
  missing. The game's own icon set should replace them.
- Item cells may be any shape (ref 09's are slightly taller than wide); only the icon inside must be square
  (UI Rules, clarified by the owner 2026-11-25).
- Event frames (themed art around a window, as in refs 10-11) need bespoke art.
- Not yet checked in a playtest or on a phone-sized viewport.
- No "claimed / done" state is defined (the references show claim = green and locked = silver only), and there is
  no tick or lock icon.
- Text other than English is untested (the kit font is Montserrat Heavy).

## Blind test (2026-11-24)
Two fresh sessions (Opus 5.5 and Fable 5.2) got only ref 09 and "follow the knowledge base", no note names. Both
found and read AI Guide → UI Rules → this note → the Kit → Build Workflow → Studio MCP Know-how → the group asset
library note, built the Pet Index with the kit unchanged, and passed a structure check (tagged root scale, ScreenGui
settings, 23-24 textured surfaces each). Opus was faster and drew substitutes for missing art; Fable matched more
reference details and questioned the notes more. One screen each: a tendency, not a verdict. Their shared gaps
(server command, capture scaling, cyan header, rarity cells, silhouette, root size) are now in this note and the Kit
(the style-neutral ones moved to [[StarterGui UI Build Workflow]] on 2026-11-25).

![[Classic Stud UI Style - blind test A opus.jpg]]
![[Classic Stud UI Style - blind test B fable.jpg]]

## Changelog
- 2026-12-12: status: used in real projects (since 2026-11-28).
- 2026-11-25: the look is now carried by a StyleSheet (owner decision); the kit was rewritten, the look itself
  did not change.
- 2026-11-25: "Interaction and motion" section: this style's `UIMotion` parameters (first style to have them).
- 2026-11-25: marked opt-in (owner rule): used only when the owner names it; registered in [[UI Styles]].
- 2026-11-24: created from the owner's 16 reference screenshots and four sample rounds in the sandbox place.
- 2026-11-25: HUD anatomy, HUD colours and components from ref 17 (third game), with a HUD sample.
- 2026-11-25: function icons from the Creator Store added as placeholders (`Kit.ICON`).
- 2026-11-25: owner rule: HUD placement is decided per project; only the look is fixed by this note.
- 2026-11-24: blind test with two fresh sessions; added cyan header, action bar, detail / reward panels, rarity
  cells and the silhouette rule from its findings.
- 2026-11-24: sample switched from placeholder stars to the group's item icons (the group's asset-library place).
- 2026-11-24: header gloss decided: gradient-drawn bands, not the image.

## Related
- [[UI]]
- [[UI Styles]]: the style list and when a style is applied
- [[Classic Stud UI Kit]]: the builder code
- [[UI Interaction and Motion]]: the general motion rules and module these parameters feed
- [[Classic Stud UI Conversion Examples]]: converting a UI from another style into this one
- [[UI Rules]]: structure rules this style sits on
- [[StarterGui UI Build Workflow]]: how the UI becomes real StarterGui instances
- [[Open Cloud Tools]] (Tools topic): Rat upload used for the group images
