# Test Plan: Toolshop End-to-End Manual Testing

| Item | Detail |
|---|---|
| Document ID | TP-TOOLSHOP-01 |
| Version | 1.0 |
| Author | V.W. Ranasingha |
| Application under test | Practice Software Testing – Toolshop (web UI + REST API) |
| Standard followed | Structure based on IEEE 829 / ISO/IEC/IEEE 29119-3 |

---

## 1. Introduction
This plan describes how I test the **Toolshop** e-commerce application from start to finish using manual testing. Toolshop is a public practice application for QA engineers. It has a customer storefront, an admin back office and a documented REST API, so it supports UI, API, data, usability, accessibility and basic security testing on one system.

## 2. Objectives
1. Check that core customer journeys work: register → log in → browse → search/filter → cart → checkout → invoice.
2. Check that admin functions work and that admin changes appear correctly on the storefront.
3. Check that the REST API matches its Swagger documentation and agrees with what the UI shows.
4. Find, report and track defects with the correct severity and priority, using the **With-bugs** build to practise defect hunting.
5. Measure coverage through a Requirements Traceability Matrix (RTM) and report results in a Test Summary Report.

## 3. Test Items & Environments

| Environment | URL | Purpose |
|---|---|---|
| Main build | https://practicesoftwaretesting.com | Functional verification (Cycle 1) and regression |
| With-bugs build | https://with-bugs.practicesoftwaretesting.com | Defect hunting (Cycle 2) |
| API + Swagger | https://api.practicesoftwaretesting.com/api/documentation | API testing |
| Local Docker (optional) | Toolshop open-source repo with docker-compose (MySQL) | SQL data validation |

**Browsers / devices:** Chrome (primary), Edge, Firefox; mobile 375px and tablet 768px through Chrome DevTools device mode.
**Tools:** Excel test case workbook, Postman, Swagger UI, Chrome DevTools, Lighthouse / axe DevTools, Snipping Tool or ShareX for evidence, Git/GitHub. Bugs are tracked in the Defect Log sheet, with one Markdown report per bug in `bug-reports/`.

**Test accounts (public demo data):**
- Admin: `admin@practicesoftwaretesting.com` / `welcome01`
- Customers: `customer@practicesoftwaretesting.com`, `customer2@practicesoftwaretesting.com` / `welcome01`
- For tests that change data (password change, profile edits, XSS payloads), **register your own throwaway accounts**. Never change the shared demo users.

## 4. Scope

### In scope
| # | Feature | Req ID |
|---|---|---|
| 1 | User registration | REQ-01 |
| 2 | Login, logout, forgot password, session | REQ-02 |
| 3 | Product catalogue, categories, rentals, product details | REQ-03 |
| 4 | Search | REQ-04 |
| 5 | Filters (category, brand, price) and sorting | REQ-05 |
| 6 | Shopping cart | REQ-06 |
| 7 | Checkout and all payment methods | REQ-07 |
| 8 | My account: profile, password, favourites, invoices, messages | REQ-08 |
| 9 | Contact form | REQ-09 |
| 10 | Admin: products, brands, categories | REQ-10 |
| 11 | Admin: orders, users, messages, reports | REQ-11 |
| 12 | Localisation (language switch) | REQ-12 |
| 13 | REST API | REQ-13 |
| 14 | Data integrity (UI ↔ API ↔ DB) | REQ-14 |
| 15 | Non-functional: usability, accessibility, cross-browser/responsive, basic security, basic performance | REQ-15 |

### Out of scope
- Load, stress and full performance testing (only Lighthouse observations are made).
- Penetration testing beyond basic OWASP-style checks (XSS, IDOR, access control, input handling).
- Real payment gateway processing. Payments in Toolshop are simulated.
- Email delivery (for example, password reset emails).
- Native mobile apps.

## 5. Test Approach

| Level / Type | How |
|---|---|
| Smoke testing | 10-minute pass on the critical path before each cycle. If it fails, the cycle stops. |
| Functional testing | 131 scripted test cases in `test-cases/Toolshop_E2E_Test_Cases.xlsx` |
| Negative and boundary testing | Equivalence partitioning, boundary value analysis, decision tables |
| End-to-end testing | Complete journeys across UI, admin and API (see `02_Test_Scenarios.md`) |
| Exploratory testing | 8 time-boxed charters (session-based test management) |
| API testing | Manual requests in Postman and Swagger: status codes, schema, auth, request chaining |
| Data validation | UI vs API comparison; optional SQL checks on a local Docker database |
| Usability | Nielsen's 10 heuristics review |
| Accessibility | Keyboard-only use, axe/Lighthouse scan, zoom to 200%, contrast (WCAG 2.1 AA) |
| Compatibility | Chrome, Edge, Firefox, plus mobile and tablet viewports |
| Security (basic) | XSS, IDOR, role-based access, session handling, error message leakage |
| Regression | Re-run Critical and High cases, plus tests linked to fixed or retested defects |

**Test design techniques used:** equivalence partitioning, boundary value analysis, decision tables, state transition, use-case testing, error guessing, checklist-based testing and heuristic evaluation.

## 6. Test Cycles & Schedule

| Cycle | Build | Content | Duration (suggested) |
|---|---|---|---|
| 0 – Preparation | – | Explore the app, write requirements and test cases, prepare data | 2 days |
| 1 – Functional | Main | Smoke test, then all 131 test cases | 3 days |
| 2 – Defect hunting | With-bugs | Smoke test, Critical and High cases, all 8 exploratory charters | 2 days |
| 3 – Regression | Main | Critical and High cases, plus cases linked to defects | 1 day |
| Reporting | – | Test Summary Report, README update | 0.5 day |

## 7. Entry & Exit Criteria
**Entry:** the application and Swagger docs are reachable, test cases are reviewed, test accounts work, and the smoke test passes.

**Exit:**
- 100% of Critical and High test cases have been executed.
- At least 95% of all test cases have been executed.
- No open Critical defects. Every open Major defect is documented with a workaround or risk note.
- The RTM shows no requirement marked **NOT COVERED**.
- The Test Summary Report is complete.

**Suspension:** testing stops if the environment is down or the smoke test fails on the login, cart or checkout path. It resumes once the smoke test passes again.

## 8. Defect Management
Lifecycle: **Open → In Progress → Fixed → Retest → Closed**. A defect can also be marked Rejected or Deferred.

| Severity | Meaning | Example |
|---|---|---|
| Critical | Crash, data loss, security breach, core flow blocked | Customer can open admin pages |
| Major | A main feature gives the wrong result | Cart total calculated incorrectly |
| Minor | Feature works, with a workaround or small impact | Sort ignored on page 2 |
| Trivial | Cosmetic issue | Typo, misaligned icon |

Priority runs from P1 (fix immediately) to P4 (fix when convenient). Each defect must include steps, expected and actual results, environment, and evidence (a screenshot, video or HAR file). The template is in `bug-reports/BUG_REPORT_TEMPLATE.md`.

## 9. Deliverables
Test Plan · Test Scenarios · Test Case workbook and CSV exports · RTM · Exploratory session notes · Defect Log and bug reports · Evidence (screenshots and API responses) · Test Summary Report

## 10. Risks & Assumptions

| Risk / Assumption | Mitigation |
|---|---|
| No official requirements spec is published | Requirements are inferred from the live app and Swagger docs. This is recorded in the RTM. |
| Shared demo data is reset or changed by other testers | Use unique test data such as `QA-<date>`, register your own accounts, and re-check data before each test |
| The app may change (new versions) | Record the date of execution. Update test cases if the UI changes. |
| Planted bugs appear only in the With-bugs build | Record the build for every result and defect |
| Single tester, so no independent review | Self-review checklist, peer review on GitHub if possible |

## 11. Approval
| Role | Name | Date |
|---|---|---|
| QA (author) | V.W. Ranasingha | |
| Reviewer | | |
