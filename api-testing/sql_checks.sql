-- =====================================================================
-- Toolshop – SQL data validation checks (OPTIONAL, local Docker only)
-- Run the open-source Toolshop locally with docker-compose, then
-- connect to its MySQL database.
-- Table and column names below are the likely names. Run SHOW TABLES;
-- and DESCRIBE <table>; first, then adjust the names to match.
-- Linked test cases: TC-DATA-002, TC-DATA-003, TC-DATA-004
-- =====================================================================

SHOW TABLES;

-- 1. Products whose brand does not exist (orphans) → expect 0 rows
SELECT p.id, p.name, p.brand_id
FROM products p
LEFT JOIN brands b ON b.id = p.brand_id
WHERE b.id IS NULL;

-- 2. Products whose category does not exist → expect 0 rows
SELECT p.id, p.name, p.category_id
FROM products p
LEFT JOIN categories c ON c.id = p.category_id
WHERE c.id IS NULL;

-- 3. Invoice lines without a parent invoice → expect 0 rows
SELECT il.id, il.invoice_id
FROM invoice_items il
LEFT JOIN invoices i ON i.id = il.invoice_id
WHERE i.id IS NULL;

-- 4. Invoice total does not equal the sum of its lines → expect 0 rows
SELECT i.id, i.invoice_number, i.total,
       ROUND(SUM(il.quantity * il.unit_price), 2) AS calculated_total
FROM invoices i
JOIN invoice_items il ON il.invoice_id = i.id
GROUP BY i.id, i.invoice_number, i.total
HAVING ROUND(i.total, 2) <> ROUND(SUM(il.quantity * il.unit_price), 2);

-- 5. Products with invalid price or stock → expect 0 rows
SELECT id, name, price, stock
FROM products
WHERE price IS NULL OR price < 0 OR stock < 0;

-- 6. Users with missing mandatory fields → expect 0 rows
SELECT id, email, first_name, last_name
FROM users
WHERE email IS NULL OR email = '' OR first_name IS NULL OR last_name IS NULL;

-- 7. Duplicate user emails → expect 0 rows
SELECT email, COUNT(*) AS cnt
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

-- 8. Passwords stored in plain text → expect 0 rows
--    (bcrypt hashes start with $2y$ or $2a$ and are 60 characters long)
SELECT id, email
FROM users
WHERE password NOT LIKE '$2%' OR LENGTH(password) < 60;

-- 9. The user registered in TC-REG-001 → compare every field with the UI
SELECT * FROM users WHERE email = 'vihini.qa+REPLACE@example.com';
