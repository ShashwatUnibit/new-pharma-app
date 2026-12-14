# Remove Smart Dispensing and Prescribed/Recommended split

- **Date:** 2026-12-14
- **Status:** Done (unverified at runtime; static analysis clean)
- **Branch:** n/a (not a git repo)

## Request
Remove smart dispensing and make the prescription section work like `client-pherma-rode-app`, keeping this project's own fixes.

## What was done
- Prescription: removed smart dispensing (toggle card, info dialog, unitQuantity logic, charge, COD hiding) and the Prescribed vs Recommended split (type cards, savings badge, back button). Single `cartItems` list now.
- Kept: Clear Prescription ("Remove All" in the "Prescription Order" header), COD charge, approval red dot, PopScope (now always goes home), rejected/user_rejected/completed states, null-safety fixes.
- Removed smart dispensing from order details (charge row, unit qty, cancel/return hiding), invoice PDF, models and AssetUtil getters.

## Files changed
- `lib/features/prescription/**` (controller + 3 views)
- `lib/features/profile_section/orderDetails/{controller,view,components/ordered_product_card}.dart`
- `lib/core/helper/pdf.helper.dart`, `lib/core/utils/asset.util.dart`
- `lib/data/models/{appSetting,orderDetails,prescriptionOrder,prescriptionCart}.model.dart`

## API changes
- Upload prescription no longer sends `isSmartDispencingOrder`; cart update sends only `quantity`; place order no longer sends `isPrescribed`.
- Removed `isSmartDispencingOrder=false` from home "last delivered" query and store cart update.

## Verification
- `flutter analyze` (whole project): 0 errors; changed paths show only pre-existing warnings.

## Open issues / follow-ups
- If the backend still returns substitute items in the admin cart, they now appear in the same list as prescribed ones.
- Deleted unused images `smartDispencingInfo.png`, `save.png`, `substituteBenefits.png`.
