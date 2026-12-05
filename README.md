# 🧰 Toolshop: End-to-End Manual Testing Project

End-to-end **manual QA** of a full e-commerce application (storefront, admin back office and REST API). The project covers the whole testing process: test planning, test design, execution, defect reporting, traceability and test reporting.

**Application under test:** [Practice Software Testing – Toolshop](https://practicesoftwaretesting.com), a public QA practice platform with a web UI, an admin panel, a documented REST API ([Swagger](https://api.practicesoftwaretesting.com/api/documentation)) and a deliberately buggy build ([with-bugs](https://with-bugs.practicesoftwaretesting.com)) for defect hunting.

---

## 📊 At a glance
| | |
|---|---|
| Requirements covered | **15** (REQ-01 to REQ-15), all traced in the RTM |
| Test cases | **126** scripted cases across 15 modules |
| End-to-end journeys | 5 cross-module, multi-role journeys |
| Exploratory sessions | 8 time-boxed charters |
| Test types | Functional · Negative · Boundary · E2E · API · Data/SQL · Usability · Accessibility · Cross-browser/Responsive · Basic Security · Smoke · Regression |
| Techniques | Equivalence partitioning · Boundary value analysis · Decision tables · State transition · Use cases · Error guessing · Heuristic evaluation |
| Tools | Excel · Postman · Swagger UI · Chrome DevTools · Lighthouse / axe · MySQL (optional, local) · Git/GitHub |

## 🧪 Coverage by module
| Module | Req | Test cases | Highlights |
|---|---|---|---|
| Registration | REQ-01 | 10 | Password rule decision table, email partitions, DOB boundaries |
| Authentication | REQ-02 | 10 | Admin vs customer roles, session, no user enumeration |
| Product Catalogue | REQ-03 | 9 | Grid ↔ detail data consistency, pagination, rentals |
| Search | REQ-04 | 7 | Case, partial, empty, XSS/SQL-style input |
| Filter & Sort | REQ-05 | 11 | Sort across pagination, combined filters, price boundaries |
| Shopping Cart | REQ-06 | 9 | Quantity BVA, total arithmetic, cart state after login |
| Checkout & Payment | REQ-07 | 12 | All 5 payment methods, double-submit, invoice = cart |
| My Account | REQ-08 | 7 | Password change, favourites, IDOR on invoices |
| Contact Form | REQ-09 | 5 | Attachments, length boundaries, customer → admin flow |
| Admin – Catalogue | REQ-10 | 8 | CRUD reflected on the storefront, role access control |
| Admin – Orders & Users | REQ-11 | 6 | Order status lifecycle, replying to messages |
| Localisation | REQ-12 | 3 | Language switch, layout with long translations |
| REST API | REQ-13 | 13 | Auth, CRUD, request chaining, 401/403/404/422 cases |
| Data Integrity | REQ-14 | 5 | UI ↔ API ↔ DB checks, optional SQL checks |
| Non-Functional | REQ-15 | 11 | Cross-browser, responsive, WCAG, heuristics, Lighthouse, XSS |

## 📁 Repository structure
```
toolshop-e2e-manual-testing/
├── README.md
├── docs/
│   ├── 01_Test_Plan.md                  # scope, approach, cycles, entry/exit, risks
│   ├── 02_Test_Scenarios.md             # scenarios, 5 E2E journeys, smoke suite
│   ├── 03_Exploratory_Testing_Charters.md
│   ├── 04_Usability_Accessibility_Checklist.md
│   └── 05_Test_Summary_Report.md        # complete after execution
├── test-cases/
│   ├── Toolshop_E2E_Test_Cases.xlsx     # master workbook (see below)
│   └── csv/                             # GitHub-readable exports
│       ├── test_cases.csv
│       ├── requirements_traceability.csv
│       └── defect_log.csv
├── api-testing/
│   ├── README.md                        # Postman/Swagger manual API guide
│   └── sql_checks.sql                   # optional DB validation queries
├── bug-reports/
│   └── BUG_REPORT_TEMPLATE.md           # one file per bug: BUG-001.md ...
└── evidence/
    ├── screenshots/
    └── api/
```

### Workbook sheets
| Sheet | Purpose |
|---|---|
| Read Me | Environments, credentials, how to fill in the workbook |
| Summary | Live dashboard by module, type and priority. Pass rate and progress are calculated by formulas. |
| RTM | Requirements traceability. Coverage status updates automatically (NOT STARTED / IN PROGRESS / FAILING / VERIFIED). |
| Test Cases | 126 cases with steps, data, expected results, and dropdowns for Status, Build and Browser |
| Defect Log | Bug tracker with Severity, Priority and Status dropdowns |
| Exploratory Sessions | Session-based test management log |

## 🔁 Test process
```
Plan → Design (techniques) → Review → Smoke → Cycle 1 (Main) → Cycle 2 (With-bugs + exploratory)
     → Defect reporting → Retest / Regression → Test Summary Report
```

## 🐞 Defects
Defects are logged in the workbook **Defect Log** and as individual reports in [`bug-reports/`](bug-reports/). Each report includes steps to reproduce, expected and actual results, environment, severity and priority, and evidence.

<!-- After execution, replace this with your real numbers, e.g.:
| Severity | Count |
|---|---|
| Critical | x |
| Major | x |
| Minor | x |
| Trivial | x |
-->

## 📈 Results
See [`docs/05_Test_Summary_Report.md`](docs/05_Test_Summary_Report.md).
_Status: test design complete · execution in progress_

## 🔗 Related projects
- [CareerConnect – Playwright Automation](https://github.com/Vihini234/CareerConnect-Playwright-Automation)
- [ReleaseRadar – QA Intelligence Platform](https://github.com/Vihini234/ReleaseRadar-QA-Intelligence-Platform)
- [selenium-azure-quality](https://github.com/Vihini234/selenium-azure-quality)

High-value manual cases from this project (the smoke suite plus the Critical cases) are good candidates for future Playwright automation.

---
**Author:** V.W. Ranasingha · [GitHub](https://github.com/Vihini234)

> Toolshop is a third-party public practice application built for testing education. This project is for learning and portfolio purposes only. All test data is fictitious.
