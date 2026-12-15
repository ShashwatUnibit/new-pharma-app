# Select Address sheet

**What:** `address_bottom_sheet.dart` rebuilt to match `02-Home-06`. Same function, controller and endpoints. It also opens from Prescription and Checkout.

**Files**
- `lib/core/widgets/address/bottomSheet/`: the sheet; the controller now goes back to page 1 on each opening.
- New: `lib/core/widgets/address/card/address_radio_card.dart` (radio card for picking an address).
- New: `lib/core/design_system/app_bottom_sheet.dart` (handle, title, close button) for the later sheets: filters, sort, coupons.
- `test/core/widgets/address_bottom_sheet_test.dart`.

**Decisions**
- Edit, Delete and Set as Default are gone from this sheet (not in the PNG). They stay on My Addresses.
- `AddressCard` is unchanged: My Addresses, Pending Orders and Order Details still use it.
- The landmark now shows in the address line, as in the PNG.
- Sheet height is fixed at 600/844 of the screen; a long list scrolls.
- No PNG for loading and empty: skeleton cards, and the old empty text.

**Verification**
- Rendered at 390 @2x: within 2 dp of the PNG. 320 dp with 1.3x text: no overflow.
- `flutter test` passes. `flutter analyze`: no issues in the new files; 4 older warnings in the two address controllers.
- LAVA phone (360 dp): sheet opened from Home with one real address. Not seen there: several addresses, picking another one, loading, empty, dark theme, opening from Prescription or Checkout.

**Follow-ups**
- Addresses whose text already holds the city and PIN show them twice, because the API fields repeat them.
- A failed address request shows the empty text (as before).
