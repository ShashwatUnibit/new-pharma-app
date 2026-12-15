# All Categories page

**What:** `category.view.dart` rebuilt to match `04-Browse-01`. Same class, route and navigation.

**Files**
- `lib/features/categories/view/category.view.dart`.
- New in `lib/core/design_system/`: `ReferenceBar` (back, title, trailing action), `CategoryPanel` and `OrnamentHeading` (moved from Home), `CircleIconButton` and `CartCircleButton` (moved from the Home header; `.compact` is the 40 dp one).
- `AppButton.outlined` has a `pill` option.
- `category_component.dart` and `home_header.dart` now use the shared widgets.
- `test/features/categories/all_categories_view_test.dart`.

**Decisions**
- "{n} Products" shows only when the server sends a count above 0. The old "100+ products" fallback was made up, so it is gone.
- The server's category images are shown, not the PNG's sample icons.
- The panel has an 8th tint (grey) from the PNG. Home shares the panel, so its 8th tile is grey too, and later tiles shift by one tint.
- The grey ring round the cart in the PNG is a browser default button border: not copied.
- Button is 40 high (user's rule), with the PNG's rounded ends.
- With no categories the heading and panel are hidden; the help card stays.

**Verification**
- Rendered at 390 @2x and compared with the PNG. 320 and 430 dp with 1.3x text: no overflow.
- `flutter analyze` on the changed paths and the full `flutter test` (47 tests): pass.
- LAVA phone (360 dp, development server): page, real counts and images, cart badge, scrolling and Contact Support seen; Home still looks right. Not tried there: tapping a tile, Back, the cart button, dark theme.

**Follow-ups**
- Sub-categories can reuse `ReferenceBar`, `OrnamentHeading` and `CategoryPanel`.
