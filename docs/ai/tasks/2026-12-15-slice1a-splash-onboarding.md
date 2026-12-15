# Slice 1a: splash, maintenance, force update, onboarding

**What:** The six `01-Auth-01..07` mockup screens, replacing the old splash and GetX onboarding.

**Files**
- `lib/features/splash/`: `AppConfigRepository`, `AppConfigCubit` (loading, ready, maintenance, forceUpdate, failure), `SplashScreen`, `MaintenanceScreen`, `ForceUpdateScreen`, widgets.
- `lib/features/onboarding/presentation/`: `OnboardingScreen`, `OnboardingPage`. Old controller, data and view deleted.
- `lib/core/design_system/brand_logo.dart`; `plainSystemBars` in `theme.util.dart`; button letter-spacing 0.1 (from `bundle.css`).
- `injector.dart`, `app_bloc_scope.dart`, routes `maintenance` and `forceUpdate`.
- `app_service.dart`: `AppController` is an adapter over `AppConfigCubit`; a failed config no longer closes the app.

**Decisions**
- The 5 s bar is not a minimum: the splash leaves as soon as the app is ready. Slow message at 5 s (handoff said 6 s; user asked for 5).
- Config request counts as "no response" after 20 s.
- Repository uses `ApiCall`, not `ApiClient`: the working copy of `call.api.dart` no longer configures `ApiClient`.
- Maintenance uses the designed copy, not the server's `maintenanceMessage`.
- Force update trusts the server's `forceUpdate` flag; versions are not compared.

**Verification**
- Rendered at 390x844 @2x and diffed against the mockups: under 0.5% of pixels differ. Button labels sit 1 dp lower (Flutter vs browser rounding).
- `flutter test` passes. On a LAVA Android 14 phone: splash and redirect to login seen.

**Follow-ups**
- Auto-login has no timeout, and on a network error goes to Login (unchanged); belongs to `AuthCubit` in slice 1b.
- `main.dart` keeps a bottom `SafeArea` outside every screen; check the strip on Android 15 edge-to-edge.
- `onBoarding1-4.png` and their `AssetUtil` getters are unused now.
