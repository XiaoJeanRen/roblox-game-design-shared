---
type: workflow
status: in use in one game (since 2026-12-03); not formally registered in UI Styles. Rules derived from the reference screenshots; Shop, HUD and Index samples built and approved
updated: 2026-12-12
---

# Dark Candy UI Style

Working name (the owner may rename it). A look the owner likes for its colours and its icons: one dark navy
surface for all structure, a small set of equally bright candy colours spent only where the eye should go, and
chunky low-poly icons with a thick black outline ([[Dark Candy Icons]]). The owner's words: iconic, never uncomfortable, never too much
information on screen.

**In use in one game (since 2026-12-03); not formally registered** in [[UI Styles]]:
use it only when the owner names it or the project already uses it. This note records what was measured in the
references; the kit, sheet and samples are in [[Dark Candy UI Kit]]. Structure rules still come from [[UI Rules]].

- First sample (sandbox place "UI and Classic Design", `StarterGui.DarkCandyShopSample`, 2026-11-27; icons are
  placeholders from the Classic sample, not in this style's icon look):

![[Dark Candy UI Style - sample top.jpg]]
![[Dark Candy UI Style - sample scrolled.jpg]]

- References (15 screenshots of one game, a dice-roll collection game): `Attachments/style-ref/dark-candy-ui/dark-candy-ui-ref-01` … `-15`
  (01-03 HUD chips and tooltip, 04 rebirth window, 05 backpack, 06 index, 07-11 and 13-14 shop, 12 upgrade tree,
  15 "new item" reveal). Added 2026-11-28: refs 37-43 (index cells with tinted odds text, the big gold result
  number) and ref 44 (a progress bar with an icon). Added 2026-11-27: ref 16 (one shop card, large) and refs 17-36 (20 more screenshots of
  the same game and of a second game with the same look; they show the icons large).
- That game's author says the layout borrows from another game. The owner will bring that second game's
  screenshots; the layout rules below are "seen in one game" until then.
- All colour values below were sampled from the reference pixels (median of 5x5 blocks), not estimated by eye.

## The five ideas that make the look
1. **One dark stage.** Every window, cell, slot, tooltip and tab is the same navy-black. Structure has no colour.
2. **Colour is a budget.** A saturated colour appears only on: something for sale (a shop card), the one action
   button, an item icon, a status tint on text. Windows that sell nothing (backpack, index, rebirth) are almost
   entirely dark + white text + icons.
3. **Every colour has the same brightness.** All colours sit at value 99-100 and saturation 72-83. Only the hue
   changes. No colour shouts louder than another, so hierarchy comes from size and area, not from brightness.
4. **Shade with saturation and hue, never with darkness.** Lighter = less saturated, darker = more saturated or a
   small hue step. Value stays at 100. Darkening is kept for one place: the thin bottom lip of buttons and cards.
5. **One black outline unifies everything.** Panels, cards, buttons, icons and text all carry the same pure-black
   outline, heavier on the bottom edge (a hard shadow, not a blur). No second inner border, no texture, no gloss
   bands, no sunbursts. The icon is the only decoration.

## Why it never feels crowded (the owner's main point)
- A card holds exactly: one big icon, a title (1-3 words), at most one line of description, one price button.
- A cell holds one icon and one number. A row holds one icon and one value.
- Numbers are shortened (`14.0K`, `1/7.77K`). Labels are one or two words.
- Explanations are not on the screen: they live in a tooltip (ref 03, ref 12) opened from a small chip or node.
- Decoration budget is zero: no patterns, no rays, no ribbons, no corner stickers except a small red count badge
  and a small `NEW` tag.
- Large empty dark areas are left empty (ref 05, ref 10): the grid does not stretch to fill the window.

## Neutrals (all tinted navy, hue 229-233, saturation 35-41)
| Use | RGB | HSV |
|---|---|---|
| Bar / progress track (darkest) | `17,18,24` | V 9 |
| Window body, tooltip, item slot, tab tile | `25,27,40` | H232 S38 V16 |
| Value cell, locked node (one step up) | `31,34,48` → centre `39,42,59` | V 19 → 23, lighter in the middle |
| Outline, hard shadow | `0,0,0` | pure black |
| Disabled button | `147,147,147` → `89,89,89`, lip `44,44,44` | S 0: the only true grey, so it reads as "off" |

The body is never neutral grey and never pure black: the blue tint is what makes the candy colours sit calmly on it.

## Colour recipe (how to make a new colour that fits)
Pick a hue, then use these fixed saturation / value steps. This is the rule to reuse; the hue list is only what
this one game chose.

| Piece | Saturation | Value | Notes |
|---|---|---|---|
| Card body | 72-76 (82-83 for red and orange, hue 0-25) | 99-100 | flat or very soft |
| Card rim (inner band at the edge) | body + 12 to 15 (88-94) | 99-100 | same hue; fades into the body over ~3 % of the card |
| Glow on a wide banner (upper middle) | 38-50 | 99-100 | same hue, paler; never white |
| Bottom lip of a card (some cards) | 100 | 80-89 | ~4 % of the height |
| Button, top edge → 35 % → bottom | 83 → 69 → 97 | 99-100 | palest a third of the way down, most saturated at the bottom |
| Button bottom lip | 100 | 81-89 | 4-6 px at 1080p |
| Coloured text on the dark body | 27-40 | 93-98 | pastel tint; stroke = same hue at S 40-55, V 22-27 (not black) |

### Surfaces are shaded in two directions (owner's observation, measured 2026-11-27 on ref 16)
The table above describes the vertical profile only. The owner judged the first sample (one `UIGradient` per
surface) as flatter and duller than the references, and a larger crop (ref 16) shows why:
- **Every card and button has a soft inset glow**: more saturated along all four edges, paler toward the middle,
  over about 20-25 px. A `UIGradient` runs in one direction and cannot draw it. The author most likely draws the
  surfaces in Figma (gradient fill + inner shadow) and uploads them as images.
- The range is wider than first measured. Card, top to bottom: S 70 at the edge → **46** at 16 % → 61 from 45 % to
  78 % → 77 at the bottom, where the **hue also moves about +10°** toward the darker neighbour (sky 212 → 222) and
  value drops to ~0.9 in the last few pixels. Button: S 76 → **61** (30-50 %) → **100** at 92 %, then a thin lip
  (V 0.92, ~3 px), with the sides at S 74 and the bottom corners darker.
- ~~A thin darker line of the same hue sits just inside the black outline.~~ Wrong (owner spotted it on mock-up
  v3, re-measured 2026-11-27): that was the outline's one anti-aliased pixel. The surface is at full value from
  the first pixel inside the outline, on cards and buttons. **No inner line.**

Second look, after the owner said the first mock-up was bright across a whole band instead of bright in the
middle (measured on full-width rows of ref 16):
- **The glow is centred, not a band.** Across a button the saturation falls smoothly from the edges to the centre
  over the whole half-width (S 85 → 62 on the top row, 81 → 51 on the brightest row, 98 → 84 on the bottom row).
  A card does the same, more strongly: S 65 at the side edges → **28** in the middle.
- **The glow is not white.** Its colour is the surface's hue nudged toward the nearest bright hue, at low
  saturation: sky card `89,159,254` → centre `181,236,253` (hue 215 → 195, toward cyan); green button → centre
  `198,254,122` (hue 92 → 86, toward yellow); pink → hue 329 → 326.
- **The bottom outline is twice the top** (hard shadow = one outline width): card 7 px top / 14 px bottom, button
  3 px / 6 px, at the references' scale. Buttons have a thinner outline than cards. Under a button the card is
  darker for ~8 px (a soft shade).

**In Roblox this is done with native objects only** (2026-11-27, [[Dark Candy UI Kit]]): a pale face + an inset
`UIShadow` carrying the edge colours as a vertical gradient, which is the same construction as Figma's "fill +
inner shadow". No image is needed. The image-based recipe below is how the Figma mock-ups were built and is kept
for the record.

Recipe used in the Figma mock-ups v2 / v3 (and in the first Roblox version, replaced the same day):
1. **Base** = a vertical `UIGradient` of the edge colours. Card: `hsv(h+4, 0.72, 1)` → 16 %: `hsv(h, 0.50, 1)` →
   45-78 %: `hsv(h, 0.62, 1)` → bottom `hsv(h+10, 0.78, 0.93)`. Button: `hsv(h, 0.85, 1)` → 37 %: `hsv(h, 0.72, 1)`
   → 88 %: `hsv(h, 1, 1)` → thin lip `hsv(h, 1, 0.88)`.
2. **Glow** = one soft radial image, stretched over the surface so it becomes an ellipse reaching the edges,
   tinted with the pale glow colour (`ImageColor3`), strongest in the middle (peak alpha ~0.7 on a card, ~0.6 on a
   green button, ~0.45 on pink; centred at 56 % of a card's height, 42 % of a button's). One image serves every
   colour and shape: tint and transparency are set per skin by the sheet. A white radial glow already exists in
   the Classic kit (`Kit.IMG.glow`), so a Roblox trial needs no upload.
3. **Outline and shadow**: black outline, plus a black copy of the surface moved down by one outline width.
4. No inner line (v1 and v2 had a 2 px black line at 0.1-0.3 alpha inside the edge; removed in v3, it read as a
   grey frame).

![[Dark Candy UI Style - surface test v2.png]]
Left: reference. Middle: mock-up v1 (band glow, rejected by the owner). Right: mock-up v2 (centred glow, 2x bottom
outline). Figma file "Roblox Game Design", page `Dark Candy Icons`, sections `Surface test v1` / `v2`.
Gradient-only (the first sample's method) is the middle panel of `Dark Candy UI Style - surface test v1.png`.

### Wide surfaces: banners and rows (measured on refs 07 and 13, 2026-11-27)
Gold banner, green banner, green row and violet row give the same numbers; the hue does not move.
- **Across**: S 75 at the side edges falls in a straight line to 31 in the middle, over the whole half-width.
- **Down the middle**: S 67 at the top edge, 57 at 10 %, 41 at 20 %, 31 from 35 % to 50 %, then 50 at 65 %, 73 at
  80 %, 87 at 90 %, 97 at the bottom. The bottom third is the most saturated part of the surface.
- **Down the side edge**: 90, 83, 77, 74, 75, 79, 92, 100.
- The top and bottom bands have the same pixel depth on a 140 px row and a 240 px banner (about 50 px from the
  bottom, 30 px from the top, at 0.9 of the references' scale).
- The last ~7 % is a darker lip of the same hue (V ~80).

![[Dark Candy UI Style - banner compare.png]]
Top: reference rows (ref 13). Bottom: the Roblox sample.

### Button proportions (measured on ref 16, 2026-11-27)
The owner approved the v2 surface but still found the reference button better. The colour profile was already
within 3-7 saturation points; the gap was proportion and content. Mock-up v3 fixes these:
- **The price fills the button.** Icon + number together span about 62 % of the button's width, and the glyphs
  (with stroke) are about 68 % of its height. A lone small number (52 % of the height, 34 % of the width in v2)
  makes the button look empty. The Robux icon is as tall as the digits.
- **Buy and gift are clearly separate**: the gap between the two outlines is about 18 % of the button height
  (11 px on a 62 px button), not a hairline.
- **The gift button is slightly narrower than tall** (56 x 62, ratio 0.9); the buy button is about 3 : 1.
- The row's side margin inside the card is about 8 % of the card width, equal on both sides.
- The bottom lip is thin and **soft**: value falls from 100 to about 90 over the last ~6 % of the button height
  (no hard step: in Roblox a hard 3 px step at V 86 read as a grey line; owner review 2026-11-27). The pale zone is centred near 50 % of the
  height (reaches down to ~54 %), not 42 %.
- **Button corners are tight**: fill radius about 4 px on a 62 px button (6 % of the height; outer edge of the
  outline ~6 px). A radius of 8 reads too soft and pill-like. Card corners stay as before.
- **Button outline is about 5.5 % of the button height** (3.5 px on 62 px, measured as integrated darkness; the
  earlier "3 px" was a whole-pixel count), with the hard shadow one outline width below: ~8 px of black under the
  fill in total.
- **The centre is paler than v2 had it**: saturation ~54 at the centre of the upper rows (lowest pixel S 36),
  while the edges stay at ~80. Glow in the mock-up: peak alpha ~0.9, falling fast (0.62 at 30 %, 0.3 at 60 %).

![[Dark Candy UI Style - surface test v3.png]]
Left: reference. Middle: mock-up v2. Right: mock-up v3 (Figma section `Surface test v3`; the Robux and gift icons
are quick stand-ins).

Hues used by the reference (degrees): red 0, orange 22, gold 45, green 95, teal 175 (progress fill), sky 209,
indigo 234, violet 262, pink 329. Neighbours are at least ~22° apart. Hue stays constant inside one piece (drift
of 2-4° at most).

Sampled examples (body / rim / lip):
| Colour | Body | Rim | Lip |
|---|---|---|---|
| Green card | `144,254,62` | `113,253,28` | - |
| Green button | `156,255,80` → `96,253,7` | - | `101,227,0` |
| Sky card | `68,165,253` | `30,137,252` | - |
| Sky button | `76,169,254` → `16,126,255` | - | - |
| Red card | `254,46,46` | `255,18,20` | - |
| Close button | `254,53,55` → `239,0,3` | - | - |
| Gold card | `253,209,71` | `254,198,43` | `212,147,0` |
| Orange card | `254,120,44` | `255,102,15` | `227,81,0` |
| Violet card | `136,70,255` | `113,31,254` | `94,0,214` |
| Indigo card | `66,86,255` | `22,47,253` | - |
| Pink gift button | `255,77,168` → `255,10,133` | - | `200,0,68` |
| Gold banner | centre `255,226,127`, edge `253,207,67` | bottom `255,189,4` | - |
| Green banner | centre `201,255,130`, edge `148,255,68` | bottom `95,252,4` | - |
| Progress fill (teal) | `0,226,207` flat | - | - |
| HP bar | `109,251,189` → `21,253,36` (the one hue-shifting gradient) | - | `60,185,11` |

(Superseded by "Coloured text is a gradient" below.) Coloured text (fill / stroke): grey `227,232,234` / `51,55,57`; mint `168,236,196` / `25,56,38`; lavender
`212,184,251` / `43,36,57`; peach `251,198,170` / `58,42,37`; notice green `164,248,153` / black.
Rarity is shown **only** by the tint of the `1/N` text (grey → mint → blue → lavender → peach); cells stay dark.

## What the colours mean
- Green = buy / claim / the positive action. Red = close. Pink = gift (the small square next to a price).
- Sky blue = neutral action (equip best), owned upgrade node. Gold = featured offer, currency, an open node.
- Grey = unavailable. Teal = progress. Card colours in the shop carry no meaning: they only separate offers.

## Outline and shape
- Outline: pure black. Window ~6-8 px at 1080p; cards, buttons, cells ~4 px; the bottom edge is about twice the top
  (measured on a value cell: 4 px top, 8 px bottom).
- Corners: small radius, ~8-10 px on windows and cards at 1080p. Bars and HUD pills are full capsules.
- No inner light border. The only inner treatment is the saturated rim on coloured cards.

## Coloured text is a gradient (owner's point, measured 2026-11-28 on refs 37-43)
The owner asked for the text to be studied closely: every coloured text in the references is a **vertical
gradient**, and its stroke is not black. The earlier "fill / stroke" pairs above were one flat sample each; the
table below replaces them. In Roblox: `Kit.tint(label, "GOLD")` ([[Dark Candy UI Kit]]).
- **Fill**: one hue, pale at the top (S 20-43, V 100), about halfway at 40 % of the glyph height, most saturated
  at the bottom (S 45-74, V 88-100). The later, "rarer" tints start more saturated and end a little darker.
- **Some tints drift toward the cooler neighbour hue** on the way down: aqua 159 → 180, teal 169 → 184, ice
  200 → 217, orchid 288 → 273. Most keep their hue within 2-3°.
- **Stroke**: the same hue, dark: S 25-57, V 24-31. Never black. The bottom of the stroke is heavier, in that
  same dark colour.
- **White text stays plain white with a black stroke** (item names, the number on a bar, button labels).
- Grey (the commonest tier) is the one near-neutral tint: `240,240,240` → `206,215,221`, a hint of blue.

| Tint | Top | 40 % | Bottom | Stroke | Seen on |
|---|---|---|---|---|---|
| GREY | `240,240,240` | `221,231,236` | `206,215,221` | `51,55,57` | 1/3, 1/5 |
| LIME | (not measured) | `187,255,170` | `154,255,126` | `55,78,52` | 1/8, 1/11 |
| MINT | `169,243,198` | `149,235,182` | `109,224,153` | `49,76,61` | 1/35, 1/57 |
| SKY | `177,235,246` | `160,223,249` | `129,202,252` | `56,73,76` | 1/103 … 1/415 |
| LAVENDER | `225,208,255` | `207,173,255` | `183,135,255` | `68,59,84` | 1/719 … 1/2.39K |
| PEACH | `255,199,171` | `255,183,149` | `255,159,114` | `71,50,41` | 1/4.27K … 1/57.4K |
| GOLD | `255,239,170` | `255,233,150` | `255,223,110` | `78,73,47` | 1/86.1K … 1/404K |
| AQUA | `148,255,217` | `100,255,198` | `73,232,231` | `34,78,69` | 1/538K … 1/3.11M |
| ORCHID | `237,176,253` | `228,146,254` | `193,119,255` | `62,43,70` | 1/4.78M … 1/39.1M |
| RED | `255,140,140` | `255,91,91` | `207,54,54` | `78,35,33` | 1/1.07B … 1/2.77B |
| ICE | `202,237,255` | `169,227,255` | `144,186,255` | `45,57,63` | 1/4.39B … 1/414B |
| PINK | (not measured) | `255,162,231` | `255,111,211` | `78,44,63` | 1/673B, 1/1.07T |
| VIOLET | `183,153,255` | `162,116,255` | `132,90,233` | `43,33,65` | 1/6.15Qd |
| TEAL | `145,255,235` | `99,255,229` | `72,230,240` | `30,65,61` | 1/14.9Qd … 1/89.7Qd |
| PURPLE | `225,167,252` | `210,132,254` | `167,91,226` | `52,33,64` | 1/143Qd … 1/552Qd |
| GREEN | `147,255,181` | `102,255,155` | `71,226,131` | `27,63,41` | 1/1.50Qn |
| JACKPOT | `255,242,160` | `255,232,117` | `255,177,54` | `62,25,8` | the big announcement number (ref 39) |

Values are medians of the fill pixels per row; the cleanest readings are the labels over black silhouettes
(ref 43, and two cells of ref 38). The two unmeasured tops (art behind the text) are extrapolated in the kit.
Which tint belongs to which odds range is that game's choice, not a rule.

![[Dark Candy UI Style - text tints.jpg]]
The kit's tints in Studio (Edit capture).

## Progress bar (measured 2026-11-28 on ref 44)
- A capsule: black outline about 4 px on top and about twice that underneath, on a 68 px tall bar.
- Track: near-black `15,16,23`, a little lighter toward the bottom (`26,27,33`).
- **Fill: a left-to-right gradient, teal `0,245,198` → blue `0,123,250`, flat from top to bottom** (no gloss, no
  lip). This replaces the flat teal recorded earlier.
- The number is white with a black stroke and large: about 60 % of the bar's height.
- **An icon about 1.6 x the bar's height overlaps the bar's left end**; a small white caption sits above the
  bar, starting right of the icon. The icon is what makes the bar more than a plain bar.

## Text
- Heavy geometric sans (looks like Montserrat Black; unverified), white, black stroke ~10 % of the cap height with
  a heavier bottom. CJK text falls back to a system bold face in the references.
- Window title sits **outside** the window, overlapping its top-left corner; large, white, stroked.
- Section titles inside a shop: centred white text, with a smaller plain line under it.
- Text never sits on a white or light surface.

## Window anatomy
- Centred, about 55-60 % of the screen width. Dark body with the black outline. **No header bar.**
- Red square close button overlapping the top-right corner. Extra actions (sort, equip best) are buttons on the top
  edge, left of the close button.
- Tabs that switch the window's content are dark square tiles **outside the window on its left** (icon + label;
  the selected one gets a white border).
- Content is a grid of same-size dark cells, or rows of "icon + dark value cell". A selected cell gets a white
  border; an undiscovered item is a black silhouette named `???`.
- A detail panel (ref 06) is a second dark panel inside the body, one step lighter, on the right.
- Shop: one scrolling dark body; full-width banners first (featured), then a section title and three equal cards
  per row. The card's icon is large and overflows the card's top edge. Card bottom row: wide green price button +
  small pink gift square.

## HUD anatomy (one game; placement is the owner's call per project)
- Bottom centre: three action buttons with **no tile behind them**: icon only, label overlapping the icon's lower
  fifth, the main action in the middle and about 30 % larger. Red round count badge on the top-right.
- Right edge, middle: a column of three icon buttons (shop, rebirth, index), each with a small capsule bar under it.
- Left edge, middle: currency as an icon and a large stroked number, no panel.
- Bottom left: small stat chips (icon with the value over its lower half); hovering one opens a tooltip table.
- Top centre: the latest result, with a thin white streak on each side.
- HUD pieces never sit on a panel; only windows, tooltips and item slots have the dark surface.

## Icons
Icons are a note of their own: [[Dark Candy Icons]] (rules, steps, Figma helper code, worked examples, the
approved set of 24). In short: chunky low-poly solids with straight edges, a soft gradient per face, one hue per
object, a thick side, a glossy lit face and a thick black outline. Item art (the collectable creatures) is a
different family: 3D renders with the same black outline added.

## Differences from Classic Stud (so the two are not mixed)
| | Classic Stud | Dark Candy |
|---|---|---|
| Surface | stud / inlet texture everywhere | flat, no texture |
| Window | bright header bar + slate body | no header; title and close overlap the corners |
| Body colour | purple-grey `64,58,80` | navy-black `25,27,40` |
| Gradients | hue shift (lime → green, magenta → violet) | one hue, saturation only |
| Borders | dark outer + lighter inner | black outer only (+ saturated rim on cards) |
| Decoration | sunburst, gloss bands, glints, ribbons | none |
| Rarity | coloured cell backgrounds | tint of the number text only |

## Not done / open
- Second reference game (the layout source) not analysed yet.
- Not formally registered (owner's call). Step 4 of "Adding a new style" in [[UI Styles]]: the Shop sample was
  built and approved. A HUD sample was built 2026-11-28 (`StarterGui.DarkCandyHudSample`, [[Dark Candy UI Kit]] "Worked example:
  HUD"), approved by the owner after the text and bar rework. A list screen (Index) was built the same day
  (`StarterGui.DarkCandyListSample`), look approved by the owner. Still missing: motion parameters, the relink test, a
  blind test.
- Sandbox samples (state of 2026-11-28, moved here from the former Dark Candy Handoff note): no playtest and no
  phone-size check of the three samples (Edit captures only); the list sample's `CellTemplate` + tag swaps were not
  run in a playtest. The live Shop sample was last changed in place (icon images); the Kit note's builder files
  carry the same icon ids but were not re-run, so a rebuild from the note should match (unverified). The Shop
  sample was not rebuilt or re-captured after the sheet rebuilds of 2026-11-28.
- The Shop sample was rebuilt with the glow layer and the v3 button proportions (owner approved mock-up v3,
  2026-11-27) and adjusted with the owner: round bottom corners (backing + face), soft button lip, card centre
  brightness matched to ref 16, soft shade under buttons built.

![[Dark Candy UI Style - roblox sample v3.png]]
Left: reference. Right: the Roblox sample (inset `UIShadow` shading, own gift icon; Studio capture, Edit).
- Font not identified. Corner radii and outline widths are read from screenshots of unknown UI scale: ratios are
  reliable, absolute pixels are not.
- Own icons: 75 approved and uploaded by the original owner (ids not included: upload your own copy; ids are per creator). The Shop sample shows only own icons.
- Card-colour choice per offer looks arbitrary in the reference; whether the owner wants a meaning rule is open.

## Changelog
- 2026-12-12: status: in use in one game (since 2026-12-03), not formally registered;
  open sample checks moved here from the deleted Dark Candy Handoff; the icon review history note was deleted
  (its conclusions are in [[Dark Candy Icons]]).
- 2026-11-28: owner's review of the HUD sample: study the text. Refs 37-44 added; coloured text measured as a
  vertical gradient with a same-hue dark stroke (17 tints); progress bar measured on ref 44.
- 2026-11-27: icon rules, method and history moved out to [[Dark Candy Icons]] and a review log (deleted 2026-12-12).
- 2026-11-27: icon rule added: no thin lines for detail, use faces; muscle, tap, clock, cash and book redrawn.
- 2026-11-27: icon set v4 approved as the direction; glints kept for shop art only; set v5 drawn (24 icons);
  muscle, tap, cash and clover redrawn after the owner's review.
- 2026-11-27: icon set v4: gloss bands, glints, stronger light / shade contrast, pips mapped to faces.
- 2026-11-27: icon set v3: per-face gradients, same-hue tones, thick straight-down sides, light rim.
- 2026-11-27: icon set v1 rejected (flat and round); refs 17-36 added; icon rules corrected (low-poly solids,
  straight edges, face tones, bevels); icon set v2 first batch drawn.
- 2026-11-27: icon set v1 (24 common game icons) drawn in Figma; not uploaded.
- 2026-11-27: gift icon approved, uploaded and used in the kit.
- 2026-11-27: icon test v2 (gift for the gift button) drawn in Figma; not uploaded.
- 2026-11-27: banners and rows measured (refs 07, 13) and matched in the Roblox kit.
- 2026-11-27: the Roblox kit now shades surfaces with an inset `UIShadow` (no glow image); measured values match
  ref 16 on cards and buttons.
- 2026-11-27: owner approved mock-up v3 (corner radius, centre brightness, outline width, no inner line); the
  kit and the Roblox Shop sample were rebuilt to it.
- 2026-11-27: owner: v2 surface feels right, buy button still off. Button proportions measured (text size, icon,
  gap, gift ratio, lip); mock-up v3 added.
- 2026-11-27: owner review of the sample: surfaces too flat. Ref 16 measured; two-direction shading and the
  base + white overlay method added (Figma mock-up).
- 2026-11-27: first kit, sheet and Shop sample built in the sandbox place ([[Dark Candy UI Kit]]).
- 2026-11-27: icon construction verified in Figma; icon test v1 (gem, key, gift) added, waiting for the owner's review.
- 2026-11-26: created as a research draft from 15 reference screenshots; colours sampled from pixels.

## Related
- [[UI]]
- [[Dark Candy Icons]]: how to draw an icon in this look (method, helper code, the approved set)
- [[Dark Candy UI Kit]]: the builder code and the Shop sample
- [[UI Styles]]: the style list and the steps for adding a style (registration still open)
- [[UI Rules]]: structure rules every style sits on
- [[Classic Stud UI Style]]: the registered style this one is compared against
