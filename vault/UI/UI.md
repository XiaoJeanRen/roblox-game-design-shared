---
type: map
---

# UI

Map of UI notes: rules, layouts, reusable UI patterns. Claude skill for UI work: `roblox-ui`.

## General (every project, every style)
- [[UI Rules]]: scaling (ResponsiveUIScale), layout, text, buttons, stroke / corners, content, ownership
- [[StarterGui UI Build Workflow]]: AI builds UI as StarterGui instances (builder module + structure checks),
  loading builder files, checking the result, GUI engine facts, picking images, phone fit
- [[UI Styles]]: styles are opt-in (owner names one per game); the style list, how to pick, converting a reference,
  adding a new style
- [[UI Interaction and Motion]]: when UI moves and what motion may touch, button feedback, window open / close,
  count-up, pulse, sound cues; the `UIMotion` module and its edit-time prep tool; per-style parameters
- [[Selling UI]]: any UI or icon that sells a product (shop, product card, offer button): the questions to answer
  first (product, key information, colour, layout, temptation), patterns for value / quantity / tags / buttons,
  seven reference shops read one by one

## Research and decisions
- [[Vide Evaluation]]: the Vide reactive UI library, **not adopted** (owner, 2026-11-25); how each way of using it
  fits the StarterGui rule, costs, a small trial against plain binding code

- [[StyleSheet Evaluation]]: Roblox's built-in UI styling as the carrier of a style's look; fits the StarterGui
  rule, full-screen trial and playtest passed (same look, 40 % fewer instances), **adopted** (owner, 2026-11-25);
  working rules are in StarterGui UI Build Workflow "Look through StyleSheets"

## Styles (used only when the owner asks for that style)
- [[Classic Stud UI Style]]: the Roblox "Classic" stud look (textured panels, hue-shift gradients, outlined heavy text, sunbursts), colours, components, image asset ids
- [[Classic Stud UI Kit]]: builder code for that style (structure kit + StyleSheet builder) + worked Shop, HUD and
  Inventory (list screen) examples, motion parameters
- [[Classic Stud UI Conversion Examples]]: a screenshot in another style → the Classic style: block → kit mapping, four before / after builds
- [[Dark Candy UI Style]]: **in use in one game (since 2026-12-03); not formally
  registered**: dark navy surfaces, equal-brightness candy colours, black-outlined low-poly icons; colour recipe
  and surface shading measured from references
- [[Dark Candy UI Kit]]: builder code for it (structure kit + StyleSheet builder, colours from one hue number) +
  worked Shop, HUD and Index (list screen) examples
- [[Dark Candy Icons]]: how to draw an icon in that look (low-poly solids, per-face gradients, gloss): rules,
  steps, Figma helper code, worked examples, shop art, game logo

## Related
- [[Home]]
