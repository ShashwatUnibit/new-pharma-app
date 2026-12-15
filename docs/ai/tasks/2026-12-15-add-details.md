# Add Details page

**What:** `addDetails.view.dart` rebuilt to match `01-Auth-13`. Same route, controller and API call.

**Files**
- `lib/features/addDetails/view/addDetails.view.dart`, `widgets/why_provide_card.dart`, `controller/addDetails.controller.dart`.
- Reuses `AppTextField` and `AppButton`.
- `test/features/addDetails/add_details_view_test.dart`.

**Decisions**
- "Skip for now" is now on the page (the old page had the code but no button). It also loads the default address and starts prescription polling, which auto-login does only when it opens Home itself. It clears the fields, because the controller outlives the page.
- Skip is disabled while saving. "Saving…" has no PNG; it follows the other buttons.
- Validation messages stay toasts, as the handoff says.

**Verification**
- Rendered at 390x844 @2x: within 1 dp of the PNG (1.2% of pixels differ: frame corners, cursor, text rounding). 430 dp, and 320 dp with 1.3x text: no overflow.
- `flutter test` and `flutter analyze` on the changed paths: both pass.
- Not seen on a device: the page needs a new account without name and email.

**Follow-ups**
- On a phone: save and skip with a new account, and the page with the keyboard open.
