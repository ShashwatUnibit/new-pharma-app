The product unit used in rows, grids and search. Two sizes: **row** (300px wide, image left — the reference's horizontal card) and **grid** (2 columns, 8px gutter).

Anatomy: image on `surface-container-low` (`radius-sm`), brand (default "Clarivance One+"), name (2 lines, title-s), usage/pack line, Rx badge when needed, price block, discount badge, wishlist heart (guest → Login Required), action.

Action states: **Add to Cart** → after the first tap morphs in place into a **quantity stepper** (`duration-fast`) with an optimistic count (reference pattern) — the stepper replaces "Go to Cart" on cards; the floating cart bar is the path to the cart. **Out of Stock**: image at 45% opacity, neutral badge, disabled button (tap → toast "This item is out of stock."). Tap anywhere else → Product Details.
