# Clarivance One: implementation plan (redesign + GetX → Bloc/MVVM + go_router)

> The plan every Claude session follows. Read this file first, then the section for your slice. Read nothing else up front.
> Status of every step is in the **Tracker** at the bottom. Update it at the end of each session.

## 1. Goal

1. Rebuild every screen to the approved redesign (`DESIGN_HANDOFF.md`, mockups in `docs/ai/mockups/`).
2. Replace GetX (and the 2 Riverpod payment files) with **flutter_bloc** in an **MVVM** structure.
3. Keep **go_router** as the only router, restructured (typed args, shell for bottom nav, auth redirect).

Behaviour, API calls, payloads and flows stay the same. Only UI, UI-only states (loading/empty/error/offline) and the state-management layer change.

## 2. Strategy: vertical slices, strangler pattern

- GetX and Bloc **coexist** until the last slice. The app must build and run after every session.
- Each **slice** = one flow (e.g. Cart). In one pass: move its state to Cubits, rebuild its UI to the mockups, wire its routes. A screen is never rewritten twice.
- Global state moves first (Auth, Cart, Address, Config) into **app-scoped Cubits**. The old global GetX controllers become thin **adapters**: they subscribe to the Cubits and mirror values into their `Rx` fields, so screens that are not migrated yet keep working. Adapters are deleted in the cleanup phase.
- `GetMaterialApp.router` stays until cleanup (unmigrated code still uses `Get.snackbar`/`Get.find`).

## 3. Architecture rules (MVVM with Bloc)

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

1. Read this file's tracker → pick the first slice not Done (one slice per session; split big slices into a/b).
2. Read only: the slice's row below, its `DESIGN_HANDOFF.md` §8.5 section, its mockup PNGs, the component READMEs it uses, then the current code of that feature (`grep -n` first, read ranges).
3. Before changing behaviour that the handoff marks as open (§8.8), ask the user.
4. Build. Keep the app compiling; don't touch other features except adapters.
5. Verify: `flutter analyze <changed paths>` clean, `flutter test`, and run the app on a device/emulator if available and compare with the mockups. If not run on a device → status "Done (unverified)".
6. Update the tracker row, write `docs/ai/tasks/YYYY-MM-DD-<slice>.md` (≤ 30 lines). Commit only when the user asks.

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

### Phase 3: Shared design-system components (stateless, no GetX)
Location `lib/core/design_system/`. Build from `docs/ai/design-system/components/<Name>/README.md` (px = dp; read `bundle.css` numbers only when the README is unclear). Each takes data + callbacks, no repositories.
- Controls: Button (all variants), PillButton, IconButton (+badge), Chip, Badges, StatusBadge (status→token/icon/label table in §8.2), TextField, Underline field, OtpInput, SearchBar, QuantityStepper, SegmentedTabs, TabBar, ToggleRow, RadioCard, ListRow, Accordion, SectionHeader.
- Surfaces: AppBar variants (standard, logo, reference bar), BottomNav, CartBar, Banner, OfferCard, QuickActionTile, CategoryPanel, Footer sheet.
- Feedback (mockups `15-Feedback-*`): `AppToast` (one toast at a time, bottom, success/error/info/action, durations per §8.3; works through a root overlay key, not GetX), dialogs (info/confirm/destructive/input, Login Required), bottom sheet scaffold, Skeleton (+ reduced-motion static), EmptyState, ErrorState, OfflineBanner, blocking loader.
- `SnackbarHelper`/`DialogHelper`/`LoadingHelper` in `core/helper/` delegate to the new feedback components so unmigrated screens get the new look.
- Feature-specific composites (ProductCard, CartBox, CouponCard, AddressCard, OrderCard, PriceBlock, StatusTimeline, UploadTile, …) are built in their slice.
- Optional: a debug-only gallery route `/dev/components` listing every component in light and dark.

### Phase 4: Router restructure (done together with slices 1–2)
- Keep `lib/core/routes/app_router.dart` and the names in `app_router_name.dart` (notifications may depend on them; `grep` before renaming any).
- Replace `state.extra as Map<String, dynamic>` with typed arg classes; IDs go in path params (`/product/:id`, `/orders/:id`) so notification and deep links work.
- `StatefulShellRoute.indexedStack` for bottom nav: Home, Orders, Wishlist, Profile (guest → Login, then back to that tab).
- `redirect` driven by `AuthCubit` + `AppConfigCubit` through `refreshListenable` (splash, onboarding, maintenance, force update, login-required routes).
- Post-login return: store intended location + pending action (e.g. add to wishlist) in `AuthCubit`; after OTP `go` back and replay.
- Notification landing per §8.5 A5 (order → Order Details, Rx → Upload Prescription Pending tab, payment pending → Order Details).
- Migrated code never uses the global `appRouter`; unmigrated code keeps it until cleanup.

### Phase 5: Feature slices (in this order)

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
- API field/route names that are misspelled stay as they are (clients depend on them).
- `AppController` stores `userId` and password in SharedPreferences for auto-login. Keep the behaviour while migrating; never log them. Moving to secure storage is a separate task for the user to approve.
- `widget_test.dart` is the template test; replace or delete it in Phase 2 if it fails.
- Unmigrated screens use the new `ColorScheme`, and some misuse roles (`scrim` as green, `surfaceContainer` as grey). This is expected until their slice.

## 7. Tracker

| Step | Status | Task doc |
|---|---|---|
| Phase 1 Foundation | Done | tasks/2026-12-14-redesign-phase1-foundation.md |
| Phase 2 Scaffolding | Done (unverified on device) | tasks/2026-12-14-phase2-scaffolding.md |
| Phase 3 Components | Not started | |
| Slice 1 Auth (+ Phase 4 redirect) | Not started | |
| Slice 2 Shell + Home (+ Phase 4 shell) | Not started | |
| Slice 3 Search | Not started | |
| Slice 4 Browse | Not started | |
| Slice 5 Product | Not started | |
| Slice 6 Cart | Not started | |
| Slice 7 Checkout + payments | Not started | |
| Slice 8 Prescription | Not started | |
| Slice 9 Orders + review | Not started | |
| Slice 10 Profile | Not started | |
| Slice 11 Wallet + Wishlist | Not started | |
| Slice 12 Addresses | Not started | |
| Slice 13 Support | Not started | |
| Slice 14 Content | Not started | |
| Phase 6 Cleanup | Not started | |
