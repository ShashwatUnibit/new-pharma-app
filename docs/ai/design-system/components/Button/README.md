Buttons for every action; one primary per screen region.

**Variants**: `primary` (filled `primary`, the single main action: Send OTP, Add to Cart, Place Order), `outlined` (secondary action beside a primary), `tonal` (`primary-container`, low-emphasis actions inside cards: Add Money, Upload), `text` (links: View All, Resend OTP, Skip), `destructive` (`error` fill, only inside a destructive confirm), `destructive-outlined` (Cancel Order, Logout trigger), `accent` (`accent` on `secondary` banners only).

**Sizes**: default 52px tall (`button-height`), `radius-md`, label-l; `.sm` 36px visual with a 48px hit area for in-card actions; `.block` fills width for sticky CTAs.

**States**: pressed scales to 0.97 over `duration-tap`; loading swaps the label for a spinner plus a present-participle label ("Placing…") and ignores taps; disabled uses `surface-container-highest` + `on-surface-variant` and still announces its reason via helper text or toast.

**Consumer provides**: label (sentence case, verb first), optional leading Material Symbol, `onPressed`, loading flag. Icon-only buttons use **IconButton** with a semantic label.
