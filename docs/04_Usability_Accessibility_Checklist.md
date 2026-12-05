# Usability, Accessibility & Compatibility Checklist

## A. Usability: Nielsen's 10 heuristics
Rate each finding 0–4 (0 = not a problem, 1 = cosmetic, 2 = minor, 3 = major, 4 = catastrophe).

| # | Heuristic | What to check in Toolshop | Finding | Rating |
|---|---|---|---|---|
| 1 | Visibility of system status | Add-to-cart feedback, loading states, checkout step indicator | | |
| 2 | Match with the real world | Labels, currency, date formats, payment wording | | |
| 3 | User control and freedom | Undo or remove from cart, Back in checkout, cancel actions | | |
| 4 | Consistency and standards | Button styles, wording across pages, icon meaning | | |
| 5 | Error prevention | Disabled buttons, confirmations before delete, input masks | | |
| 6 | Recognition rather than recall | Filters and search term stay visible, breadcrumbs | | |
| 7 | Flexibility and efficiency | Search, sorting, keyboard use, saved favourites | | |
| 8 | Aesthetic and minimalist design | Clutter, visual hierarchy on product and checkout pages | | |
| 9 | Help users recover from errors | Clear, specific, polite error messages next to the field | | |
| 10 | Help and documentation | Contact page, field hints such as the password rules | | |

## B. Accessibility (WCAG 2.1 AA, manual + tools)
| Check | How | Result |
|---|---|---|
| Keyboard only | Tab through login, search, add to cart and checkout | |
| Visible focus | Can you always see which element has focus? | |
| No keyboard trap | Can you Tab out of every component and dialog? | |
| Form labels | Every input has a label, or an aria-label that screen readers announce | |
| Image alt text | Product images have meaningful alt text | |
| Colour contrast | axe DevTools or Lighthouse shows no contrast failures | |
| Zoom to 200% | No loss of content or function | |
| Error identification | Errors are described in text, not by colour alone | |
| Page language and title | `lang` attribute is set, and each page has a unique `<title>` | |
| Lighthouse Accessibility score | Record the score for Home, Product and Checkout pages | |

## C. Compatibility matrix
| Flow | Chrome | Edge | Firefox | Mobile 375px | Tablet 768px |
|---|---|---|---|---|---|
| Home + product grid | | | | | |
| Search / filter / sort | | | | | |
| Login / register | | | | | |
| Cart | | | | | |
| Checkout | | | | | |
| Admin dashboard | | | | | |

Fill each cell with ✅ / ❌ / ⚠️, and add the bug ID where relevant. Record the browser version, e.g. Chrome 131.
