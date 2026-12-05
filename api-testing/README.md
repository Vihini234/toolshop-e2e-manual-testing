# Manual API Testing Guide (Postman / Swagger)

**Base URL:** `https://api.practicesoftwaretesting.com`
**Docs:** `https://api.practicesoftwaretesting.com/api/documentation`

> Check every endpoint path and request body in Swagger before you run anything. The API can change between versions, and the docs are the source of truth.

## Setup in Postman
1. Create an environment named `toolshop` with these variables:
   - `baseUrl` = `https://api.practicesoftwaretesting.com`
   - `token`, `cartId`, `productId`, `invoiceId`, all left empty for now
2. Send `POST {{baseUrl}}/users/login` with this body:
   ```json
   { "email": "customer@practicesoftwaretesting.com", "password": "welcome01" }
   ```
   Copy `access_token` into `token`.
3. On authenticated requests, open the **Authorization** tab, choose **Bearer Token**, and enter `{{token}}`.

## What to check on every request
| Check | Example |
|---|---|
| Status code | 200 / 201 / 401 / 403 / 404 / 422 |
| Response body | Required fields present, correct data types, values match the UI |
| Schema | Matches the Swagger model |
| Error handling | Clear error message, no stack traces or SQL in the response |
| Auth | Protected endpoints reject missing or invalid tokens |
| Response time | Record it, and flag anything unusually slow |
| Headers | `Content-Type: application/json` |

## Request chaining flow (TC-API-010 / TC-API-011)
`login → token` → `POST /carts → cartId` → add product to cart → `GET cart` → `POST /invoices` → `GET /invoices` → check the invoice in the UI

## Evidence
Save interesting responses to `evidence/api/` as `TC-API-XXX_<short>.json`. Use a screenshot of Postman or Swagger when that is clearer.

## Optional next step
Once the manual cases are done, export the Postman collection to `api-testing/` and add test scripts so it runs with Newman in GitHub Actions. This is the same setup as your RESTful Booker project.
