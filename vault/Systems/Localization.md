---
type: reference
source: Roblox localization docs read 2026-12-11 (overview, localize-with-scripting, translate-dynamic-content, add-translations, language-codes, automatic-translations, LocalizationService, GuiBase2d.AutoLocalize); built in one project (2026-12-11)
---

# Localization

How to translate a game whose text is mostly built in code (numbers, names and creature words put into sentences).
Roblox's own route (cloud localization table + automatic translation) only fits fixed text; code-built text
needs our own layer.

## The approach
- **One small module, lookup by the English text.** The English string is both the key and the fallback, so a
  missing translation shows English, never a blank or a raw key. Translations live in code modules beside it
  (one per language, `{ ["English"] = "translation" }`), so they reach Studio with the code and work in every
  Studio playtest. A Node checker lists every English string from the code and reports missing, stale and broken
  entries per language.
- **Whole sentences with placeholders** (`"{1} summoned {2}!"`), never English pieces joined with `..`: word order
  differs per language. Plurals as a block (`{1|Token|Tokens}`) with the form count each language needs (ru / pl 3,
  CJK / th / vi / id 1).
- **The server sends packed messages** (template + values), never finished English: each client resolves them in
  its own language. World text set by the server (signs, ProximityPrompts) gets the template as attributes plus a
  tag, and clients render it.
- **Language:** `LocalizationService:GetTranslatorForPlayerAsync(player).LocaleId` (follows the player's in-game
  language picker, changes live), falling back to `Player.LocaleId`. Map locale ids to the table's codes
  (zh-cn/sg → zh-hans, other zh → zh-hant, else the base code).
- **AutoLocalize off on GUIs we translate ourselves** in the languages we cover (or Roblox machine translation
  translates our text again); left on for the other languages, so Roblox automatic translation still helps there.
  AutoLocalize must be false on the GUI and its ancestors to stop it (GuiBase2d docs).
- Keep a **glossary per language** (core game words, rarities, zone names, units, odds format) and give it to every
  translator, or the same word comes out differently on each screen.

## Facts to remember
- `string.upper` only changes ASCII: use a Unicode-aware upper for "ALL CAPS" titles (Turkish i → İ).
- Number short forms ("14.5K") stay as they are in every language (Roblox convention); odds read "1 in N" through a
  template per language, percent through a template ("{1} %" in fr / de, "%{1}" in tr).
- No Open Cloud API uploads a localization table or game-info translations (checked 2026-12): the CSV goes in by
  Studio Localization Tools or the Creator Hub; store name / description / product and badge names in the Creator
  Hub Translator Portal. Supported languages and "use translated content" are game settings in the Creator Hub.
- The cloud table has no plural syntax: an ICU block (`{1, plural, ...}`) is refused with "Invalid entry ... Invalid
  parameter index" at every start. Leave plural strings out of the CSV; our own layer fills them.
- Right-to-left (Arabic): Roblox does not mirror layouts. A UI with icons before numbers, "3 / 25" counters and
  bars filling rightward needs its own RTL work first; until then leave Arabic to automatic translation.

## Related
- [[Systems]]
- [[Code Stack]]
- [[Code Quality Rules]]
