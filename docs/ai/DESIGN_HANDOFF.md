# Clarivance One: DESIGN_HANDOFF.md

Approved redesign of every Clarivance One screen. Behaviour, data, API and flows are unchanged; only the UI and UI-only states are new.

> **Layout rule (revision 2):** every screen after Login/OTP copies the **layout, structure, proportions and interaction patterns of the Pillo screenshots 1:1**: header, search + OR + upload-prescription card, offer card, category panel, product cards with the price pill, product page, cart/bill boxes, address form, prescription flow, and filled bottom toasts. Only the **colours** (Lagoon tokens, as A1.2 requires) and the brand assets differ. Splash, onboarding, Login and OTP stay as first designed. Where 8.3/8.5 describe a generic component and a reference-layout one, the reference-layout one wins.

- **Design system (tokens, component specs, live previews):** Clarivance One Design System artifact — https://claude.ai/code/artifact/46909785-76ff-49db-a828-3d7967f7501f
- **Mockups (every screen and state, 390 × 844):** Clarivance One app screens canvas — https://claude.ai/artifact/FwyEz1Vw1w6Yxac6rpPbKV
- Frame labels in the mockups use the same codes as this file (A5, A6.x).

---

## 8.0 Reference analysis (Pillo)

### Screenshot → screen mapping (35 screenshots, 720 × 1600)

| # | Screenshot | What it shows | Guides Clarivance One |
|---|---|---|---|
| 1 | 163445 | Splash: centred wordmark, outline circles | A6.1 Splash |
| 2 | 163448 | Phone entry on full-bleed colour, +91 in field, arrow button | A6.3 Login |
| 3 | 163457 | OTP field with inline resend countdown, success toast at bottom | A6.4 OTP, A5 toast position |
| 4 | 163515 | "What should we call you?" name step | A6.5 Add Details |
| 5 | 163520 | Skeleton home with brand loader | A6.6 Home first load, A6.1 |
| 6 | 163524 | Home top: greeting, address + ETA, outlined search, upload-prescription card, offer banner, health categories | A6.6 Home header, search, quick actions, text strip |
| 7–8 | 163529, 163537 | Category tiles in a tinted panel (3-column cards with images) | A6.6 Shop by Category, A6.9 |
| 9–13 | 163541–163558 | Horizontal product cards (image left, pack · brand, price pill, discount %, arrow button), dark promo banners, peeking second column | A6.6 Product row, Text strip, Hero carousel, A6.7 Product card |
| 14 | 163610 | Category rail + product list | A6.10 / A6.11 |
| 15 | 163617 | Product page: raised back button, tinted search/share, ETA pill, title, brand, pack, price + discount pill, trust row, related products band, sticky Add to Cart | A6.12 Product Details |
| 16 | 163637 | Product page scrolled: compact header, related band, overview accordion, sticky stepper + cart button | A6.12 (stepper bar, accordion) |
| 17 | 163644 | Search with segmented toggle and image-search tooltip | A6.8 Search |
| 18 | 163649 | Camera search | none (Pillo-only; see 8.8) |
| 19–21 | 163653–163744 | Search empty, upload-Rx shortcut, lab-test list | A6.8 Search (lab tests not in scope) |
| 22 | 163747 | Lab test detail | none |
| 23 | 163820 | Out-of-stock product with "Notify me" | A6.12 out-of-stock state |
| 24 | 163829 | Cart: savings strip, ETA band, item with stepper, extras | A6.13 Cart |
| 25 | 163832 | Cart skeleton | A6.13 loading |
| 26–27 | 163838, 163846 | Bill summary card, savings card, info notes with icons | A6.13 Order Summary, A6.14 Payment Summary |
| 28 | 163854 | Map pin address picker | A6.17 (map not in scope; "Use current location" only) |
| 29–30 | 164029, 164033 | Address form, chips for address type | A6.17 Add/Edit Address |
| 31 | 164102 | Cart footer: delivery address row + "Proceed to Pay ₹205" | A6.14 sticky footer |
| 32 | 164129 | Upload prescription sheet (Camera / Gallery, what a prescription must include) | A6.16 upload options |
| 33 | 164142 | "Your Prescriptions": dashed add tile, thumbnails, numbered "How it works" | A6.16 Upload New |
| 34 | 164147 | Progress checklist while processing | A6.16 upload progress |
| 35 | 164609 | Prescription process vertical timeline, "What happens next", uploaded thumbnails | A6.16 Pending (status timeline) |

Screens with no screenshot (Orders, Order Details, Wallet, Profile, Refer, Help, Content, dialogs, dark theme) follow the nearest pattern: Orders/Order Details from 35 (timeline) and 24 (cards); Wallet/Refer from 9 (dark banner) and 26 (summary card); Profile/Help from 29 (fields, chips); dialogs and dark theme are inferred.

### Pillo palette — colours to avoid (sampled)

| role | hex | where |
|---|---|---|
| Primary / CTA / cart bar | `#6019EF` (hue 260°) | buttons, login background, search border, selected tab |
| Lavender band | `#EFE8FD`, `#F3EDFE` | section backgrounds, related band, chips |
| Discount pill | `#00FFFF` (neon cyan) | "10%" pills |
| Promo banner | `#000032` (navy) | SNAP / search-via-prescription banners |
| Yellow | `#F7E047` | "Notify me" button, "MINUTES" sticker |
| Savings green | `#E6F4EA` bg, green text | "Yay! You saved" strip |

Also avoided: old Clarivance blue `#154C9F` / `#003F9C` and Apollo's blue + orange.

### Extracted style

- **Type:** geometric, wide, friendly sans with single-storey feel; weights 400 (body), 500 (meta), 600 (titles), 700 (prices/headings). Matched with **Lexend** (exact Pillo family not identifiable from screenshots; inferred).
- **Radius:** cards ≈ 12–16 px, buttons ≈ 12 px, search ≈ 12 px, ETA/discount pills fully round. → `radius-md` 14, `radius-sm` 10, `radius-pill`.
- **Spacing:** 16 px screen padding, 12 px card padding, 8–12 px gaps, 24 px between sections.
- **Elevation:** almost flat; cards have a 1 px light border and no visible shadow; only floating back button and sticky bars cast a soft shadow.
- **Header:** no app-bar colour; greeting + address with chevron + ETA in brand colour; avatar circle top-right.
- **Search:** white field, 1.5 px brand-colour border, rotating bold hint word, trailing camera icon.
- **Product card:** horizontal, image left on light tile, 2-line name, "pack • brand", price in a brand pill, strike MRP, % off, circular arrow/add button bottom-right; next card peeks.
- **Category tiles:** square white cards with product imagery inside a tinted panel.
- **Banners:** dark navy or saturated brand slabs, big bold display type, phone/product imagery on the right.
- **Cart bar / CTA:** full-width brand-colour pill, bottom.
- **Nav:** none visible in screenshots (inferred: 4-tab Material 3 bar).
- **Icons:** outlined, rounded, ~1.5 px strokes → Material Symbols Rounded.
- **Illustration:** flat, 2–3 colours, soft shapes, people photography in banners (we use flat vector shapes only).

### Pillo pattern → Clarivance One

| Pillo pattern | Where we use it |
|---|---|
| Address + ETA header | Home header ("Deliver to", city, "Delivery in 60 mins") |
| Outlined search, rotating bold hint | Home + Search field |
| Tinted band behind content | Quick-action tiles, category panel, substitute band, info notes (`primary-container`) |
| Horizontal product card + peek | Home product rows, Search results, Similar/Substitute rows |
| Add → stepper on the card | Product cards, PD sticky bar, Cart |
| ETA bolt pill above title | Product Details, cart ETA note |
| Trust row with dividers | PD "100% Genuine / Fast Delivery / Easy Returns" |
| Savings strip | Cart "Yay! You saved ₹62" |
| Bill summary card + info notes | Cart Order Summary, Checkout Payment Summary |
| Bottom success toast | All toasts |
| Dashed add tile + thumbnails | Prescription upload, review images, checkout Rx |
| Numbered "How it works" | Prescription upload, Refer & Earn |
| Vertical process timeline | Prescription status, Order status |
| Raised square back button over media | Product Details, Article |
| Segmented pill toggle | Upload New / Pending Orders, FAQs / Contact Us |

**Inferred (not in screenshots):** dark theme, dialogs, bottom nav, empty/error states, maintenance/force update, toasts other than success, wallet, orders, profile.

---

## 8.1 Design principles

1. **One bold colour, one job.** `primary` marks the next action; everything else is `surface`, `on-surface` and `primary-container` bands.
2. **Show speed.** Show ETA wherever known; respond in the same frame (optimistic updates, steppers, Undo).
3. **Legible for a parent on a mid-range phone.** Content ≥ 14 px, meta ≥ 12 px, 48 dp targets, works at 1.3× text, never colour alone.
4. **Nothing spins forever.** Skeleton on first load, error + Retry on failure, CTA on every empty list.
5. **Calm, not clinical.** Rounded, airy, near-flat cards, short friendly copy.

---

## 8.2 Tokens

### Palette options (shown on the canvas, board "Palette options")

| option | primary | accent | container | banner | hue vs Pillo | verdict |
|---|---|---|---|---|---|---|
| **A · Lagoon (chosen)** | `#00747C` (184°) | `#CBF26B` (77°) | `#DDF4F2` | `#0B2B2E` | 76° | Chosen: far from Pillo violet, old blue and Apollo; clear of error red (0°) and success green (140°); teal reads clean/medical, lime gives quick-commerce energy. |
| B · Raspberry | `#B0185E` (332°) | `#7FE0C6` | `#FCE4EF` | `#3A0C22` | 72° | Rejected: 28° from error red. |
| C · Pine & Marigold | `#1F6B52` (160°) | `#FFC233` | `#E2F1EA` | `#0E2A22` | 100° | Rejected: 20° from success green; marigold close to warning amber. |

Difference check (chosen): primary `#00747C` hue 184° vs Pillo `#6019EF` hue 260° = **76°**. Accent `#CBF26B` hue 77° vs Pillo discount cyan `#00FFFF` 180° = **103°**, vs Pillo yellow `#F7E047` 52° = 25° (different role: our lime is the discount/ETA fill, Pillo's yellow is a notify button; lime is visibly greener). Pillo navy banner (240°) vs our ink-teal `#0B2B2E` (186°) = 54°.

Contrast (WCAG 2.x, verified): `on-primary`/`primary` 5.54 light, 6.97 dark · `on-surface`/`surface` 16.5 / 15.4 · `on-surface-variant`/`surface` 6.37 / 8.32 · `on-surface-variant`/`surface-container-low` 5.88 · `primary`/`primary-container` 4.83 · `on-accent`/`accent` 12.1 / 10.5 · `error`/`surface` 5.62 · `success`/`surface` 5.38 · `on-success-container`/`success-container` 7.27 · `on-warning-container`/`warning-container` 7.64 · `rx`/`rx-container` 6.61 / 7.41 · `outline`/`surface` 3.59 (control borders ≥ 3:1) · `rating`/`surface` 3.79 (icon, always paired with number).

### Colour

Status pairs alias semantic containers (`status-<name>-bg`, `status-<name>-fg`); `{token}` = alias.

| name | light | dark | usage |
|---|---|---|---|
| `primary` | `#00747C` | `#5ED3CC` | Lagoon teal. Primary CTAs, sticky cart bar, selected nav item, links, active chips, focus ring. White text on it (5.5:1); in dark use on-primary. |
| `on-primary` | `#FFFFFF` | `#003A3D` | Text and icons on primary fills (5.5:1 light, 7.0:1 dark). |
| `primary-pressed` | `#005B61` | `#8BE3DD` | Pressed/hover state of primary fills. |
| `primary-container` | `#DDF4F2` | `#0F4245` | Tinted section bands (Pillo's lavender role): quick-action tiles, ETA strip, category panel, selected radio cards, info banners. |
| `on-primary-container` | `#00393D` | `#BDEFEB` | Text and icons on primary-container (11.1:1 light, 8.9:1 dark). primary text also passes on it (4.8:1). |
| `secondary` | `#0B2B2E` | `#163A3D` | Deep ink-teal for dark promo banners and hero cards (Pillo's navy banner role). |
| `on-secondary` | `#FFFFFF` | `#E3ECEA` | Text on secondary banners (15:1). |
| `accent` | `#CBF26B` | `#BCE35C` | Zest lime. Discount pills, ETA bolt chip, 'new' highlights, banner CTA on secondary. Never for body text; never on white without on-accent text inside. |
| `on-accent` | `#10291F` | `#10291F` | Text on accent fills (12.1:1 light, 10.5:1 dark). |
| `accent-container` | `#F3FCD9` | `#27320F` | Soft lime background for savings strips and cashback notes. |
| `on-accent-container` | `#34450A` | `#DDF3A0` | Text on accent-container. |
| `surface` | `#FFFFFF` | `#0E1514` | Page background and cards. |
| `surface-container-lowest` | `#FFFFFF` | `#0A100F` | Cards that sit on a tinted container. |
| `surface-container-low` | `#F6F9F8` | `#141C1B` | Grouped list backgrounds, skeleton base. |
| `surface-container` | `#F0F5F4` | `#182221` | Search field fill, chip fill, stepper fill. |
| `surface-container-high` | `#E9F0EF` | `#1F2A29` | Pressed rows, skeleton shimmer highlight. |
| `surface-container-highest` | `#E1E9E7` | `#27322F` | Disabled button fill, segmented track. |
| `on-surface` | `#17211F` | `#E3ECEA` | Primary text on surface and every surface-container (16.5:1 light, 15.4:1 dark). |
| `on-surface-variant` | `#55625F` | `#A3B1AE` | Secondary text: brand line, pack size, timestamps, helper text (6.4:1 on surface, 5.9:1 on surface-container-low; 8.3:1 dark). |
| `outline` | `#7D8A87` | `#8B9896` | Text-field and outlined-button borders, unselected radio (3.6:1 on surface). |
| `outline-variant` | `#DCE4E2` | `#2F3B39` | Card borders, dividers, dashed upload tile. Decorative only. |
| `error` | `#C62828` | `#FF8A80` | Errors, destructive buttons, Emergency tile, strike price never uses this. |
| `on-error` | `#FFFFFF` | `#3B0906` | Text on error fills. |
| `error-container` | `#FDECEC` | `#4A1512` | Error banner/toast background, 'Only n left' chip. |
| `on-error-container` | `#8C1D18` | `#FFD9D4` | Text on error-container. |
| `success` | `#1E7A3C` | `#6FD58E` | Success icons, 'Delivered', savings amounts, FREE delivery. |
| `on-success` | `#FFFFFF` | `#04220F` | Text on success fills. |
| `success-container` | `#E3F4E8` | `#13361F` | Savings strip ('You saved ₹60'), success toast background. |
| `on-success-container` | `#145A2B` | `#B6F0C6` | Text on success-container. |
| `warning` | `#8A5A00` | `#FFC34D` | Warning text/icons: pending payment, 'Under review'. |
| `warning-container` | `#FFF2D6` | `#3D2B05` | Warning banners and pending badges. |
| `on-warning-container` | `#6B4500` | `#FFE2A8` | Text on warning-container. |
| `info` | `#1D5FA8` | `#8DB8F0` | Neutral info icons, 'Processing' status. |
| `info-container` | `#E6F0FB` | `#132A45` | Info toasts and notes. |
| `on-info-container` | `#154A85` | `#D3E4FA` | Text on info-container. |
| `rx` | `#8E2A6B` | `#F49AD0` | Rx (prescription required) tag text and icon. |
| `rx-container` | `#FBE7F2` | `#44162F` | Rx tag background. |
| `discount` | `{accent}` | `{accent}` | Discount badge fill ('12% OFF'). Text uses on-discount. |
| `on-discount` | `{on-accent}` | `{on-accent}` | Text on discount badges. |
| `rating` | `#B87400` | `#FFC34D` | Star fill and rating number (3.8:1 on surface; stars are always paired with the number). |
| `scrim` | `rgba(8,22,21,0.56)` | `rgba(0,0,0,0.64)` | Behind dialogs, sheets and the blocking loader. |
| `focus-ring` | `{primary}` | `#8BE3DD` | 2px focus outline, 2px offset, on every focusable control. |
| `status-pending-bg` | `{warning-container}` | `{warning-container}` | Status badge background: Order Pending, Rx Submitted. Always paired with text + icon. |
| `status-pending-fg` | `{on-warning-container}` | `{on-warning-container}` | Status badge text/icon: Order Pending, Rx Submitted. |
| `status-processing-bg` | `{info-container}` | `{info-container}` | Status badge background: Order Processing, Rx Under review. Always paired with text + icon. |
| `status-processing-fg` | `{on-info-container}` | `{on-info-container}` | Status badge text/icon: Order Processing, Rx Under review. |
| `status-shipped-bg` | `{primary-container}` | `{primary-container}` | Status badge background: Shipped. Always paired with text + icon. |
| `status-shipped-fg` | `{on-primary-container}` | `{on-primary-container}` | Status badge text/icon: Shipped. |
| `status-in-transit-bg` | `{primary-container}` | `{primary-container}` | Status badge background: In Transit. Always paired with text + icon. |
| `status-in-transit-fg` | `{on-primary-container}` | `{on-primary-container}` | Status badge text/icon: In Transit. |
| `status-out-for-delivery-bg` | `{accent-container}` | `{accent-container}` | Status badge background: Out for Delivery. Always paired with text + icon. |
| `status-out-for-delivery-fg` | `{on-accent-container}` | `{on-accent-container}` | Status badge text/icon: Out for Delivery. |
| `status-delivered-bg` | `{success-container}` | `{success-container}` | Status badge background: Delivered, Rx Completed. Always paired with text + icon. |
| `status-delivered-fg` | `{on-success-container}` | `{on-success-container}` | Status badge text/icon: Delivered, Rx Completed. |
| `status-cancelled-bg` | `{error-container}` | `{error-container}` | Status badge background: Cancelled. Always paired with text + icon. |
| `status-cancelled-fg` | `{on-error-container}` | `{on-error-container}` | Status badge text/icon: Cancelled. |
| `status-returned-bg` | `{surface-container-high}` | `{surface-container-high}` | Status badge background: Returned. Always paired with text + icon. |
| `status-returned-fg` | `{on-surface}` | `{on-surface}` | Status badge text/icon: Returned. |
| `status-return-approved-bg` | `{success-container}` | `{success-container}` | Status badge background: Return Approved. Always paired with text + icon. |
| `status-return-approved-fg` | `{on-success-container}` | `{on-success-container}` | Status badge text/icon: Return Approved. |
| `status-return-rejected-bg` | `{error-container}` | `{error-container}` | Status badge background: Return Rejected, Cancellation Rejected. Always paired with text + icon. |
| `status-return-rejected-fg` | `{on-error-container}` | `{on-error-container}` | Status badge text/icon: Return Rejected, Cancellation Rejected. |
| `status-rx-approved-bg` | `{success-container}` | `{success-container}` | Status badge background: Prescription Approved (action needed). Always paired with text + icon. |
| `status-rx-approved-fg` | `{on-success-container}` | `{on-success-container}` | Status badge text/icon: Prescription Approved (action needed). |
| `status-rx-rejected-bg` | `{error-container}` | `{error-container}` | Status badge background: Prescription Rejected, Re-upload needed (user_rejected). Always paired with text + icon. |
| `status-rx-rejected-fg` | `{on-error-container}` | `{on-error-container}` | Status badge text/icon: Prescription Rejected, Re-upload needed (user_rejected). |
**Order / prescription status → token pair, icon, label**

| status | pair | icon (Material Symbols Rounded) | label |
|---|---|---|---|
| pending (order) | `status-pending` | `schedule` | Pending |
| processing | `status-processing` | `autorenew` | Processing |
| shipped | `status-shipped` | `inventory_2` | Shipped |
| in_transit | `status-in-transit` | `local_shipping` | In Transit |
| out_for_delivery | `status-out-for-delivery` | `two_wheeler` | Out for Delivery |
| delivered | `status-delivered` | `check_circle` | Delivered |
| cancelled | `status-cancelled` | `cancel` | Cancelled |
| returned | `status-returned` | `undo` | Returned |
| return approved | `status-return-approved` | `task_alt` | Return Approved |
| return rejected | `status-return-rejected` | `block` | Return Rejected |
| cancellation rejected | `status-return-rejected` | `block` | Cancellation Rejected |
| Rx pending | `status-pending` | `hourglass_top` | Under review |
| Rx approved | `status-rx-approved` | `verified` | Approved |
| Rx rejected | `status-rx-rejected` | `cancel` | Rejected |
| Rx user_rejected | `status-rx-rejected` | `refresh` | Re-upload needed |
| Rx completed | `status-delivered` | `done_all` | Completed |

### Typography

Family **Lexend** (variable, wght 100–900; use 400, 500, 600, 700). Bundle `fonts/Lexend-latin-wght.woff2` + `Lexend-latinext-wght.woff2` from the design system (or `Lexend[wght].ttf` from Google Fonts for Flutter). The latin-ext file carries ₹ (U+20B9). Prices and counts use `FontFeature.tabularFigures()`.

| role (M3) | token | size / line height | weight | letter spacing | usage |
|---|---|---|---|---|---|
| displayLarge | `display-l` | 40px / 48px | 700 | -0.5px | Onboarding titles, order-success amount. |
| displayMedium | `display-m` | 34px / 40px | 700 | -0.4px | Wallet balance. |
| displaySmall | `display-s` | 28px / 34px | 700 | -0.3px | Login/OTP heading. |
| headlineLarge | `headline-l` | 26px / 32px | 700 | -0.2px | Splash tagline, empty-state titles on full screens. |
| headlineMedium | `headline-m` | 22px / 28px | 700 | 0px | Product title on Product Details, sheet titles. |
| headlineSmall | `headline-s` | 20px / 26px | 600 | 0px | Section headers on Home ('Shop by Category'). |
| titleLarge | `title-l` | 18px / 24px | 600 | 0px | App-bar titles, dialog titles. |
| titleMedium | `title-m` | 16px / 22px | 600 | 0px | Card titles, list-row titles. |
| titleSmall | `title-s` | 14px / 20px | 600 | 0px | Product-card name (2 lines), field labels. |
| bodyLarge | `body-l` | 16px / 24px | 400 | 0px | Long-form text: policies, articles, descriptions. |
| bodyMedium | `body-m` | 14px / 20px | 400 | 0px | Default body, helper copy, address lines. |
| bodySmall | `body-s` | 12px / 16px | 400 | 0px | Meta: brand, pack size, timestamps. |
| labelLarge | `label-l` | 14px / 20px | 600 | 0.1px | Buttons, tabs, chips. |
| labelMedium | `label-m` | 12px / 16px | 500 | 0.2px | Badges, nav labels, small chips. |
| labelSmall | `label-s` | 11px / 14px | 600 | 0.4px | Overline/eyebrow (uppercase), tiny tags. |
| (ext) priceLarge | `price-l` | 22px / 28px | 700 | 0px | Selling price on Product Details and sticky bars. Tabular figures. |
| (ext) priceMedium | `price-m` | 16px / 20px | 700 | 0px | Selling price on cards. Tabular figures. |
| (ext) priceStrike | `price-s` | 13px / 18px | 500 | 0px | Struck MRP (line-through, on-surface-variant). |

### Spacing, radius, borders, sizes, motion, shadows

**spacing**

| name | value | usage |
|---|---|---|
| `space-1` | `4px` | Icon-to-text gap inside chips. |
| `space-2` | `8px` | Gap between related elements; card inner gaps. |
| `space-3` | `12px` | Card padding (compact), grid gutter. |
| `space-4` | `16px` | Screen side padding, card padding. |
| `space-5` | `20px` | Sheet padding. |
| `space-6` | `24px` | Gap between Home sections. |
| `space-8` | `32px` | Large section breaks, empty-state spacing. |
| `space-10` | `40px` | Top padding of onboarding/login hero. |
| `screen-padding` | `16px` | Left/right padding of every screen. |
| `section-gap` | `24px` | Vertical gap between Home blocks and checkout sections. |

**radius**

| name | value | usage |
|---|---|---|
| `radius-xs` | `6px` | Discount/Rx badges, tiny tags. |
| `radius-sm` | `10px` | Text fields, search bar, small buttons, thumbnails. |
| `radius-md` | `14px` | Cards (product, order, address), buttons, quick-action tiles. |
| `radius-lg` | `20px` | Banners, category panel, dialogs. |
| `radius-xl` | `28px` | Bottom-sheet top corners. |
| `radius-pill` | `999px` | Chips, ETA pill, segmented tabs, stepper, cart badge. |

**border**

| name | value | usage |
|---|---|---|
| `border-hairline` | `1px` | Card borders and dividers (outline-variant). |
| `border-control` | `1.5px` | Text fields, outlined buttons, search bar (outline; primary when focused). |
| `border-focus` | `2px` | Focus ring width. |

**size**

| name | value | usage |
|---|---|---|
| `icon-s` | `16px` | Inline icons in meta rows. |
| `icon-m` | `20px` | Icons in chips, buttons, list rows. |
| `icon-l` | `24px` | App-bar and nav icons. |
| `icon-xl` | `32px` | Quick-action tile icons. |
| `touch-min` | `48px` | Minimum touch target for every tappable element. |
| `button-height` | `52px` | Primary/sticky CTA height. |
| `button-height-s` | `36px` | In-card buttons (visual); hit area padded to 48. |
| `field-height` | `52px` | Text fields and search bar. |

**duration**

| name | value | usage |
|---|---|---|
| `duration-tap` | `100ms` | Press scale 0.97 and ripple. |
| `duration-fast` | `150ms` | Add-to-Cart → stepper morph, chip select. |
| `duration-toast` | `220ms` | Toast slide in/out. |
| `duration-sheet` | `280ms` | Bottom sheet and dialog enter. |
| `duration-page` | `300ms` | Page transitions (shared-axis X). |
| `duration-shimmer` | `1200ms` | Skeleton shimmer loop. |

**easing**

| name | value | usage |
|---|---|---|
| `ease-standard` | `cubic-bezier(0.2, 0, 0, 1)` | Default for state changes and pages (Material emphasized). |
| `ease-decelerate` | `cubic-bezier(0.05, 0.7, 0.1, 1)` | Elements entering: sheets, toasts. |
| `ease-accelerate` | `cubic-bezier(0.3, 0, 0.8, 0.15)` | Elements leaving. |

**shadow** (x y blur [spread] colour)

| name | light | dark | usage |
|---|---|---|---|
| `shadow-1` | `0 1px 2px rgba(16,40,38,0.06)` | `none` | Resting cards on white (Pillo uses near-flat cards). |
| `shadow-2` | `0 4px 12px rgba(16,40,38,0.08)` | `0 0 0 1px rgba(255,255,255,0.06)` | Floating cart bar, raised back button, toast. |
| `shadow-3` | `0 -4px 16px rgba(16,40,38,0.08)` | `0 -1px 0 rgba(255,255,255,0.08)` | Sticky bottom bars (Add to Cart, Place Order). |
| `shadow-4` | `0 -8px 28px rgba(16,40,38,0.14)` | `0 -1px 0 rgba(255,255,255,0.1)` | Bottom sheets and dialogs. |
### Icons, touch, motion, haptics

- Icons: Material Symbols **Rounded**, weight 400, grade 0, optical size 24, outline by default; FILL 1 for the selected nav tab, status badges, wishlist heart on, success/error toast icons. Sizes `icon-s` 16, `icon-m` 20, `icon-l` 24, `icon-xl` 32.
- Touch: every tappable ≥ `touch-min` 48 dp (visual may be 36 with padded hit area).
- Motion: press scale 0.97 / `duration-tap` 100 ms / `ease-standard`; Add→stepper morph `duration-fast` 150 ms; chip select 150 ms; toast in 220 ms `ease-decelerate`, out 150 ms `ease-accelerate`; sheet/dialog 280 ms `ease-decelerate`; page transition shared-axis X 300 ms `ease-standard`; skeleton shimmer 1200 ms linear loop; cart bar bump scale 1→1.03→1 over 200 ms on add. Reduce motion (`MediaQuery.disableAnimations`): fades only, static skeleton.
- Haptics: `HapticFeedback.lightImpact` on add to cart, stepper change, wishlist toggle; `mediumImpact` on order placed / payment success; `heavyImpact` none; `vibrate` none. Error toasts: `mediumImpact`.

### Screen layout constants

Screen padding 16; section gap 24; app bar 60; Home header ≈ 88; bottom nav 72 (+ system inset); floating cart bar 64, 8 above nav, 16 side insets; sticky bottom bar: 12 top / 16 bottom padding + system inset; bottom sheet max height 90%; dialog width 328 (min 280, side margin 24).

---

## 8.3 Components

Live previews + guidelines for each are in the design system artifact (Components tab). Exact values:

| component | anatomy & sizes | variants | states | tokens | a11y label |
|---|---|---|---|---|---|
| **Button** | height 52 (`button-height`), padding 0 20, radius `radius-md` 14, label 15/20 w600, icon 20 + gap 8; `.sm` 36 visual (48 hit), radius 10, 13 px | primary (`primary`/`on-primary`), outlined (1.5 `primary` inset, text `primary`), tonal (`primary-container`/`on-primary-container`), text (40 h, padding 0 12), destructive (`error`/`on-error`), destructive-outlined, accent (`accent`/`on-accent`, banners only), block (full width) | pressed: scale .97 + `primary-pressed`; disabled: `surface-container-highest` / `on-surface-variant`; loading: 18 px spinner (2.5 stroke) + "…ing" label, taps ignored; focus: 2 px `focus-ring` offset 2 | label-l | label text; loading → "Placing order, please wait" |
| **Icon button** | 48×48 circle; raised: 44×44 radius 14 `surface` + `shadow-2`; tinted: 44 circle `primary-container` | plain, raised, tinted, with count badge | pressed ripple `on-surface` 10% | count badge: 18 h, min 18 w, radius pill, `error`/`on-error`, 11 w600, 2 px `surface` ring; hidden at 0; "99+" | "Cart, 3 items", "Back", "Share", "Add to wishlist"/"Remove from wishlist" |
| **Text field** | label 13 w600 above, gap 6; field 52 h, padding 0 16, radius 10, border 1.5 `outline`; prefix "+91" w600 + 1 px divider; leading icon 20 `on-surface-variant`; helper/error 12/16 | single, multiline (min 104), with prefix/suffix (clear ×, Check) | focus 2 px `primary`; error 2 px `error` + error line with `error` icon; disabled fill `surface-container` | body-l 15 | label is the semantic label; error read via `errorText` |
| **OTP boxes** | 6 × (46×54), radius 10, border 1.5, digits 22 w600 tabular; one hidden field (`autofillHints: [oneTimeCode]`) | — | focus box 2 px `primary`; filled border `on-surface-variant`; error all 2 px `error` | | "OTP digit 1 of 6" |
| **Search bar** | 52 h, radius 14, 1.5 `primary` border, padding 0 8 0 16, leading `search` 24, hint 15 with bold rotating term in `primary` w600 | home (button, opens Search), live (back arrow, clear ×) | debounce: 2 px indeterminate `primary` bar on bottom edge | | "Search medicines and brands" |
| **Chip** | 36 h (48 hit), padding 0 14, radius pill, 13 w500, icon 18 | filter, choice, soft (Filter/Sort trigger on `surface-container`), removable (trailing × 16) | unselected `surface` + 1 px `outline-variant`; selected `primary`/`on-primary` | label-l | "Pain Relief, selected" |
| **Badges** | 22 h, padding 0 8, radius 6, 11/14 w600 +0.2 | discount (`discount`/`on-discount`, whole %), rx (`rx-container`/`rx` + `prescriptions` 14), eta pill (26 h, radius pill, `accent`, bolt), action needed (`error`), stock low (`error-container`), out of stock (`surface-container-high`) | — | label-m | Rx → "Prescription required" |
| **Status badge** | 24 h, padding 0 10, radius pill, 12 w600, icon 15 | per table above | — | `status-*` | "Status: Delivered" |
| **Segmented tabs** | track padding 4 `surface-container-highest` radius pill; segment 36 h, 14 w600 | 2–3 segments, optional 8 px `error` dot | selected `primary`/`on-primary` | | "Pending Orders, update available" |
| **Tab bar** | 14 w600, padding 12 0, gap 20, underline 2.5 `primary`, divider 1 `outline-variant`, scrollable | — | inactive `on-surface-variant` | | tab names |
| **App bars** | Home header (see 8.5 A6.6); Standard 60 h: back 48 + title 18/24 w600 (+ optional 12 px subtitle) + ≤2 actions; Logo: wordmark 18 w700 `primary` | home, standard, logo, transparent (Wallet over `secondary`) | divider 1 px `outline-variant` when content scrolls under | title-l | "Back" |
| **Bottom nav** | 72 h, labels always, 12 px; active pill 56×30 `primary-container` behind filled icon | 4 tabs | active label w600 `on-surface` | | tab name, "selected" |
| **Product card – row** | 300 w (358 in lists), padding 12, radius 14, 1 px `outline-variant`; image tile 84 (64 art) radius 10 `surface-container-low`; name 14/19 w600 2 lines (28 px right reserve for heart); meta 12 `on-surface-variant` "pack · brand"; price row; action row right-aligned | add, stepper, out of stock | pressed: `surface-container-high` overlay | | "Dolo 650 Tablet, ₹30, 11% off" |
| **Product card – grid** | 2 columns, gutter 10, padding 8 8 12; image 120 h radius 10 with discount badge top-left, Rx bottom-right, heart top-right; brand 11 uppercase; name 13/18 w600 2 lines (fixed 36); use line 11; price; button 40 h full width | add, stepper (40 h full width), out of stock (art 45% opacity, neutral badge, disabled button) | | | as above |
| **Quantity stepper** | 36 h, radius 10, buttons 40 w, count 15 w600 tabular min 24 w; lg: 52 h, radius 14, buttons 56 | filled (`primary`), outline (inside cart: `surface` + 1.5 `primary`) | qty 1: minus → `delete`; + disabled at max/stock (opacity .45) | | "Decrease", "Increase", "Remove item", value "Quantity 2" |
| **Price block** | selling price-m 16 w700 / price-l 22/28 w700 tabular; "MRP" 12; strike 13 `on-surface-variant` line-through; discount badge | card, large | hide MRP + badge when no discount | price-* | "Price ₹225, MRP ₹250, 10% off" |
| **Floating cart bar** | 64 h, radius 14, `primary`, `shadow-2`, padding 0 8; thumb 44 radius 10 `surface`; "{n} Items" 15 w700 + "₹total · Delivery in 60 mins" 12; "View cart" 15 w600 + chevron | — | enter slide-up 220 ms; bump on add | | "View cart, 3 items, ₹612" |
| **Sticky bottom bar** | padding 12 16 16, `surface`, `shadow-3`; left label 12 + amount 20 w700; CTA flex 1 | price + CTA, price + stepper + cart icon (PD), CTA only | | | |
| **Cart item** | card padding 12, image 64, brand 11 uppercase, name 14 w600, tags row, price + outline stepper, delete icon 48 top-right | normal, low stock, out of stock (opacity .7, no stepper) | | | |
| **Order card** | card padding 16: status badge + chevron; thumbs 44 radius 10 ×3 + "+n"; name 14 w600 "& n more"; "{n} items · date"; total w700 | | pressed overlay | | "Order OD10482, Out for Delivery, ₹1,146" |
| **Address card** | card padding 16: type icon 20 `primary` + label 14 w600 + Default badge; name; address 14/20 `on-surface-variant`; phone; text buttons Edit, Delete (`error`), Set as Default | list, selectable radio card (sheet) | selected: 2 px `primary` on `primary-container` | | |
| **Coupon card** | stub 72 w `accent` with vertical value text 13 w700; body padding 12 16: title 15 w700, condition 12, dashed code (1.5 `outline`, radius 6, 12 w700 +1 letter spacing); Apply text button | eligible, ineligible (opacity .55 + reason) | | | "Coupon HEALTH20, 20% off, Apply" |
| **Article card** | horizontal: image 96 radius 10 + category badge + title 14 w600 + "author · date" 12; Home variant 250 w vertical | | | | |
| **Review card** | quote mark 36 `primary`, title 14 w600, comment 14 `on-surface-variant`, stars (`rating`) + name 12 | | | | "Rated 5 of 5" |
| **Video card** | 120 h radius 14 `secondary` thumb, 44 play disc `surface`, duration badge (black 60%), name 14 w600 | | | | "Play video, Ramesh Iyer, 1 minute 42" |
| **Transaction row** | lead 40 radius 10 (credit `success-container` `south_west`, debit `error-container` `north_east`), description 14, "date · ID" 12, amount w700 `success`/`error` with +/−, "Completed" 12 | | | | |
| **Referral row** | avatar 40, name, date, amount, status badge | | | | |
| **List / menu row** | min 56, padding 8 16, lead 40 radius 10 `primary-container`, label 15 w500 (+ 12 subtitle), trailing chevron; rows grouped in one card with inset 1 px dividers | | pressed `surface-container-high` | | |
| **Accordion** | card, question row 56 min 15 w600 + chevron (rotates 180°, 150 ms), answer 14/21 `on-surface-variant` padding 0 16 16; gap 8 | | one open at a time (FAQs) | | expanded/collapsed |
| **Radio card** | padding 12 16, radius 14, radio 22 (2 px `outline`, selected 2 px `primary` + 12 dot), title 15 w600 + subtitle 12 | | selected 2 px `primary` border on `primary-container`; disabled opacity .55 + reason line | | |
| **Toggle row** | list row + M3 switch 52×32 (off: `surface-container-highest`, 2 px `outline`, thumb 16; on: `primary`, thumb 24 `on-primary`) | | whole row toggles | | |
| **Section header** | title 18/24 w700, subtitle 12, "View All" 14 w600 `primary` (48 hit); padding 0 16, margin-bottom 12 | | | | |
| **Carousel + indicator** | slide width screen-32 with 16 peek, gap 10; dots 6×6 `outline-variant`, active 18×6 `primary`, gap 6; auto-advance 5 s, pause on touch | | | | "Slide 1 of 4" |
| **Quick-action tile** | 4 columns gap 8, padding 10, radius 14, `primary-container`; icon square 40 radius 10 `surface` icon `primary`; title 13/17 w700; subtitle 12/15; badge top-right (Action Needed `error`, 18 h 9 px) | normal, emergency (`error-container`, icon `error` FILL), loading (spinner in icon square) | | | "Upload prescription, action needed" |
| **Category tile** | 72×72 radius 14 `surface` with 52 disc in category tint + icon/image; label 12/15 w500; 4 columns, row gap 14, in `primary-container` panel radius 14 padding 14 8 | | | | |
| **Banner** | radius 20, padding 20, min 132; eyebrow 11 uppercase +1 w600; title 22/26 w700 max 60% width; CTA `.sm` accent; decorative shapes right | dark (`secondary`), light (`primary-container`) | | | banner title |
| **Savings strip** | full width, padding 10 16, `success-container`/`on-success-container`, amount chip `success`/`on-success` radius 6 | | | | |
| **Toast** (reference) | inset 16 sides, 12 above nav/sticky bar; min 44 h, padding 10 14, radius 8, filled: success `success`/`on-success`, error `error`/`on-error`, info inverse `on-surface`/`surface`; filled icon 20; optional underlined action w700 | success, error, info, with action | 3 s (5 s with action or error); new replaces old; swipe to dismiss | body-m 14 | errors `liveRegion` assertive |
| **Dialog** | 328 w, radius 20, padding 24 20 20, `shadow-4`, `scrim`; icon disc 56 (`primary-container`; destructive `error-container`); title 18/24 w700; body 14/20 `on-surface-variant`; two equal 48 h buttons gap 8 (outlined left, primary/destructive right) | info, confirm, destructive (verb label), input (left-aligned, multiline field), form (Edit Profile, top-up; close × top-right) | | | |
| **Bottom sheet** | top radius 28, grab 36×4, header padding 4 8 4 20 (title 18 w700 + close 48), body padding 8 20, sticky footer padding 12 20 | address, coupons, filters, sort, upload method, payment status | drag/scrim dismiss (not during payment) | | |
| **Skeleton** | blocks `surface-container-high`, radius 10 (text lines 12–14 h radius 6), shimmer `surface-container-low` 1200 ms; shown after 300 ms | per screen | reduce motion: static | | "Loading" (one label per screen) |
| **Empty state** | padding 32 24, art disc 132 `primary-container` with 56 icon `primary`, title 20/26 w700, body 14/20 max 280, one primary CTA | | | | |
| **Error state** | as empty, disc `error-container`, icon `error`, CTA "Retry" with `refresh` | | | | |
| **Offline banner** | padding 10 16, inverse colours, `wifi_off` 20, 13 w500, "Retry" `accent` w700; below app bar | offline, back online (success, 2 s) | | | live region |
| **Status timeline** | dot 28 (done `primary` + check; current `primary-container` ring 2 `primary`; todo `surface-container-high`; fail `error`), connector 2 px (`primary` done, `outline-variant` todo), title 14 w600, meta 12 | order, prescription | | | "Step 3 of 6, Shipped, current" |
| **Upload tile + thumb** | tile radius 14, 1.5 dashed `primary`, `primary-container`, min 104, icon 24 `primary`, label 13 w600, sub 12; thumb 88×104 radius 10, remove × 26 (inverse, 2 px `surface` ring), progress 4 h bar | image, camera, PDF, add more | uploading progress; error (red outline + retry icon) | | "Remove prescription 1" |


**Reference-layout components** (the design system's "Reference layouts" group; these take precedence over the generic ones above wherever a screen uses them):

| component | spec |
|---|---|
| `RefHomeHeader` | see A6.6 §1; 44 dp outlined circles (2 px `primary` inset ring, icon `primary`), wallet chip 26 h radius pill 1.5 px `primary`, 12 w700 |
| `RefProductCard` | see A6.7 |
| `UploadRxCard` | radius 16, padding 12 14, `primary-container` + 1 px `outline-variant`; clipboard 56; title 16/21 w700 `primary` (single line); subtitle 14; pill CTA 36 h, radius pill, 13 w700, letter-spacing .4, or arrow 30 |
| `OfferCard` | radius 12, 1.5 px dashed `primary`, `primary-container`, padding 26 0 30; ribbon `secondary` 12 w600 radius 4 centred on the top edge; columns split by a dashed line; eyebrow 12 w700 +.6, value 28/34 w800 (`primary`, second column `on-primary-container`), line 11 w700; CTAs 32 h pill `primary` overlapping the bottom by 16 |
| `CategoryPanel` | panel radius 16, padding 10, gap 10, 3 columns; tile `surface`, radius 8, height 118, padding 10 10 8, name 14/17 w600 top-left, art bottom-centre; ornament heading 13 w500, uppercase, +1.4, flourish icons 18 + 22 × 1.5 dash lines |
| `CartBox` | box radius 18, `0 2 12 rgba(16,40,38,.08)`; tinted header 15 (ETA w700 `primary`); item row padding 14 16, image 60, name 15 w600, meta 13, outlined stepper 30 h radius 6 (1.5 `primary`), circled × 26; bill: heading 15 w700 uppercase +.4 with receipt icon, rows 15 (label `on-surface-variant`, value w600), 1 px `on-surface` rule, total w700; savings box: `success-container` header + amount chip, dashed rows; info notes: 28 icon + 14 w700 title + 13 body, dashed dividers |
| `PrescriptionProcess` | add tile 118 radius 14 dashed 1.5 `primary` on `primary-container`; thumb 98 radius 14 (× 22 inverse); steps: 32 circle `primary-container` + dashed 2 px connector at 50% opacity; process timeline: 46 circles (done `primary`, current `primary-container`, to-do `surface-container-high`, failed `error`), 2 px connector (`primary` when done), title 16 w700, body 14/20; "What happens next?" box radius 16 tinted |
| `PillButton` | 52 h, radius 26, 17 w600; outline (1.5 `primary`), disabled; PD in-cart: pill stepper (flex 1, 18 w600) + 60 × 52 outlined cart square radius 14 with count |
| Reference bar | 60 h: back chevron 48 + title 22 w700 + trailing (text action or 40 dp cart circle); centred-title variant 64 h with 19 w700 title + 13 subtitle and a 1 px divider (prescription screens) |
| Footer sheet | top radius 20, `0 -6 20 rgba(16,40,38,.08)`, padding 12 16 16; optional delivery-address row (pin 26 `primary`, "Delivery Address ▾" 16 w600 `primary`, address 14 w600, "Change ›") above the `PillButton` |
| Underline field | padding 14 0 6, 1.5 px bottom border (`outline` → `primary` focused → `error`); label 12 w500 uppercase +.3 (optional hint in 11 `on-surface-variant`); value 17 w600 / placeholder 15 `on-surface-variant` |

---

## 8.4 Feedback rules

| situation | pattern |
|---|---|
| Result of a user action (added, removed, copied, saved, applied) | **Toast** bottom; with "Undo" for reversible removals (cart item, wishlist item, address set default is confirmed instead) |
| Action failed (network/server) | **Toast** error with "Retry" when the action can be retried |
| Form validation | **Inline** under the field, on blur and on submit; never a toast for a field error (exception: Checkout "Place Order" summary toast + scroll to first problem section) |
| Whole screen/section load failure | **Error state** with Retry (in-block for Home blocks) |
| Decision that is destructive or needs explicit consent | **Dialog** (Login Required, Remove All, Delete address, Set default, Logout, Remove prescription order, Cancel/Return reason) |
| Picking from a list | **Sheet** (address, coupon, filter, sort, upload method) |
| Payment outcome | **Payment status sheet** (success → Order Confirmation; failed → Try Again / View Order; pending → OK) |
| Offline | **Offline banner** + toast when an action needs network; No-internet dialog only if a blocking request is in flight |

**Blocking loader policy** (scrim + spinner card with a line of text): only for **payment / order placement**, **prescription & review file upload**, **wallet top-up initiation**. Everything else:

| action | today | new |
|---|---|---|
| Add to cart | blocking | optimistic: button → stepper instantly; revert + error toast on failure |
| Cart quantity change | blocking | optimistic stepper; revert + "Failed to update quantity" + Retry |
| Remove item | blocking + confirm | optimistic remove + "Item removed · Undo" (5 s); API call after toast closes or immediately with re-add on Undo (engineer's choice; behaviour same) |
| Address save | blocking | button loader on Save |
| Address delete / set default | blocking | confirm dialog → button loader in dialog → toast |
| Wallet top-up | blocking | button loader "Add Money…" until Razorpay opens |
| Place order | blocking | blocking "Placing your order…" (kept) |
| Prescription upload | blocking | per-file progress + button "Uploading 2 of 3…"; blocking only during final submit |
| Pincode check | blocking | inline loader in "Check" button |
| Coupon apply | blocking | inline loader in "Apply" button |
| Quick Order | silent | spinner in tile icon + toast "Adding {n} items from your last order…" → Cart |

**Undo** lives 5 s; **optimistic** updates keep a snapshot and restore it on failure.

---

## 8.5 Screens

Each screen lists layout (top → bottom), strings, actions, states, changes. Component names refer to 8.3; mockup frames on the canvas use the same codes.

### A5 Global elements
- **Home header**: "Deliver to" (12, `on-surface-variant`) / city of default address (16 w700, ellipsis) + `expand_more` → Select Address sheet; no address → "Add Address" (same slot, `primary`) → Add Address page / ETA line `bolt` + "Delivery in 60 mins" (13 w600) / wallet chip `account_balance_wallet` + "₹{balance}" → Wallet / cart icon with count → Cart / `account_circle` → Profile. Guest: no wallet chip.
- **Standard app bar**, **logo app bar**, **bottom nav** (Home, Orders, Wishlist, Profile; guest → Login, then return to that tab).
- **Floating cart bar** on Home, Search results, Browse, Categories: "{n} Item"/"{n} Items" · "₹{total} · Delivery in 60 mins" · "View cart" → Cart.
- **Toasts**: one component, bottom (thumb reach; doesn't cover header/search; reference does the same). Defaults: error title "Something went wrong"; success "Success"; info 3 s; exit "Press back again to exit".
- **Dialogs**: Login Required (`lock`, "Login Required", "Please login or create an account to access this feature.", Cancel / Login); confirmations (see copy table); Reason input; Edit Profile; Wallet top-up (quick chips ₹100 / ₹500 / ₹1000); No internet (new copy); Payment status sheet.
- **Sheets**: Select Address, All Coupons, Apply Filters (Discount chips 10%–50%, Rating 4★/3★/2★ & above, Reset / Apply), **Sort By** (new sheet: Popularity, Price: Low to High, Price: High to Low, Newest Arrivals; radio list, applies on tap).
- **New global states**: full-screen error, empty template, offline banner, maintenance, force update, splash retry.
- **Post-login return**: store the intended route (and pending action, e.g. "add to wishlist") before opening Login; after OTP success `go` back to it and replay the action; default Home.
- **Notification landing**: order notification → Order Details (OD id); prescription notification → Upload Prescription, Pending tab, scrolled to that prescription; payment pending → Order Details with the pending note highlighted. If the target fails to load → its error state with Retry, never Home.

### A6.1 Splash
`surface` background, decorative `primary-container` circle top-right (220) and `accent` pill bottom-left, centred logo (mark 44 radius 14 + "Clarivance One"), tagline "Meds in minutes, care you can trust." (14 `on-surface-variant`); 120×4 indeterminate bar 72 from bottom. **Slow (>6 s)**: spinner + "Taking longer than usual… Check your internet connection." **Failed**: error note "We couldn’t start Clarivance One / Check your connection and try again." + block "Retry" (re-calls config). **Maintenance** (flag): empty template `construction`, "We’re upgrading Clarivance One", "We’ll be back shortly. Your cart and orders are safe. For urgent help, call us.", CTA "Call support" (support phone), auto-retry 60 s. **Force update**: `system_update`, "Update required", "A new version of Clarivance One is available with important fixes. Please update to continue.", "Update now" → store; "You have v{x} · Latest v{y}". Change: app no longer closes silently.

### A6.2 Onboarding
"Skip" text button top-right (hidden on last page) → Login. Illustration 280 disc (`primary-container`) with 176 white rounded square (radius 44, `shadow-2`) holding a 96 px icon (`verified`, `shield_lock`, `two_wheeler`, `support_agent`) + `accent` pill and `secondary` dot. Title display-s 28 w700 centred; subtitle 15/22 `on-surface-variant`; dots; block button "Next" / last "Get Started" → Login. Copy as today.

### A6.3 Login
Top band 250 h `primary-container`, bottom radius 32, decorative `primary` circle + `accent` pill, logo top-left, "Welcome Back" (28 w700) / "Login to continue" bottom-left. Field "Mobile Number" with "+91" prefix, hint "Enter your mobile number", helper "We’ll send a 6-digit OTP by SMS", errors "Please enter phone number" / "Please enter a 10-digit phone number". "Send OTP" disabled until 10 digits; loading "Sending OTP…". Server error inline note (default "Failed to send OTP"). Divider "OR". Outlined "Continue as Guest" with own loader "Continuing…". Footer 12 px: Terms and Conditions / Privacy Policy links (w600 `primary`) → policy pages.

### A6.4 OTP
Back button; "Welcome Back" / "Login to continue"; "Enter the 6-digit OTP sent to **+91 {number}**" + inline link "Change Mobile Number" (back). OTP boxes (SMS autofill, paste, auto-submit). Row: "Resend OTP in 0:{ss}" (30 s) → then text button "Resend OTP"; right "Auto-reading SMS" 12. "+ Enter Referral Code" expands field "Referral Code (Optional)" (`redeem` icon, hint "e.g. ANANYA50"). "Verify And Continue" (loading). OR, "Continue as Guest". Errors inline: "Please enter OTP", "Please enter valid 6-digit OTP", server / "Failed to verify OTP", "Failed to send OTP". Success toast "OTP sent to +91 {number}". Back → exit toast.

### A6.5 Add Details
"Welcome!" eta badge + "Skip for now" (→ Home). Heading "Tell us about you" / "So we can address you and send order updates." Fields Full Name (`person`, "Enter your full name"), Email (`mail`, "Enter your email address"). Card on `primary-container` "Why provide this info?" with 4 check bullets (copy unchanged). Lock note "Your information is secure and will never be shared with third parties". Block "Continue" (loading) at bottom. Toasts as today (fixed punctuation).

### A6.6 Home (reference layout — screenshots 6–13)
Background: `primary-container` → `surface` fade over the top 150 dp.
1. **Header** (`RefHomeHeader`): "Hello **{first name}**" 17/22 (guest: "Hello **there**") / default-address city 15 w600 `primary` + `expand_more` (→ Select Address sheet; no address → "Add Address") / "Delivery in **⚡60 Mins**" 14 (ETA in `primary` w700) + outlined wallet chip "₹{balance}" (26 h, 1.5 `primary` border; → Wallet; hidden for guests). On the right: two 44 dp outlined circles (2 px `primary` ring): cart with a count badge (→ Cart) and profile (→ Profile). First launch only: a dark coach-mark tooltip "Your order will be delivered here" on the address line.
2. **Search** (`pl-search`): 52 h, radius 14, 1.5 `primary` border; "Search For" `on-surface-variant` + rotating bold word in `primary` ("Medicine", "Vitamins", "Diapers"); tap → Search.
3. **"OR" divider**, 12 px, lines `outline` at 60%.
4. **Upload-prescription card** (`UploadRxCard`): clipboard art 56, "Upload prescription" 16 w700 `primary` + "Get medicines fast!" 14, pill "UPLOAD" (36 h, uppercase w700) → Upload Prescription (guest → Login Required); red "Action Needed" badge on the top edge when an approved prescription is waiting.
5. **Quick tiles row** (3 columns, gap 8): Quick Order / Reorder easily, Track Order / Real-time updates, Emergency / 60 min delivery (`error-container`, "Bangalore Only" badge). Tile: radius 14, 34 dp white icon circle, title 14 w700, subtitle 12.
6. **Server blocks** (24 dp gaps, each with a skeleton, hidden when empty):
   - *Text strip* → `OfferCard` ("Special Offers" ribbon, two dashed halves, pill CTAs overlapping the bottom edge; one offer = one centred column).
   - *Shop by Category* → ornament heading "✦— SHOP BY CATEGORY —✦" (13 w500, letter-spacing 1.4, uppercase) + "View All" + `CategoryPanel` (3 columns of white tiles in the tinted panel).
   - *Hero carousel* → full-width banners radius 16, min 170: dark `secondary` with an `accent` tag pill, or brand `primary` "GET YOUR MEDICINE IN / 60 MINS / ORDER NOW" (title 34 w800, `accent` pill CTA); dots below.
   - *Product row* → section title 17 w700 (server title, default "Products") + 2-row horizontal grid of `RefProductCard` (300 w, gap 12) with the next column peeking.
   - *Video Testimonials*, *Customer reviews*, *Articles*: same section title style + "View All"; cards use the `RefProductCard` container style (radius 16, border + soft shadow).
7. **"Need a little help?"**: 34 w800 in `primary-container` (decorative) + link "Tell us what you’re looking for ›" (`primary`) → Help & Support.
8. Floating cart bar (radius 26 pill) and bottom nav.
States: skeleton (header, search, Rx card and tiles render immediately), layout-failed card with Retry, pull-to-refresh, offline banner, Quick Order spinner in its tile + toast, guest variant.

### A6.7 Product card (`RefProductCard`, screenshots 9–14)
300 × ≥104 dp (358 in lists, 282 next to the Browse rail), radius 16, 1 px `outline-variant` border + `0 2 8 rgba(16,40,38,.05)`. Image 72 on the left. Name 14/18 w600 (2 lines). Meta 13 `on-surface-variant` "pack • brand" (brand default "Clarivance One+"). Rx tag. Price row: price pill (`primary`, white 15 w700, radius 4, 2 px `primary-container` offset shadow) + struck MRP 13 + "{x}%" 13 w700 `primary` (whole numbers). On the right of the price row, a 28 dp `primary` circle "+" → after adding, a mini pill stepper (delete at qty 1 / −, count, +); it wraps under the price when space runs out. Out of stock: image at 45% opacity and an "Out of Stock" pill instead of the button (tap → toast). Heart (36 dp hit area) top-right where wishlist applies (guest → Login Required). Tap the card → Product Details.

### A6.8 Search (reference layout — screenshots 17, 19–21)
Field 52 h with a back arrow inside (live, autofocus, clear ×) and a tinted strip attached below it: "Medicines delivered in **⚡60 mins**" (`primary-container`, bottom radius 14). Then "OR" and the Upload-prescription card with an arrow ("Place your order instantly!"). Empty query: "Recent Searches" + "Clear All", rows with history icon + ×; empty → "No recent searches" / "Your searches will show up here."; "Popular searches" chips; "Popular Health Categories" horizontal 74 dp tiles. Typing: a 2 px progress line under the field + "Searching…" + skeleton cards. Results: category chips ("All" + categories), "{n} results found" + sort chip → Sort sheet, a `RefProductCard` list (358 w, gap 12, hearts shown), infinite scroll, cart bar. No results: "No Results Found" / "You can ask for a specific product to us." / "WhatsApp Us" + tip. Error: "Something went wrong" + Retry.

### A6.9 Categories
Reference bar (back chevron + 22 w700 title "All Categories" + outlined cart circle). Subtitle "Browse through our wide range of healthcare and wellness products". Ornament heading "SHOP BY CATEGORY" / "Quality products for you". `CategoryPanel` with "{n} Products" under each name. A "Need Help?" tinted card ("Can’t find what you’re looking for? Our customer support team is here to help!") + an outline pill "Contact Support" → Help & Support.

### A6.10 Sub-categories
Reference bar with the parent name. Ornament "SUB CATEGORIES" + `CategoryPanel` (tile → product list). Empty: "No sub categories available" / "Browse all {Parent} products instead." / "View products".

### A6.11 Browse (reference category page — screenshot 14)
Reference bar (title = category, or "Search Results for {query}") + cart circle. Chip row: "Filter" (with a count badge) → Filters sheet, "Sort By" → Sort sheet, plus active-filter chips with ×. Body: a **left rail** 92 dp wide of sibling sub-categories (62 dp tiles radius 16, labels 13; the selected tile is filled `primary` with an `on-primary` icon) and a **product list** of `RefProductCard` (282 w, gap 12) on the right with infinite scroll and an end spinner. States: skeleton cards, "No products found" / "Try removing a filter or browse another category." / "Clear filters", error + Retry.

### A6.12 Product Details (reference layout — screenshots 15, 16, 23)
- **Top**: 46 dp raised square back button (white, radius 10, shadow) on the left; 42 dp tinted circles (`primary-container`, icon `primary`) for wishlist and share on the right. Media 330 dp tall: carousel (videos first, autoplay muted), the next image peeks, dots, tap to zoom. On scroll the top collapses to: back square + product name (15 `on-surface-variant`) over the price (17 w700) + the two circles, with a 1.5 px `primary-container` divider.
- **Info**: ETA pill "⚡ Get in {n} mins" (28 h, `primary`, bolt in `accent`); title 22/28 w700; brand 16 `on-surface-variant`; rating "★ {avg} ({count})" + Rx badge "Rx required"; "Composition: …"; pack line 16 (default "Strip of 10 Tablets"); price row: "₹ {price}" 22 w700 `primary` + `accent` pill "{x}%" + struck MRP 16.
- **Trust row**: "100% Genuine Medicines", "Fast Delivery", "Easy Returns", with 1.5 px dashed vertical dividers.
- **Check Estimated Delivery**: underline pincode field + pill "Check"; result notes: success (`success-container`) "Estimated Delivered by: {date} {time}", not deliverable (`error-container`) "Not deliverable to {pincode} yet. Try another pincode or contact support.", inline errors as today.
- **Bands**: "Substitute products available in **60 mins**" on `primary-container` (only when present) and "Similar Products available in **60 mins**" on `surface`, each a horizontal `RefProductCard` row.
- **Product Overview ✦** accordion card (radius 14): Description (open by default), Packaging Details, Safety Advice, Reviews (average, list, "All Reviews ›", empty "No reviews yet." / "Be the first to review after you receive this product."), Manufactured by ("Manufacturer : …").
- Note "Images shown are for reference only…" 14 `on-surface-variant`; faded heading "Found something incorrect?" + link "Let us know ›" (→ Help & Support).
- **Footer** (`PillButton`): full-width 52 dp pill "Add to Cart" → after adding, a wide pill stepper (delete/−, qty, +) + a 60 × 52 outlined cart button with the count (→ Cart). Out of stock: disabled pill "Out of Stock". Add → success toast "Added to cart" with "View cart".
- States: skeleton; failed → "Couldn’t load this product" + Retry.

### A6.13 Cart (reference layout — screenshots 24–27, 31)
Reference bar "Cart ({count})" + text "Remove All" (`error`, destructive confirm). Savings strip "Yay! You saved **₹{x}** on this order" (`success-container`, amount chip `success`). **Item box** (`CartBox`): tinted header "Arrives in {n} mins ⚡" / "{n} items"; rows with image 60, name 15 w600, "pack · brand" 13, Rx / "Only {n} left" / "Out of Stock" tags, price row (pill + MRP + %), outlined stepper (30 h, radius 6; errors as today), circled × top-right → remove with an Undo toast. **"Ordering for someone else?" / "Add details"** card (opens the Order For choice used at checkout). **BILL SUMMARY** box: Item Total with MRP, Discount on MRP (`primary`, −), Delivery Fee ("FREE", amount, or "Add Address" link), Platform Fee with ⓘ; rule; **Total Payable**. **Total savings on this order** box (green header + rows). Info notes box (Rx needed, genuine medicines). **Footer** (sheet, top radius 20): "Delivery Address ▾" + address + "Change ›" above a full-width pill "Proceed to Checkout · ₹{total}" (guest → Login Required → back to Cart). No address → footer is a single "Add Address" pill. Skeleton, empty ("Your cart is empty" / "Looks like you haven’t added anything to your cart yet." / "Shop Now").

### A6.14 Checkout (reference cart language)
Reference bar "Checkout" + savings strip. Sections with 17 w700 headings, each in the `CartBox` container: **Order Summary** (rows: image 44, name, "Qty: {n}", "Rx Required", price); **Upload Prescription** (dashed "Add Prescription"/"Add More" tile + 98 dp thumbnails with ×; link "I don’t have a Prescription" ↔ "I have a Prescription"; tinted note "We will call you for prescription assistance after placing the order."); **Order For** ("Ordering for someone else?" switch → underline field "Patient’s full name"; off = Myself); **Coupon** (underline field "Enter coupon code" + pill "Apply" → applied row on `accent-container`: "Applied Coupon Code: **{code}** · you save ₹{x}" + "Remove"; "View All Coupons ›" → sheet); **Payment Method** (radio rows Online Payment (UPI/Card) / Cash on Delivery, disabled with the reason; wallet row "Clarivance One Wallet" / "Balance: ₹{x}" with a switch; the wallet + COD rule as today); **Payment Summary** bill box (Subtotal, Wallet Deduction, Delivery Fee, Platform Fee, Coupon Discount, COD Charges, Order Total). Footer: address row + "Place Order · ₹{total}". Validation toasts, the processing loader, and the payment-status sheets (failed: View Order / Try Again; pending: OK; success: Done → Order Confirmation) are unchanged from the previous spec, restyled with pill buttons.

### A6.15 Order Confirmation
180 success disc (`success-container` + `success` 120 with check 72; `accent` pill + `primary` dot); "Order Placed Successfully!" / "Thank you for your order. Your order has been confirmed and will be delivered soon."; card rows "Order ID" "OD{id}", "Estimated Delivery" {range}; bottom: primary "Track Order" → Order Details, outlined "Continue Shopping" → Home, text "Go to Home". Animation: disc scale 0.6→1 (300 ms, `ease-decelerate`) + check draw 250 ms + success haptic. Booking variant: "Booking Placed Successfully!" / "Thank you for your booking. Our team will get in touch with you soon." (no Estimated Delivery row).

### A6.16 Upload Prescription (reference layout — screenshots 32–35)
Centred title bar "Upload Prescription" (back chevron left, divider). Segmented "Upload New" | "Pending Orders" (red dot when approved).
*Upload New*: "Upload your prescription" 24 w700 / "Our pharmacist will verify it and contact you within 2-4 hours."; dashed 118 dp "Add Prescription" tile (→ upload sheet) + 98 dp thumbnails (× remove, PDF icon, per-file progress); "Max 5 images/PDFs allowed"; **How it works** numbered steps (32 dp tinted circles, dashed connectors): "Upload your prescription / Photo or PDF, up to 5 files.", "Pharmacist verifies / We call you within 2-4 hours with availability.", "You review & pay / Your cart appears under Pending Orders.". Footer sheet: address row ("Select Delivery Address / Choose where to deliver your medicines" → Select Address sheet, or the address + "Change") + pill "Submit Prescription" (disabled until a file and an address are chosen; "Uploading {i} of {n}…").
*Upload sheet* (brand-colour bottom sheet, top radius 22): "Upload your Prescription" / "Choose how you want to upload your prescription", close; 54 dp white circles "Take Photo", "Gallery", "Upload PDF"; "Your prescription must include" with a sample sheet and four numbered points (Doctor’s details, Date of prescription, Patient’s details, Medicine details).
*Submitting*: title "Submitting Prescription", a 240 dp tinted disc with the document, "This takes a few seconds", and a checklist (Uploading your prescription ✓ / Sending to our pharmacist (spinner) / Saving your delivery address).
*Pending* (`PrescriptionProcess`): header "Prescription ID" + id + status badge; timeline of 46 dp circles: Prescription Uploaded (done) → Pharmacist Review (current, "We are currently reviewing your prescription. You will be notified once it’s approved." + "Usually within 2-4 hours.") → Medicines Added to Cart → Ordered; a "What happens next?" tinted note; a "Your Uploaded Prescriptions" card with thumbnails + "Re-upload". **Rejected**: the timeline's second step is a red ✕ "Prescription Rejected" + "This prescription was rejected. Please upload a valid one if needed." + a "Rejection Reason" box + thumbnails ("View") + pill "Upload New Prescription". **user_rejected**: "Re-upload needed" / "Your previous prescription was rejected. Please upload a new prescription.". **Completed**: "Order placed" / "Your order for this prescription has been placed. Track it in My Orders." + outline pill. **None**: empty state + pill "Upload New Prescription". **Approved**: a success note "Prescription approved / Our pharmacist prepared your order. Review and pay." then Checkout-style boxes: Prescription Order (+ "Remove All" → destructive dialog "Remove whole prescription order?"), items with outlined steppers, Coupon, Order For switch (+ error "Please enter the other patients name"), Payment Method, Payment Summary (Subtotal, COD Charges, Delivery Fee, Platform Fee, Coupon Discount, Total Amount, Wallet Balance Used, Order Total); footer address row + "Place Order · ₹{total}".

### A6.17 Addresses
**My Addresses**: app bar; tonal "+ Add New Address"; address cards (Edit, Delete → destructive confirm, Set as Default → confirm); list-end spinner; empty "No addresses found." / "Please add a new address." **Add/Edit Address — full page, reference layout (screenshots 29–30)**: a 150 dp map-style header (decorative streets, `primary` pin, outlined back circle, "Use current location" chip with loader and errors as today); heading with pin "Add Address"/"Edit Address" + "Enter your delivery address details"; tinted note "Please add your full address for timely delivery"; **underline fields** (label 12 uppercase, value 17 w600, 1.5 px `outline` underline → `primary` when focused, `error` + message on error): Full name, Phone number, House / Flat / Block no, Building, Street, Area, Landmark (OPTIONAL), Pin code + City (2 columns), State; "SAVE ADDRESS AS" chips Home / Work / Other (selected = `primary` outline on `primary-container`); checkbox "Set as default delivery address"; footer: outline pill "Cancel" + pill "SAVE AND PROCEED" (loader). Hints, validation messages and toasts as today.

### A6.18 Profile
App bar "Profile" (no back). User card: avatar 64 (photo or initials on `primary`), name (default "User Name"), email (default "user@email.com"), phone, tinted edit button → Edit Profile dialog; tapping the card → **My Profile**. Wallet card on `secondary`: "Clarivance One Wallet", balance 28 w700, accent "Add Money" → top-up dialog, 2 recent transactions (description default "Transaction", ±amount), "Recent Transactions · View all" → Wallet. Menu card rows (icons: `location_on`, `favorite`, `redeem`, `support_agent`, `gavel`, `shield`, `currency_rupee`, `assignment_return`). Destructive-outlined "Logout" → dialog. Footer "Clarivance One v{version}" / "Developed by **Edwid Technologies**" (link). Guest: tinted card "You’re browsing as a guest" / "Login to track orders, save addresses and use your wallet." / "Login"; menu shows only Help & Support and the 4 policies. Toasts as today.

### A6.19 My Profile
App bar "My Profile"; avatar 96 with camera badge + "Change Photo"; "Full Name" field; "Date of Birth" field (opens M3 date picker, format "14 Aug 1991"); "Gender" radio cards Male / Female (proposal: "Prefer not to say", 8.8); sticky "Save Changes" (loading). Reached from Profile user card and "Edit full profile" in the dialog.

### A6.20 Wallet
Header on `secondary` (bottom radius 28): transparent app bar "Clarivance One Wallet", "Available Balance", amount 36/44 w700, accent "Add Money to Wallet" → dialog. Summary cards "Total Credited" (`success`) / "Total Debited" (`error`). "Transaction History": transaction rows, date "MMM dd, hh:mm a", "ID: {id}", status "Completed"; infinite scroll. Empty "No transactions yet" / "Add money or get refunds and cashback here.". Loading skeleton. **Top-up success (new)**: stay on Wallet, refresh balance, toast "₹{x} added to your wallet" (not Profile).

### A6.21 Wishlist
App bar "My Wishlist" (no back; bottom nav tab) + "Add all to cart" (`add_shopping_cart`) + cart. Row cards (358 w) with filled heart; action "Add to Cart" / outlined "Item in Cart" / disabled "Out of Stock". Heart tap → confirm dialog "Remove from Wish List?" / "Want to remove from Wish List?" / Remove → toast "Removed from wishlist · Undo". Empty "Your wishlist is empty." / "Tap the heart on any product to save it here." / "Explore products". Infinite scroll.

### A6.22 My Orders
App bar "My Orders" (no back); status chips row (All, Pending, Processing, Shipped, In Transit, Out for Delivery, Delivered, Cancelled, Returned); order cards (8.3); pagination spinner. Empty "No orders found." + body by filter + "Start Shopping".

### A6.23 Order Details
App bar "Order Details" + "Help" → Help & Support. Status card: order id + status badge, timeline (Order Placed → Processing → Shipped → In Transit → Out for Delivery → Delivered with timestamps); terminal states (Cancelled/Returned) end the timeline with a fail/terminal dot and text; request outcomes: "Your cancellation request has been rejected." / "Your return request has been rejected." / approved variants with refund note; tonal "Track Shipment" (courier link). Payment-pending warn note (non-COD). Sections: "Products" (image 56, title, "Qty: {n} · {variant}", stars "Your review" if reviewed, text button "Write a Review" when delivered; tap → product), "Order Details" rows with icons (`person` Order For, `tag` Order ID, `calendar_today` Order Date, `flag` Order Status), "Delivery Details", "Price Details" (Subtotal, Delivery Fee FREE/amount, COD Charges, Platform Fee, Coupon Discount, Wallet Deduction, **Total Payable Amount**), "Payment Method" (method + amount, "Wallet Payment"). Actions: destructive-outlined "Cancel Order" (Pending → Out for Delivery; if already requested show request status badge instead) → reason dialog; delivered: outlined "Return Request" + "Invoice" (opens PDF), primary "Reorder" (→ Checkout; error toast "Failed to prepare reorder items"). Help card "Need Help?" / "Contact our support team for assistance.". States: skeleton; error "Couldn’t load order details" / Retry.

### A6.24 Add Review
App bar "Add Review"; product row; "Your Rating" 5 stars 44 px (`rating` filled, `outline` empty) + word (Poor/Fair/Good/Very good/Excellent); error "Please provide a rating"; "Your Review" multiline hint "Write us a review"; "Upload Images" thumb + tile; sticky "Submit Review" (blocking during image upload). **Success (new)**: empty-template `thumb_up` "Thanks for your review!" / "Your review of {product} helps other customers choose with confidence." / "Back to Order".

### A6.25 Refer & Earn
Hero card on `secondary`: "YOUR REFERRAL CODE", dashed code box 22 w700 +2 spacing, accent "Copy" → "Copied" + toast "Referral code copied to clipboard!"; text "Share your code with friends. You earn ₹{x} when they place their first order, and they get ₹{y} off." Primary "Share with Friends" ("Sharing…"). "How it works" 3 steps (Share your code / Friend orders / You both earn). "Referral history" rows; empty "No referral history found".

### A6.26 Help & Support
Segmented FAQs | Contact Us. FAQs: topic chips ("All Topics" + categories), accordions, empty "No FAQs available for this topic.", card "Still need help?" / "Our support team is available 24/7 to assist you" / "Contact Support" (switches tab). Contact: cards Call Us (number), Email Us (address), WhatsApp Us / "Chat on WhatsApp" (48 icon tiles in `primary-container`, `info-container`, `success-container`); errors as toasts (copy unchanged); "Our Office" card with address.

### A6.27 Content
**All Articles**: app bar "Health Articles" / "Expert medical insights"; search "Search articles, topics, authors..."; chips; "All Articles"; horizontal article cards; pagination; empty/error templates. **Article**: hero 240 with raised back; category badge (default "General"); title headline-m; "author · date · read time"; HTML body 16/26 with styled h3, tables (header `surface-container`, 1 px rows), links `primary` underline. Empty "No article item present.". **All Reviews**: rows (avatar, name default "Anonymous", stars, date, text, image). **Customer Reviews**: review cards; empty "No reviews found". **Video Testimonials**: 2-column video cards; empty "No testimonials found". **Policy pages**: standard app bar; body-l 16/26, h3 18 w700, "Last updated" 12. **In-app web view**: app bar with close × + title + domain subtitle, 3 px `primary` progress bar.

---

## 8.6 Copy changes

| screen | old text | new text | reason |
|---|---|---|---|
| Onboarding p4 | Next | Get Started | Last page leads to Login |
| Login | (none) | We’ll send a 6-digit OTP by SMS | Helper sets expectation |
| OTP | Enter the 6-digit OTP sent to {n} | Enter the 6-digit OTP sent to +91 {n} | Show prefix |
| OTP | (none) | OTP sent to +91 {n} (toast) / Auto-reading SMS | Feedback |
| OTP | Enter Referral Code | + Enter Referral Code (expands) | Collapsible |
| Add Details | (heading not defined) | Tell us about you / So we can address you and send order updates. | Designed copy |
| Add Details | Please enter a name or email. etc. | unchanged | — |
| Splash | (app closes) | We couldn’t start Clarivance One / Check your connection and try again. / Retry | New failure state |
| Splash | (none) | Taking longer than usual… Check your internet connection. | Slow state |
| Maintenance | (none) | We’re upgrading Clarivance One / We’ll be back shortly. Your cart and orders are safe. For urgent help, call us. / Call support | New screen |
| Force update | (none) | Update required / A new version of Clarivance One is available with important fixes. Please update to continue. / Update now | New screen |
| No internet dialog | Your internet connection is lost. Please reconnect to continue chatting. | You’re offline / We can’t reach Clarivance One right now. Check your Wi-Fi or mobile data. / Retrying in {n} s | Wrong context |
| No internet dialog | Leave Chat | Retry now (+ Open settings) | Wrong context |
| Offline banner | (none) | You’re offline. Showing saved info. · Retry | New |
| Home header | (none) | Delivery in 60 mins | ETA line |
| Home error | (endless spinner) | Couldn’t load your home page / Something went wrong while loading offers and products. Your cart is safe. / Retry | New state |
| Quick Order | (silent) | Adding {n} items from your last order… | Feedback |
| Product card | 12.50% OFF | 12% OFF | Whole numbers |
| Product card | Go to Cart | (stepper) | Pattern change; cart bar leads to Cart |
| Product Details | Rx | Rx required | Clarity on detail page |
| Product Details | (none) | Inclusive of all taxes | Standard Indian pricing note |
| Product Details | (no failure result) | Not deliverable to {pincode} yet. Try another pincode or contact support. | New state |
| Product Details | (endless spinner) | Couldn’t load this product / Check your connection and try again. / Retry | New state |
| Product reviews | No reviews yet. | No reviews yet. / Be the first to review after you receive this product. | Guidance |
| Search | No recent searches | No recent searches / Your searches will show up here. | Guidance |
| Search | (none) | Popular searches / Browse categories / Searching… / Tip: check the spelling or search by salt name. | New aids |
| Search | Something went wrong | Something went wrong / We couldn’t search right now. Please try again. / Retry | Retry |
| Browse | No products found | No products found / Try removing a filter or browse another category. / Clear filters | Guidance |
| Sub-categories | No sub categories available | + Browse all {Parent} products instead. / View products | Next step |
| Cart | Are you sure want to remove this item? (dialog) | Item removed · Undo (toast) | Faster, reversible (8.8) |
| Cart | (none) | Yay! You saved ₹{x} on this order / Arrives in {n} mins to {label} / {n} item needs a prescription. You can upload it at checkout. | Pattern from reference |
| Cart | Remove All Items / Are you sure you want to completely clear your cart? | unchanged; button label Remove All | Verb button |
| Checkout | Please upload prescription or Select don't have a prescription | Upload a prescription or choose “I don’t have a Prescription” | Grammar |
| Checkout | Applied Coupon Code: {code} | Applied Coupon Code: {code} · you save ₹{x} | Value |
| Checkout | Failed payment → Home | Payment failed / Your order {id} is saved. No money was taken, or any debit will be refunded in 5–7 days. / View Order · Try Again | New flow |
| Payment sheet | (unused) | Payment successful / Payment pending copy (see A6.14) | Now used |
| Payment | (none) | Processing payment… / Don’t press back or close the app | Blocking state |
| Confirmation | Our team will be get in touch with you soon. | Our team will get in touch with you soon. | Grammar |
| Prescription | (none) | How it works: Upload prescription · Pharmacist verifies · Review & pay | 3-step visual |
| Prescription | USER_REJECTED | Re-upload needed | Friendly label |
| Prescription | Your previous uploaded prescriptions got rejected, Please upload a new prescription. | Your previous prescription was rejected. Please upload a new prescription. | Grammar |
| Prescription | (none) | Prescription approved. Our pharmacist prepared your order. Review and pay. | Context |
| Prescription | Remove All (no confirm) | Remove whole prescription order? / All medicines prepared for {id} will be removed. You’ll need to upload the prescription again. | New confirm |
| Prescription | (none) | Uploading {i} of {n}… | Progress |
| Address dialog | (title) Are you sure… | Delete address? / Set as default? as titles; body unchanged; buttons Delete / Set Default | Verb buttons |
| Address | Location permissions are permanently denied… | unchanged + action “Settings” | Recovery |
| Profile | (none) | You’re browsing as a guest / Login to track orders, save addresses and use your wallet. | Guest variant |
| Edit Profile | (none) | Edit full profile (link) | Links My Profile |
| Wallet | (→ Profile after top-up) | ₹{x} added to your wallet | Success state |
| Wallet | No transactions yet | + Add money or get refunds and cashback here. | Guidance |
| Wishlist | Your wishlist is empty. | + Tap the heart on any product to save it here. / Explore products | CTA |
| Wishlist | (none) | Removed from wishlist · Undo | Feedback |
| My Orders | No orders found. | + context line / Start Shopping | CTA |
| Order Details | Cancel dialog body (none) | Tell us why you’re cancelling. This helps us improve. | Context |
| Order Details | (endless spinner) | Couldn’t load order details / Retry | New state |
| Add Review | (none) | Thanks for your review! / Your review of {product} helps other customers choose with confidence. / Back to Order | Success state |
| Refer & Earn | You earn ₹{x} … | You earn ₹{x} when they place their first order, and they get ₹{y} off. | Complete sentence (values from server) |
| Categories | (none) | View products (sub-category empty) | Next step |

---

## 8.7 Assets

**Fonts** (bundle in `assets/fonts/`, declare in `pubspec.yaml`):

| family | weights | file | source |
|---|---|---|---|
| Lexend | variable 100–900 (use 400/500/600/700) | `Lexend[wght].ttf` (or the two woff2 subsets in the design system `fonts/`) | https://fonts.google.com/specimen/Lexend · https://github.com/google/fonts/tree/main/ofl/lexend (OFL) |
| Material Symbols Rounded | 400, FILL 0–1 | use the `material_symbols_icons` package (Rounded) or bundle `MaterialSymbolsRounded[FILL,GRAD,opsz,wght].ttf` | https://fonts.google.com/icons (Apache 2.0) |

**Illustrations** (flat vector, palette only: `primary`, `primary-container`, `accent`, `secondary`, white; no outlines > 2 px; export SVG + 3× PNG):

| file | size | description |
|---|---|---|
| `onboarding_genuine.svg` | 280×280 | Disc `primary-container`; white rounded square holding a verified-seal with check; lime pill top-right, ink dot bottom-left |
| `onboarding_secure.svg` | 280×280 | Same frame; shield with lock |
| `onboarding_fast.svg` | 280×280 | Same frame; rider on scooter with medicine bag, speed lines |
| `onboarding_247.svg` | 280×280 | Same frame; pharmacist with headset, moon + sun |
| `empty_cart.svg` | 132×132 | Disc `primary-container`, shopping bag outline in `primary`, lime tag |
| `empty_wishlist.svg` | 132 | Heart outline + small sparkle |
| `empty_orders.svg` | 132 | Receipt with folded corner |
| `empty_search.svg` | 132 | Magnifier with cross |
| `empty_prescription.svg` | 132 | Prescription sheet with pen |
| `empty_address.svg` | 132 | Map pin with slash |
| `empty_generic.svg` | 132 | Box with lid |
| `error_cloud.svg` | 132 | Disc `error-container`, cloud with slash in `error` |
| `order_success.svg` (or Lottie) | 180 | Green success disc, check stroke animation, lime pill + teal dot confetti |
| `maintenance.svg` | 132 | Wrench + screwdriver |
| `force_update.svg` | 132 | Phone with down arrow |

Mockups use Material Symbols in place of these until produced.

**Existing PNGs**: keep `logo`, `app icon`, `splash` (recolour mark to `primary` #00747C; replace splash background with `surface`); replace `onBoarding1-4` with the new illustrations; replace quick-action PNGs (quickOrder, trackOrder), wallet/credit/debit, genuine, badge, delivery, return/refund/exchange, document, success, error, notFound, onlinePayment, otherPatient, workplace/address, profile-menu icons and doubleQuote with Material Symbols (`replay`, `local_shipping`, `account_balance_wallet`, `south_west`, `north_east`, `verified`, `bolt`, `assignment_return`, `description`, `check_circle`, `error`, `search_off`, `account_balance`, `group`, `work`, `home`, `format_quote`); keep `whatsapp` brand icon (official mark, monochrome `on-surface` or brand green per WhatsApp rules).

---

## 8.8 Proposed removals / open questions

**Proposed removals (still designed)**
1. Cart "remove item" confirmation dialog → replaced by Undo toast (dialog remains available if product prefers; same copy).
2. Product card "Go to Cart" state → replaced by the in-card stepper; floating cart bar navigates to Cart.
3. Address Add/Edit as a dialog → full page (same fields and rules).

**Open questions**
1. Pillo has image / camera search (screenshot 18). Worth adding "Search by photo" to Search? (Not designed.)
2. Pillo shows delivery tips, delivery instructions and "Ordering for someone else?" in the cart (24, 29). We already have "Order For"; do we want delivery instructions?
3. Map-based address picking (28) vs our "Use current location" only.
4. "Notify me when available" for out-of-stock items (23): API support?
5. Gender option "Prefer not to say" / "Other" on My Profile (A6.19) — needs API value.
6. Share on Product Details: enable (needs a deep link) or hide.
7. Quick-amount chips for wallet top-up: confirm ₹100 / ₹500 / ₹1000.
8. Popular searches source: server list or static?
9. ETA ("Delivery in 60 mins", "Get in 45 mins") is shown only where the server provides it; is there an ETA field per pincode/product?
10. Exact Pillo typeface unknown; Lexend chosen to match feel.
11. Logo PNG not provided to design; the wordmark in mockups is a placeholder set in Lexend.

---

## Coverage checklist

- A5 global: home/standard/logo app bars ✓, bottom nav (+guest) ✓, floating cart bar ✓, toasts (success/error/info/exit, with action) ✓, blocking loader policy ✓, button/inline/pagination loaders ✓, skeletons (home, grid, PD, orders, order details, wallet, articles via template) ✓, Login Required ✓, generic + destructive confirm ✓, reason dialog ✓, Edit Profile ✓, wallet top-up ✓, address form ✓, no internet ✓, offline banner ✓, payment status sheet ✓, Select Address ✓, All Coupons ✓, Filters ✓, Sort sheet ✓, full-screen error ✓, empty template ✓, maintenance ✓, force update ✓, splash retry ✓.
- A6.1–A6.27: every screen and listed state is on the canvas and in 8.5 ✓.
- A7 problems 1–16: 1 splash/maintenance/update ✓ · 2 offline banner ✓ · 3 error + Retry for Home/PD/Order Details ✓ · 4 loader policy ✓ · 5 Quick Order feedback ✓ · 6 payment-failed flow + wallet success ✓ · 7 Rx Remove All confirm + friendly label ✓ · 8 single toast ✓ · 9 search progress ✓ · 10 PD stepper, share, not-deliverable ✓ · 11 My Profile linked + full-page edit ✓ · 12 whole-number discount ✓ · 13 payment sheet used ✓ · 14 notification landing ✓ · 15 post-login return ✓ · 16 tokens, radii, type, 1.3× text, dark theme ✓.

**All inventory items covered.** The mockups follow the Pillo screenshots’ layout and component style, use the Lagoon palette (primary 76° away from Pillo’s violet; none of Pillo’s colours), avoid an Apollo-style look (no blue/orange, no dense grids or corporate headers), and contain no Pillo name, logo, photos or artwork.
