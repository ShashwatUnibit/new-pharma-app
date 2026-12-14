The Home entry point and the Search screen's field. 52px, `radius-md`, 1.5px `primary` border (Pillo's outlined search), leading search icon.

On Home it is a button that opens Search; the hint rotates the bolded term every 2.5s ("Search for **Paracetamol**", "**Vitamin C**", "**Diapers**") as in the reference. On Search it is a live field (autofocus, clear ×). While the debounce waits, a 2px indeterminate `primary` bar runs along the field's bottom edge (fixes the silent 1.2s wait).
