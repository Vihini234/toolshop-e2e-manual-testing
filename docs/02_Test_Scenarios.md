# Test Scenarios & End-to-End Journeys

## High-level test scenarios
| Scenario ID | Scenario | Req | Linked test cases |
|---|---|---|---|
| TS-01 | Verify a new visitor can register and log in | REQ-01, REQ-02 | TC-REG-001…010, TC-AUTH-001…010 |
| TS-02 | Verify users can find products by browsing, searching, filtering and sorting | REQ-03…05 | TC-PRD-*, TC-SRCH-*, TC-FLT-* |
| TS-03 | Verify cart operations and total calculations | REQ-06 | TC-CART-* |
| TS-04 | Verify checkout with every payment method creates a correct invoice | REQ-07 | TC-CHK-* |
| TS-05 | Verify account self-service (profile, password, favourites, invoices) | REQ-08 | TC-ACC-* |
| TS-06 | Verify the contact flow from customer to admin | REQ-09, REQ-11 | TC-CON-*, TC-ADMO-005 |
| TS-07 | Verify admin catalogue management is reflected on the storefront | REQ-10 | TC-ADMC-* |
| TS-08 | Verify admin order and user management | REQ-11 | TC-ADMO-* |
| TS-09 | Verify the UI in every supported language | REQ-12 | TC-L10N-* |
| TS-10 | Verify the API matches its documentation and the UI | REQ-13, REQ-14 | TC-API-*, TC-DATA-* |
| TS-11 | Verify accessibility, usability, compatibility and basic security | REQ-15 | TC-NFR-*, security cases |

## End-to-end journeys
Run these after module testing. Each journey crosses several modules and roles, and is where integration defects usually show up.

### E2E-01 · New customer's first purchase
1. Register a new account (TC-REG-001).
2. Log in (TC-AUTH-001).
3. Search for "hammer", then filter by brand and sort by Price (Low–High).
4. Add 2 different products to the cart, then change one quantity to 3.
5. Check out with a Credit Card.
6. Open My invoices and confirm that items, quantities and the total match the cart (TC-CHK-011).
7. Log in as admin, find the order, and set its status to *Shipped*.
8. Log back in as the customer and confirm the new status is visible.

**Pass when:** every step works and the data matches at every point: cart → invoice → admin order → customer view.

### E2E-02 · Admin product launch → customer purchase
1. As admin, create brand `QA Brand <date>` and product `QA Test Hammer <date>` with price 12.50 and stock 10.
2. As a guest, find the product through search and through the brand filter.
3. Log in as a customer, buy 2 units, and pay by Bank Transfer.
4. As admin, check the order. Check the stock change if stock is shown.
5. Change the price to 15.99, then confirm the storefront shows the new price and the existing invoice still shows 12.50.
6. Clean up by deleting the QA product and brand.

### E2E-03 · UI ↔ API consistency
1. In Postman, log in through the API and save the token.
2. Create a cart through the API, add a product, and create an invoice.
3. Log in to the UI as the same user and confirm the invoice appears with identical data.
4. Place an order in the UI, then call `GET /invoices` and confirm it appears there.

### E2E-04 · Customer support loop
1. As a logged-in customer, send a contact message with a unique subject.
2. As admin, open the message, reply, and change its status.
3. As the customer, open My messages and confirm the reply is there.

### E2E-05 · Access control journey
1. As a customer, try to open admin URLs and invoices that belong to other users.
2. With a customer token, call admin-only API endpoints.
3. Log out, then try to use Back and deep links into account pages.

**Pass when:** every attempt is denied and nothing leaks.

## Smoke suite (run first on every build, about 10 minutes)
TC-PRD-001 · TC-AUTH-001 · TC-SRCH-001 · TC-CART-001 · TC-CHK-001 · TC-AUTH-002 · TC-API-001 · TC-API-006
