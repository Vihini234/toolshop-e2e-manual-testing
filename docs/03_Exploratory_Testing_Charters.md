# Exploratory Testing: Session-Based Charters

Each session is **time-boxed to 45–60 minutes**. Log every session in the *Exploratory Sessions* sheet of the workbook.

**Charter format:** *Explore* <target> *with* <resources/techniques> *to discover* <information>.

| ID | Charter | Build | Heuristics / ideas |
|---|---|---|---|
| EXP-01 | Explore **checkout** with every payment method, using boundary and invalid data, to discover validation and calculation defects | With-bugs | Boundaries, empty or long values, Back/Refresh mid-flow, double submit |
| EXP-02 | Explore the **cart** with rapid add, remove and quantity changes across two tabs to discover state and total errors | With-bugs | Two tabs open at once, decimal prices, qty 0/1/99/999 |
| EXP-03 | Explore **search, filters and sort** in combination to discover wrong or inconsistent results | Both | Sort with pagination, filter then search, reset behaviour |
| EXP-04 | Explore **registration and profile forms** with unusual input to discover validation gaps | With-bugs | Unicode and Sinhala text (e.g. සිංහල), emoji, spaces, 255+ characters, script tags |
| EXP-05 | Explore **admin catalogue CRUD** and its effect on the storefront to discover sync and permission issues | Main | Create, Read, Update, Delete; in-use deletion; customer role |
| EXP-06 | Explore the **API alongside the UI** in the DevTools Network tab to discover UI/API mismatches | Both | Compare JSON values with what the UI shows; status codes; hidden fields |
| EXP-07 | Explore the app on a **375px mobile viewport** to discover layout and usability problems | Main | Touch target size, overflow, menus, forms with the on-screen keyboard |
| EXP-08 | Compare **Main and With-bugs side by side** on the same flows to discover planted defects | Both | Same data and steps in two windows; diff the results |

## Session notes template
```
Session: EXP-0X        Tester: V.W. Ranasingha     Date:        Build:
Duration: __ min       % on-charter: __%   % bug investigation: __%   % setup: __%

TEST NOTES
- what I tried / what I observed

BUGS
- BUG-0XX – short title

ISSUES / QUESTIONS
- things that are unclear, risks, ideas for new test cases

NEW TEST CASES TO ADD
- ...
```

## Useful heuristics
- **SFDIPOT** (Structure, Function, Data, Interfaces, Platform, Operations, Time)
- **CRUD** for every entity (product, brand, category, user, invoice, message)
- **Goldilocks** inputs: too small, too big, just right
- **Interrupt** a flow: refresh, Back, close the tab, let the session expire
- **Follow the data**: enter a value once, then check every place it appears
