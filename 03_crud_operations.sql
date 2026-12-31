USE ecommerce_management;
-- Read, filter, sort, pattern matching and pagination.
SELECT * FROM customers;
SELECT * FROM products WHERE price BETWEEN 500 AND 1000 ORDER BY price DESC, product_id;
SELECT * FROM products WHERE product_name LIKE '%Book%';
SELECT * FROM orders WHERE status IN ('Pending','Completed') ORDER BY order_date DESC LIMIT 5;
-- Demonstrate create, update and delete without changing the baseline.
START TRANSACTION;
INSERT INTO customers(customer_id,name,email,city) VALUES (9001,'CRUD Demo','crud@example.com','Pune');
SELECT * FROM customers WHERE customer_id=9001;
UPDATE customers SET city='Delhi' WHERE customer_id=9001;
SELECT * FROM customers WHERE customer_id=9001;
DELETE FROM customers WHERE customer_id=9001;
SELECT COUNT(*) AS remaining_demo_rows FROM customers WHERE customer_id=9001;
ROLLBACK;
