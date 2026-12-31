USE ecommerce_management;
SELECT COUNT(*) AS product_count, SUM(stock_quantity) AS total_stock, AVG(price) AS average_price, MIN(price) AS minimum_price, MAX(price) AS maximum_price FROM products;
SELECT category_id, COUNT(*) AS product_count, AVG(price) AS average_price FROM products GROUP BY category_id HAVING COUNT(*) >= 2;
SELECT p.product_name,c.category_name FROM products p INNER JOIN categories c ON p.category_id=c.category_id;
SELECT c.name,o.order_id FROM customers c LEFT JOIN orders o ON c.customer_id=o.customer_id ORDER BY c.customer_id,o.order_id;
-- Products priced above the catalog average.
SELECT product_name,price FROM products WHERE price > (SELECT AVG(price) FROM products) ORDER BY price DESC;
-- Customers who placed at least one completed order.
SELECT name FROM customers c WHERE EXISTS (SELECT 1 FROM orders o WHERE o.customer_id=c.customer_id AND o.status='Completed');
EXPLAIN SELECT * FROM orders WHERE order_date BETWEEN '2026-12-01' AND '2026-12-03';
SHOW INDEX FROM orders;
