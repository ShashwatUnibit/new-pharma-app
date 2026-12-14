# Redesign Phase 1: Foundation (tokens, theme, fonts, icons)

**What:** Clarivance One design tokens wired into Flutter. No screens or components changed.

**Files**
- `lib/core/theme/app_colors.dart`: `AppColors` ThemeExtension, all 66 colour tokens, light + dark. Generated from `docs/ai/design-system/tokens.json` (aliases resolved); edit the JSON, not the values.
- `lib/core/theme/app_tokens.dart`: spacing, radius, border, sizes/layout constants, durations, easing, shadows (light/dark).
- `lib/core/theme/app_typography.dart`: Lexend M3 type scale + price styles (tabular figures) + button label.
- `lib/core/theme/app_theme.dart`: `lightTheme`/`darkTheme` built from tokens (ColorScheme + app bar, buttons, fields, card, chip, tabs, nav bar, sheet, dialog, snackbar, progress). Legacy colour constants kept for unconverted screens.
- `lib/core/utils/theme.util.dart`: `context.appColors`, `context.appShadows`.
- `lib/main.dart`: `darkTheme` + `themeMode: ThemeMode.light`.
- `pubspec.yaml`: Lexend fonts block; `material_symbols_icons` (spec requires `Symbols.*_rounded`).
- `test/theme_test.dart`: smoke test.

**Decisions**
- ColorScheme mapping: tertiary = accent (lime), secondaryContainer = primary-container (M3 nav/chip indicators), surfaceTint transparent.
- Dark theme shipped but app forced to light until screens stop using hard-coded colours.
- Existing screens now pick up the new ColorScheme/text theme; old code that misused roles (`scrim` as green, `surfaceContainer` as grey, ~30 refs) will look off until each screen is rebuilt.

**Verification**
- `flutter analyze` on changed files: no issues; whole project 600 issues before and after (all pre-existing).
- `flutter test test/theme_test.dart`: pass. Not run on a device.

**Follow-ups**
- `main.dart` pins `textScaler` to 1.0; spec requires layouts to work at 1.3×. Revisit once screens are rebuilt.
- Switch `themeMode` to `system` after all screens use tokens.
