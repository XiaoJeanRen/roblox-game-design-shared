---
type: workflow
status: first version, from 20 owner-picked shop screenshots of seven games (2026-12-09); applied once (one project's shop)
updated: 2026-12-09
---

# Selling UI

Rules for any UI or icon whose job is to sell a product: a shop window, a product card, an offer button on the
HUD, a pass prompt, the icon of something for sale. General layer: it holds in every look. The look itself
(colours, surfaces, outline) comes from the game's style ([[UI Styles]]); structure and scaling from [[UI Rules]].

Source: 20 screenshots the owner called very well made, seven different games, in
`Attachments/style-ref/shop-selling/` (`shop-sell-ref-<letter><n>-...`; the letter is the game). The games are
described one by one in "What each reference game does" below, because their shops have different jobs; the rules
here are what repeats across them.

![[shop-sell-ref-a1-featured.webp]]

## Answer these before designing a card
Write the answers down (in the project note) for every product. A card that cannot answer question 2 in three
words is not ready to be drawn.

1. **What is sold, in the player's words?** Not the system's name ("Training ladder step 3") but what the player
   gets ("train x4 faster"). Is it permanent, timed, or used up? For everyone on the server or only the buyer?
2. **What is the ONE key piece of information?** Pick exactly one per card; it gets the largest text on the card.
   It is nearly always a number with a unit:

   | Product type | Key information | Example in the references |
   |---|---|---|
   | A step up (boost, ladder, upgrade) | now → next | "x1 → x2", old machine → new machine (c4) |
   | A pack of a currency / a stat | the amount it gives | "+$47.3T", "+150K SPEED" |
   | A pack of items | the count | "x5", "x12" |
   | A permanent pass | the benefit as a value | "x2 Money", "+1 Equip" |
   | A bundle (starter pack) | the contents as pictures + the price cut | five tiles + ~~499~~ 9 |
   | A cosmetic / status | the thing itself, shown as worn | the name tag drawn in its style (a2) |

3. **What proves the value?** Quantity that can be seen (a pile that grows with the tier), a bonus written as a
   gift ("4 + 1 FREE", "+50% bonus"), a tag on one tier ("Best Value"), a struck-out old price, "ONE TIME",
   a countdown. Use only what is true for the product; the numbers come from the config, never typed by hand.
4. **What colour is this product type?** One hue per type across the whole game (the luck product is green on
   its card, its HUD icon, its notice). The card's background carries it; the window around the cards is neutral.
5. **How big is its card, and where?** Size and position follow importance, not the data model: see Layout.
6. **What makes it tempting?** A big icon that breaks out of its card, the result rather than the mechanism
   (the rare pets you may get, not a formula), and something that moves a little.

## Patterns, and when to use each
### Text
- **One big value, one small line, one price.** Three text sizes at most on a card: the key information (largest,
  outlined, often white → gold), the name or one explaining line (small), the price (on the button). A second
  sentence means the card is doing two jobs.
- **now → next for anything with steps.** Show the value the player has and the one the purchase gives, joined by
  an arrow; the "next" value is larger and in the accent colour. Never the whole ladder (the same rule the owner
  set for milestone tracks in [[UI Rules]], Content).
- **The unit is quieter than the number** ("+150K" green, "SPEED" white; f1 "1x → 2x").
- **Where to use it** goes in the section's sub-line when a product is not used at once ("activate it in your
  backpack", d5): one line under the section title, not on every card.

### Quantity and value
- **The pile grows with the tier**: one item → a few → a heap → a sack → a chest. The picture alone must rank the
  tiers when the numbers are covered. Each tier is its own picture (not the same icon three times), drawn larger
  for the bigger tier.
- **Bonus as a gift**: "4 + 1 FREE", "(+50% bonus)" under the count, in the accent colour, only on tiers that
  really are cheaper per unit. Compute it from the prices.
- **One value tag per row**, on the tier you want sold (usually the largest): a tilted or pill tag that sticks out
  of the card's corner. **It must not cover the product picture**: put it on a corner the picture does not
  reach (a round seal on the top left corner worked; a ribbon across the picture and a tab above the card were
  both rejected by the owner).
- **Anchor price**: a bundle shows the summed price struck out beside the real one (d1: ~~499~~ → 9). Only for a
  real bundle whose parts have prices.
- **Scarcity tags** ("ONE TIME", "New tags in 1h 35m"): a small tilted tag on the corner or a pill by the title.
  Only when the limit is real and enforced by the server.
- **Owned / stock**: a consumable shows "You own: N" just above its price (d8); a pass that is owned swaps the
  price for OWNED in a quieter button; a consumable the player holds can carry its USE button on the same card
  (e1).

### Icons for sale
- Drawn in the game's own icon style, never a stock symbol: the shop is where the icon set is seen largest.
- **Larger than its box**: the icon overlaps the card's top or side edge (d2, c3, f1). It is the first thing
  read; the text explains it.
- Dark outline and a bottom-heavy shadow so it holds on a bright card; two or three white glints on the lit edge
  mark "shop art" (not used on plain function icons).
- A multiplier pass burns its value into the icon ("x2" badge on the cash, b1); a "+1" pass shows the thing with
  a big "+1" (d3).
- A random / luck product may show **what can come out** (f1: the rare pets) instead of a clover.
- A bundle's contents are small tiles in a row, each with a two-word caption and its amount (a1, d1).

### Colour
- Card background = product type, saturated, top lighter than bottom; the window frame and the scroll area are
  dark or white so only products have colour.
- **One colour is reserved for "pay Robux"** (green in six of the seven games) and appears on nothing else in
  the window. A button that spends a soft currency has another colour (blue with the gem icon in a2, purple in
  c4), so the player knows what is being spent before reading.
- Gift buttons have their own colour (purple / pink) and only an icon.
- Disclosure buttons (ODDS) are grey-dark and small: present, never competing with the price.

### Layout of the window
- **One scrolling page**, most important on top. Tabs, when present, are jump links to sections of that page
  (a1 / a2: the Codes tab scrolls down), not separate pages: nothing is hidden behind a tab.
- **Top = featured banners** of unequal width (two thirds + one third, then a full-width one): the products that
  convert a first-time buyer or that everyone wants (server boost, starter pack, the repeatable luck item).
- **Then sections with a centred title** (a pill or outlined text, optionally one grey sub-line), each a grid:
  3 per row for passes and packs with icons that need room, 4 per row for small consumables, full-width rows for
  boosts that need a sentence.
- **Card size follows price / importance**: the two dearest packs get a wider card in their own row (c2), the
  tagged tier may be a little taller (b2).
- **Order inside a row**: cheapest left, dearest right; the tagged one last.
- A product appears once in a window (owner rule); a featured banner replaces its grid
  card, it does not repeat it.
- **Codes go last**, as one wide bar: a line that says where codes come from, the input, a big REDEEM (a2, c1).

### Buttons on a card
- **Price button**: bottom of the card, full width of the text column (or bottom-right on a banner), the Robux
  mark + number, nothing else on it. Extra facts ("Lasts 30 minutes!") go right under or above it, small (f1).
- **Gift button**: a small square with the gift icon touching the price button (right of it in a1 / d, left of
  it in c). Alternative for a shop with many giftable products: one "GIFT" toggle in the window's header that
  turns every price button into a gift button (b1); it saves a button per card.
- **ODDS button**: a small dark pill in the card's top-right corner (a1, d2), or top-left when a tag sits right.
- A banner with tiers (a1 Jackpot) puts each tier's own price + gift under that tier.
- Whole-card-as-button with the price printed on it and no button shape (g1) fits a very young audience and
  very few products; it cannot carry a gift or odds button.

### Feedback (what can be seen in the stills, plus what the genre does)
- Buttons have a thick darker lip under them (they look pressable) and dip on press.
- Value tags are tilted; rays or soft bursts sit behind icons; glints on icons. In motion these are the parts
  that move: the tag bobs, the rays turn, a shine crosses the main price button every few seconds. Motion rules:
  [[UI Interaction and Motion]]. Keep the moving parts to the one or two products being pushed.
- After a purchase the card answers (flash, the amount flying to its HUD counter); the state on the card changes
  at once (next step, OWNED, new count).

## What each reference game does (do not blend them)
- **a: pixel fishing game** (a1, a2). Dark window with a gold frame; a tab bar of jump links in the title band.
  Top: Server Luck (green, two thirds; "x1 → x2" is the largest text; one line; ODDS pill; one price) beside a
  Starter Pack (orange, one third; four content tiles with captions, the rarest with its odds; "ONE TIME" tag
  outside the corner; price 64). Then one full-width banner for the repeatable luck item with three tiers inside
  it (growing piles, "x1 / x5 / x12", "4 + 1 FREE", BEST VALUE on the last, price + gift under each). Name tags
  are sold with soft currency: the tag itself is the picture, the button is blue with the gem. Codes last.
  Intent: sell luck first, to everyone; pixel icons match the game's world.
- **b: purple shop** (b1, b2). Narrow window, one "GIFT!" toggle in the header. Section titles are dark pills
  with a line each side. Passes two per row: name top-left, icon in a pale disc with the "x2" on the icon, one
  sentence, price bottom-right; background = the stat's colour. Packs four per row: growing pile on a sunburst,
  the amount in a dark pill, price full width, value tags Good (blue) / Great (orange, card raised) / Most
  (rainbow); red cards for one stat, green for the other. Intent: many cheap packs of two stats, colour tells
  them apart at a glance.
- **c: green shop** (c1-c4). Packs 3 per row, the two dearest 2 per row (bigger cards for bigger prices); the
  amount is printed over the foot of the pile, number in colour, unit white; gift button left of every price. An
  upgrade is shown as old machine → red arrow → new machine with two buttons, Robux (green) and game money
  (purple). Codes is an illustrated banner with a headline question. Intent: the same loop product (speed,
  money) in six sizes; the pile does the selling.
- **d: slime dice game** (d1-d9; the look the Dark Candy style was derived from). Starter pack first: gold
  banner, five content tiles (caption above, amount in the corner), ~~499~~ → 9. Then Server Luck (green,
  "x1 → x2", next value gold). Passes 3 per row, each its own colour, the icon far larger than the card's top.
  Jackpot rolls: three cards, "1 / 5 (4+1) / 12 (8+4)". Consumable sections have a sub-line saying where to use
  them. Food bundles list contents and the total in brackets. Boosts are full-width rows with "You own: N" over
  the price. Coins: growing piles with "(+50% bonus)". Intent: convert with a 9-Robux starter pack, then sell
  luck in every form.
- **e: premium shop in a lobby** (e1). Not a window: a column in the lobby screen. One permanent perk banner,
  two timed boosts each with USE (dark) + buy (green) + gift (purple) on the card, a "you have spent R$ N, next
  reward in M" track with reward boxes, and a ladder of supporter titles from 64 to 8,000, each in its own
  rarity colour with a creature. Intent: an older audience; sells status (chat tag) and rewards total spending
  rather than power.
- **f: one server-luck banner** (f1). The stat's name with the key word in colour, "1x → 2x" with the next value
  in rainbow, the pets you may get piled over the banner's top-right edge, price bottom-right with "Lasts 30
  minutes!" under it. Intent: sell the outcome.
- **g: pet game's exclusive shop** (g1). White rounded window, tilted title with the basket icon out of the
  corner. Five cards (two wide on top, three below), soft gradients, one hue each; name with "!", icon left, two
  or three words of benefit, the price printed large with the Robux mark and **no button shape**: the card is
  the button. Intent: a young, touch-first audience; five premium passes, nothing else.

**What differs and why.** What sits on top follows what the game most needs to sell first: a starter pack where
converting a new player matters (d), server luck where the shop sells to a whole server (a, f), the dearest
passes where the audience is whales of a pet game (g). Card colour means product type everywhere, but the frame
is dark where icons are bright pixel / low-poly art (a, d) and white where the game world is pastel (g). Gifting
is per card where there are few products (a, c, d, e) and one toggle where there are many (b). Text gets
shorter as the audience gets younger (g: three words; e: full sentences).

## Checklist before showing a selling UI
- [ ] Every card: the key information is the largest text, and it is a value, not a name.
- [ ] Cover the text: do the icons alone rank the tiers and tell the product types apart?
- [ ] The pay colour appears only on pay buttons; soft-currency buttons differ.
- [ ] Every tag, bonus and struck-out price is computed from config and true.
- [ ] No product twice; the most important product is visible without scrolling.
- [ ] Paid random items carry their odds button (Roblox's paid random items policy; the project's own note).
- [ ] The price button holds only the price.
- [ ] After a purchase the card changes state at once.
- [ ] **Shown as a full layout mock before it is built.** Draw the whole window in Figma at the root's design size
  with the real pictures and texts, and get the owner's yes on that image. A shop built straight from rules was
  rejected as a whole; the same content drawn first took several small rounds and was then built once.

## Changelog
- 2026-12-09: created from the owner's 20 reference screenshots.
- 2026-12-09: value tag must not cover the picture; "full layout mock before building" added to the checklist
  (both from the owner's review of one project's shop).

## Related
- [[UI]]
- [[UI Rules]]: structure, scaling, content rules (pictures and short values)
- [[UI Interaction and Motion]]: how the moving parts move
- [[UI Styles]]: the look comes from the game's style, not from this note
- [[Dark Candy Icons]]: "Shop art" for that style's icons
