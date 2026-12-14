Clarivance One is a quick-commerce pharmacy for India: fast, friendly and light, but calm and trustworthy enough for medicines. Its layout and interaction language follow the "meds in minutes" style of the Pillo reference (outlined search, tinted section bands, horizontal product cards with an in-place stepper, a bold-colour sticky CTA). Its colours are its own: **Lagoon teal** with a **Zest lime** accent and deep ink-teal banners.

## Principles

1. **One bold colour, one job.** `primary` marks the single thing to do next (CTA, cart bar, selected state). Everything else is `surface`, `on-surface` and tinted `primary-container` bands.
2. **Show speed.** Every place that can show an ETA does ("Delivery in 60 mins", the bolt `eta` badge). Actions respond in the same frame: optimistic updates, steppers, toasts with Undo.
3. **Legible for a parent on a mid-range phone.** 14px minimum for content, 12px only for meta, 48px targets, layouts tested at 1.3× text, never colour alone.
4. **Nothing spins forever.** Every load has a skeleton, every failure has a Retry, every empty list has a next step.
5. **Calm, not clinical.** Rounded (`radius-md` cards), airy (`space-6` between sections), friendly copy; no dense grids or heavy headers.

## Colour

- Page and cards: `surface`; grouped areas `surface-container-low`; inputs/chips `surface-container`.
- Text: `on-surface` for content; `on-surface-variant` for brand, pack size, dates, helper copy. Both pass AA on every surface in both themes.
- `primary` (Lagoon teal #00747C) fills: primary buttons, floating cart bar, steppers, selected chips/tabs, focus ring, links. Text on it: `on-primary`.
- `primary-container` is the tinted band (the reference's lavender role): quick-action tiles, category panel, info notes, selected radio cards, the "Deliver to" wallet chip.
- `secondary` (deep ink-teal) only for dark promo banners and hero cards, with `on-secondary` text and an `accent` CTA.
- `accent` (Zest lime) only as a fill under `on-accent` text: discount badges (`discount`), ETA pill, coupon stubs, banner CTA. Never use it for text on white.
- Semantic colours stay conventional: `success` green (savings, Delivered, FREE), `error` red (errors, destructive, Emergency), `warning` amber (pending), `info` blue (processing). `rx`/`rx-container` for the prescription tag.
- Status badges use the `status-<name>-bg`/`-fg` pairs and always carry an icon and a word.
- Dark theme swaps every token; build from tokens only, never hex.

Palette choice. Three options were explored for Home: **A Lagoon** (teal #00747C + lime #CBF26B, chosen), **B Raspberry** (#B0185E + mint #7FE0C6) and **C Pine & Marigold** (#1F6B52 + #FFC233). A was chosen: its primary sits 76° from the reference's violet (#6019EF, hue 260°) and far from the old corporate blue (#154C9F) and Apollo's blue/orange; teal reads clean and medical without feeling clinical; and it stays clear of both semantic colours (B sat 28° from error red, C sat 20° from success green).

Colours to avoid (the reference's): violet #6019EF, lavender #EFE8FD, neon cyan #00FFFF, navy #000032, yellow #F7E047.

## Typography

Lexend (OFL, variable 100–900; files in `fonts/`, bundle the same files in the app) — a wide, geometric, high-legibility sans matching the reference's friendly round feel. Use the type styles by role: `display-*` for big moments (balances, success), `headline-*` for page and section titles, `title-*` for cards and rows, `body-*` for reading, `label-*` for buttons, chips and badges, `price-*` for money (tabular figures). Sentence case everywhere except `label-s` eyebrows (uppercase). Never set content below 12px.

## Space, shape, depth

- 4px base grid: `space-1`…`space-10`. Screen sides `screen-padding` (16px); between Home blocks and checkout sections `section-gap` (24px); card padding `space-4` (compact `space-3`).
- Radius: `radius-xs` badges, `radius-sm` fields and thumbnails, `radius-md` cards and buttons, `radius-lg` banners and dialogs, `radius-xl` sheet tops, `radius-pill` chips, tabs and ETA.
- Cards are near-flat like the reference: 1px `outline-variant` border, `shadow-1` at most. Lift only what floats: `shadow-2` cart bar, raised back button and toast; `shadow-3` sticky bottom bars; `shadow-4` sheets and dialogs. Dark theme replaces shadows with hairlines.
- Borders: `border-hairline` cards; `border-control` (1.5px `outline`) fields and outlined buttons; focus `border-focus` 2px `focus-ring` with 2px offset on every focusable element.

## Screens follow the reference layouts 1:1

Every screen after login copies the layout, structure, proportions and interaction patterns of the Pillo reference. Only the colours (the Lagoon tokens) and the brand assets are Clarivance One's own. Build screens from the **Reference layouts** components:

- **Home**: `RefHomeHeader` (Hello {name} / address / "Delivery in ⚡60 Mins", cart + profile circles) → outlined search → "OR" → `UploadRxCard` → quick tiles (Quick Order, Track Order, Emergency) → server blocks: `OfferCard` (text strip), dark/brand banners (hero), `CategoryPanel` (Shop by Category), product rows as a 2-row horizontal grid of `RefProductCard` with the next column peeking, Video/Reviews/Articles → "Need a little help?" faded heading linking to Help.
- **Search**: field with a back arrow inside and a tinted strip under it ("Medicines delivered in ⚡60 mins"), "OR", `UploadRxCard` with an arrow; results are `RefProductCard` lists.
- **Category / Browse**: left rail of sub-categories (62 px tiles, selected = `primary` fill) with a `RefProductCard` list on the right; Filter/Sort chips on top.
- **Product Details**: raised square back button, tinted round wishlist/share buttons, a large image, the `primary` ETA pill "Get in 45 mins", title 22 w700, brand, pack line, `primary` price + `accent` "%" pill + struck MRP, trust row with dashed dividers, tinted "Substitute / Similar products available in 60 mins" bands, the "Product Overview ✦" accordion (Description, Packaging, Safety, Reviews, Manufactured by), a note, a faded "Found something incorrect? Let us know", and a `PillButton` footer (Add to Cart → wide stepper + cart button). On scroll the header collapses to back + name + price.
- **Cart / Checkout**: `CartBox` blocks, a savings strip, "Ordering for someone else?" (maps to Order For), BILL SUMMARY, the savings box and info notes, and a footer with the delivery-address row + full-width CTA showing the amount.
- **Address**: map-style header with "Use current location", underline fields with uppercase labels, a "Please add your full address" tinted note, "SAVE ADDRESS AS" chips, and "SAVE AND PROCEED".
- **Prescription**: `PrescriptionProcess` (Add Prescription tile, How it works, brand-colour upload sheet, "This takes a few seconds" checklist, Prescription Process timeline).
- **Feedback**: filled bottom `Toast` (success green, like the reference's "OTP sent successfully").

## Iconography and illustration

- Material Symbols **Rounded**, weight 400, outline by default, filled for selected nav and status icons. Sizes: `icon-s` 16, `icon-m` 20, `icon-l` 24, `icon-xl` 32.
- Illustrations: flat vector, 2–3 colours from the palette (`primary`, `accent`, `primary-container`, `secondary`), soft rounded shapes, no gradients, no outlines heavier than 2px, human figures simplified. Sit them on a 132px `primary-container` disc in empty states.
- Product imagery: real packshots on `surface-container-low`, contained, never cropped.
- No logo file was provided: set "Clarivance One" in Lexend 700 `primary` until the existing logo PNG is placed. Do not use the reference's name, mascot, photos or illustrations.

## Voice

Warm, short, direct; "you" for the user, "we" for Clarivance One. Verbs on buttons ("Add to Cart", "Place Order", "Retry"). Errors say what happened and what to do ("Couldn't update quantity. Check your connection and try again."). Numbers as people read them: "₹1,250", "2 items", "Arrives by 5:10 PM". No emoji in UI copy.

## Feedback

- **Toast** (bottom, above nav/sticky bar) for results of an action: added, removed (with Undo), copied, failed (with Retry).
- **Inline** for form validation and section-level loading (button spinners, stepper, coupon field).
- **Dialog** only for decisions: Login Required, destructive confirms, reason input.
- **Sheet** for picking: address, coupon, filter, sort, upload method, payment status.
- **Blocking loader** (`scrim` + spinner card with a line of text) only for payment, order placement and file upload. Everything else is optimistic or inline.

## Motion

Press 0.97 over `duration-tap`; Add → stepper morph `duration-fast`; toasts `duration-toast` with `ease-decelerate`; sheets/dialogs `duration-sheet`; pages shared-axis X `duration-page` with `ease-standard`; skeleton shimmer `duration-shimmer`. Respect reduce-motion (static skeletons, fades only). Light haptic on add-to-cart, stepper changes and successful order; medium on errors.
