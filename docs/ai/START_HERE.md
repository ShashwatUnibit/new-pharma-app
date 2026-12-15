# Clarivance One redesign: start here (for Claude Code)

Everything you need to implement the redesign is in this repo. You don't need claude.ai links.

**The job now: make every present page match its mockup PNGs exactly, one PNG per state. Rules and protocol: `docs/ai/IMPLEMENTATION_PLAN.md` (read first). Checklist of every state and its page file: `docs/ai/SCREENS.md`.**

| What | Where |
|---|---|
| Approved spec (tokens, components, every screen, copy changes) | `docs/ai/DESIGN_HANDOFF.md` |
| Design tokens as data (light + dark) | `docs/ai/design-system/tokens.json` |
| Same tokens as CSS variables, for reference | `docs/ai/design-system/tokens.css` |
| Brand rules and layout rules | `docs/ai/design-system/README.md` |
| Component specs (one README per component) + HTML reference markup | `docs/ai/design-system/components/<Name>/README.md`, `preview.html`, `components/bundle.css` (exact px values) |
| Mockup of every screen and state (390 dp wide, @2x PNG) | `docs/ai/mockups/NN-Flow-NN-<code>-<state>.png` (code = A5/A6.x in the handoff) |
| Fonts to bundle | `assets/fonts/Lexend-Regular.ttf`, `-Medium`, `-SemiBold`, `-Bold` (includes ₹), `OFL-Lexend.txt` |

Rules:
- Every screen must match its mockups 1:1, in every state. Colours come **only** from `tokens.json` (the Lagoon palette).
- Icons: Material Symbols **Rounded** (package `material_symbols_icons`, use `Symbols.*_rounded`).
- `bundle.css` / `preview.html` are web reference only: read their numbers (px = dp); don't port HTML.
- Before building each screen, open its PNGs in `docs/ai/mockups/` and the matching section of `DESIGN_HANDOFF.md` §8.5.

pubspec fonts block:

```yaml
flutter:
  fonts:
    - family: Lexend
      fonts:
        - asset: assets/fonts/Lexend-Regular.ttf
          weight: 400
        - asset: assets/fonts/Lexend-Medium.ttf
          weight: 500
        - asset: assets/fonts/Lexend-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/Lexend-Bold.ttf
          weight: 700
```
