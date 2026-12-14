Icon-only actions in app bars and cards; always 48×48 (`touch-min`) and always with a semantic label (e.g. "Cart, 3 items").

Variants: plain (app bars), `raised` (white square with `shadow-2`, floating back button over product media, as in the reference), `tinted` (`primary-container` circle for search/share on Product Details). Count badge (`co-count`) uses `error` with a 2px `surface` ring; hide at 0, show "99+" above 99. Wishlist heart: outline `on-surface-variant` → filled `error`; animate scale 1→1.2→1 over `duration-fast`.
