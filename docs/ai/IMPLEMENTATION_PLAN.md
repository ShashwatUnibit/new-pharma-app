# Clarivance One: implementation plan (redesign + GetX → Bloc/MVVM + go_router)

> The plan every Claude session follows. Read this file first, then open `SCREENS.md` and take the first page with an unticked state. Read nothing else up front.

## 1. Goal

1. **Now (UI):** make every present page look exactly like its mockups, in every state. This is the whole job until `SCREENS.md` is fully ticked.
2. **Later (code structure):** move state from GetX/Riverpod to flutter_bloc and restructure go_router (phases 4 to 6). Don't start this unless the user asks.

API calls, payloads, flows and business rules stay the same.

## 2. How the mockups work (user's rule)

- File name = `NN-Flow-NN-<handoff code>-<Screen>-<state>.png`. Files with the same screen name are **states of one page**, not separate pages. Example: `Login-empty`, `Login-sending` and `Login-errors` are three states of `login_view.dart`.
- The PNG is the specification. Copy its layout, sizes, spacing, colours, icons and text exactly. Don't redesign, simplify, add or leave out anything.
- Change the UI **inside the present page file** listed in `SCREENS.md`. Keep its route, class name, controller and API calls. Create a new page, sheet or dialog only where `SCREENS.md` says "New", and split widgets into the feature's `widgets/` folder only when the file gets hard to read.
- The state in the file name says **when** it shows. Drive it from the page's existing controller (loading flag, error, empty list, guest, ...). If the controller lacks that state, add the smallest field for it.
- When the user's message and a PNG differ, the user wins. When the PNG and `DESIGN_HANDOFF.md` differ, the PNG wins.
- Sizes or styles the user edited by hand stay as they are, even if they differ from the PNG.
- PNGs are 390 dp wide at 2x: divide pixels by 2. Sample values in them (names, prices, versions) are placeholders: show real data. Layouts must also work at 320 to 430 dp.

## 3. Architecture rules (MVVM with Bloc)

**For phases 4 to 6 only.** During the UI work keep each page's present GetX controller. The **UI** bullet below applies from now on.

| MVVM layer | What | Where |
|---|---|---|
| Model | API models (existing `lib/data/models/`, keep them; don't rename JSON fields), repositories, data sources | `lib/data/models/`, `lib/features/<f>/data/` (shared repos: `lib/data/repositories/`) |
| ViewModel | `Cubit` + immutable `State` (use `Bloc` only when events need transforms, e.g. search debounce) | `lib/features/<f>/presentation/view_model/` |
| View | Screens and feature widgets: stateless, render state, forward user intents | `lib/features/<f>/presentation/view/`, `.../widgets/` |

Feature folder:
```
lib/features/<feature>/
  data/            <feature>_repository.dart (+ remote data source if large)
  presentation/
    view_model/    <feature>_cubit.dart, <feature>_state.dart
    view/          <feature>_screen.dart
    widgets/
```
Rules:
- **Cubits** take repositories via the constructor, never `BuildContext`, never import `go_router`, `Get`, widgets or toasts. They expose state only.
- **State**: one class extending `Equatable` with `ViewStatus status` (`initial, loading, success, empty, failure`; in `lib/core/bloc/view_status.dart`), data fields, `AppFailure? failure`, and `copyWith`. One-shot outcomes (navigate, toast) are status/flag transitions handled in a `BlocListener` with `listenWhen`.
- **Views**: `BlocBuilder`/`BlocSelector` for UI, `BlocListener` for navigation and toasts. Navigation only through `context.goNamed/pushNamed` in views.
- **Repositories** return `Result<T>` (sealed `Success`/`Failure` with `AppFailure`), never throw to the UI. Only repositories call the API client.
- **DI**: `get_it` (`lib/core/di/injector.dart`, `sl<T>()`). Repositories and API client are lazy singletons. App-scoped Cubits are singletons provided at the root with `BlocProvider.value`. Screen Cubits are created in the screen's `BlocProvider(create: ...)` and closed with it.
- **UI**: colours only from `context.appColors` / `colorScheme`; text from `textTheme` / `AppTypography`; sizes from `app_tokens.dart`; icons `Symbols.*_rounded`. No `Color(0x...)` or legacy `AppTheme.*` constants in migrated code.
- Every screen ships loading, empty, error (+Retry) and offline states as designed. Copy from `DESIGN_HANDOFF.md` §8.6.
- Tests: `bloc_test` + `mocktail` for every Cubit (success, empty, failure paths). Widget test only for complex reusable components.

## 4. Session protocol (every session)

1. Open `SCREENS.md` → first page with an unticked state, or the page the user names. One page per session, all its states together.
2. Open **every** PNG of that page. Then read only: its view and controller, and its section in `DESIGN_HANDOFF.md` §8.5 (behaviour, copy). Read a component's README only if a size is unclear in the PNG.
3. List the states and what triggers each one in the present code. Ask the user only about a business rule or an open point in §8.8.
4. Build all states in the present page. Reuse `lib/core/design_system/` and theme tokens. A component used by more than one page goes there the first time it is needed.
5. Verify: render each state at 390x844 @2x in a temporary widget test, compare with its PNG, fix the differences, delete the temporary test. Then `flutter analyze <changed paths>`, `flutter test`, and look at it on a device if one is connected.
6. Tick the states in `SCREENS.md` and write `docs/ai/tasks/YYYY-MM-DD-<page>.md` (30 lines at most). Say which states were not seen on a device. Commit only when the user asks.

## 5. Phases

### Phase 1: Foundation (Done; task doc `tasks/2026-12-14-redesign-phase1-foundation.md`)
Tokens (`app_colors/app_tokens/app_typography.dart`), light/dark `AppTheme`, Lexend, `material_symbols_icons`.

### Phase 2: Architecture scaffolding (no visible change) (Done; task doc `tasks/2026-12-14-phase2-scaffolding.md`)
1. Add deps (state why in task doc): `flutter_bloc`, `equatable`, `get_it`; dev: `bloc_test`, `mocktail`.
2. `lib/core/di/injector.dart`: `configureDependencies()` called in `main()` after the existing init.
3. `lib/core/network/api_client.dart`: injectable class owning the Dio setup now in `core/api/call.api.dart`. `ApiCall`'s static methods delegate to it so old code is untouched. Add `Result<T>` + `AppFailure` (network, server(message), unauthorized, unknown), mapping the error handling `ApiCall` already does (`_getErrorMessage`, `forceLogout`).
4. `lib/core/network/socket_client.dart`: wrap `SocketService` events as a broadcast `Stream`; the GetX `SocketService` delegates to it.
5. `lib/core/bloc/`: `ViewStatus`, `AppBlocObserver` (log type + transition name only; never tokens, phone numbers, OTPs, health or payment data).
6. Root: `MultiBlocProvider` above `GetMaterialApp.router` (empty list until slices add Cubits).
7. Test: a `Result` mapping test for `ApiClient` with a mocked Dio adapter.

### UI phase (now): every page in `SCREENS.md`, in that order

### Phase 3: Shared design-system components (stateless, no GetX)
Not a separate step: build each component when the first page needs it.
Location `lib/core/design_system/`. Build from `docs/ai/design-system/components/<Name>/README.md` (px = dp; read `bundle.css` numbers only when the README is unclear). Each takes data + callbacks, no repositories.
- Controls: Button (all variants), PillButton, IconButton (+badge), Chip, Badges, StatusBadge (status→token/icon/label table in §8.2), TextField, Underline field, OtpInput, SearchBar, QuantityStepper, SegmentedTabs, TabBar, ToggleRow, RadioCard, ListRow, Accordion, SectionHeader.
- Surfaces: AppBar variants (standard, logo, reference bar), BottomNav, CartBar, Banner, OfferCard, QuickActionTile, CategoryPanel, Footer sheet.
- Feedback (mockups `15-Feedback-*`): `AppToast` (one toast at a time, bottom, success/error/info/action, durations per §8.3; works through a root overlay key, not GetX), dialogs (info/confirm/destructive/input, Login Required), bottom sheet scaffold, Skeleton (+ reduced-motion static), EmptyState, ErrorState, OfflineBanner, blocking loader.
- `SnackbarHelper`/`DialogHelper`/`LoadingHelper` in `core/helper/` delegate to the new feedback components so unmigrated screens get the new look.
- Feature-specific composites (ProductCard, CartBox, CouponCard, AddressCard, OrderCard, PriceBlock, StatusTimeline, UploadTile, …) are built in their slice.
- Optional: a debug-only gallery route `/dev/components` listing every component in light and dark.

### Phase 4: Router restructure (later, together with slices 1–2)
- Keep `lib/core/routes/app_router.dart` and the names in `app_router_name.dart` (notifications may depend on them; `grep` before renaming any).
- Replace `state.extra as Map<String, dynamic>` with typed arg classes; IDs go in path params (`/product/:id`, `/orders/:id`) so notification and deep links work.
- `StatefulShellRoute.indexedStack` for bottom nav: Home, Orders, Wishlist, Profile (guest → Login, then back to that tab).
- `redirect` driven by `AuthCubit` + `AppConfigCubit` through `refreshListenable` (splash, onboarding, maintenance, force update, login-required routes).
- Post-login return: store intended location + pending action (e.g. add to wishlist) in `AuthCubit`; after OTP `go` back and replay.
- Notification landing per §8.5 A5 (order → Order Details, Rx → Upload Prescription Pending tab, payment pending → Order Details).
- Migrated code never uses the global `appRouter`; unmigrated code keeps it until cleanup.

### Phase 5: Move state to Bloc, per slice (later, after the UI phase)

The UI is already done by then; only the state layer changes.

| # | Slice | Handoff | Mockups | Current code | App-scoped Cubits / notes |
|---|---|---|---|---|---|
| 1 | Auth: splash, maintenance, force update, onboarding, login, OTP, add details | A6.1–A6.5, A5 | `01-Auth-*` | `features/splash, onboarding, login, otp, addDetails`; auth/config parts of `services/app_service.dart` | `AppConfigCubit` (config, maintenance, force update), `AuthCubit` (auto-login, guest, logout, post-login return); router redirect; `AppController` becomes adapter |
| 2 | App shell + Home | A5 header/nav/cart bar, A6.6, A6.7 | `02-Home-*` | `features/home`, `core/widgets/address/bottomSheet`, `core/widgets/product`, `core/widgets/app_bar_controller.dart` | `CartCubit` (items, count, totals; replaces cart parts of `DataController`, `ProductCardController`, `AppBarController`), `DefaultAddressCubit`, `ConnectivityCubit`, `WalletBalanceCubit`; shell route; RefHomeHeader, RefProductCard, floating cart bar, Select Address sheet |
| 3 | Search | A6.8 | `03-Search-*` | `features/search`, `store_section/store_search` | Bloc with debounce transformer |
| 4 | Browse | A6.9–A6.11, filters/sort sheets | `04-Browse-*` | `features/categories`, `store_section/sub_category, browse`, `core/widgets/filter_product` | Sort sheet is new UI over existing sort params |
| 5 | Product details | A6.12 | `05-Product-*` | `store_section/product_details` | |
| 6 | Cart | A6.13 | `06-Cart-*` | `store_section/cart` | Undo-toast removal is a §8.8 proposed change: ask first |
| 7 | Checkout, payments, confirmation | A6.14–A6.15 | `07-Checkout-*` | `store_section/checkout, order_confirmation`, `core/payment` (Riverpod) | `PaymentCubit` replaces Riverpod `PaymentService`/`CashFreeController`; keep gateway SDK calls and payloads identical |
| 8 | Prescription | A6.16 | `08-Prescription-*` | `features/prescription`; prescription parts of `services/data_service.dart` | |
| 9 | Orders + Add Review | A6.22–A6.24 | `09-Orders-*` | `profile_section/myOrders, orderDetails, add_review` | |
| 10 | Profile | A6.18–A6.19 | `10-Profile-*` | `profile_section/profile_menu, my_profile` | Gender options: §8.8 open question |
| 11 | Wallet + Wishlist | A6.20–A6.21 | `11-Wallet-*` | `profile_section/wallet`, `store_section/wishList` | |
| 12 | Addresses | A6.17 | `12-Addresses-*` | `profile_section/my_addresses`, `core/widgets/address` | Add/Edit becomes a full page (§8.8: confirm) |
| 13 | Support | A6.25–A6.26 | `13-Support-*` | `profile_section/referAndEarn, help_and_support` | |
| 14 | Content | A6.27 | `14-Content-*` | `allArticles, articleView, all_reviews, customer_text_reviews, customer_video_reviews`, policy widgets in `profile_menu/widgets` | |

Slice definition of done:
- No `package:get` / Riverpod import left in the slice's folders.
- Cubit tests pass for success, empty and failure. Every state in the slice's mockups is implemented.
- No hard-coded colours or legacy `AppTheme.*` constants in the slice. Copy matches §8.6.
- Dark theme spot check against `16-Dark-*` (Home, Product).
- Routes for the slice use typed args. The old GetX controller is deleted or turned into an adapter.

### Phase 6: Cleanup
1. Delete GetX adapters, `get` and `flutter_riverpod`; `GetMaterialApp.router` → `MaterialApp.router`.
2. Remove legacy constants in `AppTheme` and the old `core/widgets` replaced by design-system components.
3. Remove dead code (verify with grep first, ask before deleting): e.g. models `astrologer`, `kundli`, `remedy*`, `chat*`, `iceServer`.
4. `themeMode: ThemeMode.system`; remove the `textScaler` 1.0 pin in `main.dart` and fix overflows at 1.3×.
5. Full design QA pass: screenshot every mockup state, light + dark, and compare.
6. `flutter analyze` clean for `lib/`, all tests green, release build on Android.

## 6. Gotchas
- Main buttons are 40 dp high (`AppSizes.buttonHeight`), by user request on 2026-12-15. The PNGs and the handoff show 52: keep 40 on every page.
- API field/route names that are misspelled stay as they are (clients depend on them).
- `AppController` stores `userId` and password in SharedPreferences for auto-login. Keep the behaviour while migrating; never log them. Moving to secure storage is a separate task for the user to approve.
- `widget_test.dart` is the template test; replace or delete it in Phase 2 if it fails.
- Unmigrated screens use the new `ColorScheme`, and some misuse roles (`scrim` as green, `surfaceContainer` as grey). This is expected until their slice.

## 7. Tracker

| Step | Status | Where |
|---|---|---|
| Phase 1 Foundation | Done | tasks/2026-12-14-redesign-phase1-foundation.md |
| Phase 2 Scaffolding | Done | tasks/2026-12-14-phase2-scaffolding.md |
| **UI phase** | In progress: Auth, Home, Search and All Categories done, **next: Sub-categories** | `SCREENS.md` (per-state ticks), task docs: tasks/2026-12-15-slice1a-splash-onboarding.md, tasks/2026-12-15-login.md, tasks/2026-12-15-otp.md, tasks/2026-12-15-add-details.md, tasks/2026-12-15-home.md, tasks/2026-12-15-select-address.md, tasks/2026-12-15-search.md, tasks/2026-12-15-all-categories.md |
| Phases 4 and 5 (router, Bloc) | Later, only when the user asks. Splash, config and onboarding are already off GetX | |
| Phase 6 Cleanup | Later | |
