SHOW DATABASES;
USE ecommerce_management;
-- 1. Customer order history (all order statuses).
SELECT c.customer_id,c.name,o.order_id,o.order_date,o.status,SUM(i.quantity*i.unit_price) AS order_total FROM customers c JOIN orders o ON c.customer_id=o.customer_id JOIN order_items i ON o.order_id=i.order_id GROUP BY c.customer_id,c.name,o.order_id,o.order_date,o.status ORDER BY c.customer_id,o.order_date;
-- 2. Product-wise sales: completed and paid orders only.
SELECT p.product_id,p.product_name,SUM(i.quantity) AS units_sold,SUM(i.quantity*i.unit_price) AS sales FROM products p JOIN order_items i ON p.product_id=i.product_id JOIN orders o ON i.order_id=o.order_id JOIN payments pay ON pay.order_id=o.order_id WHERE o.status='Completed' AND pay.status='Paid' GROUP BY p.product_id,p.product_name ORDER BY sales DESC,p.product_id;
-- 3. Total collected revenue: one payment per order prevents duplication.
SELECT COALESCE(SUM(pay.amount),0) AS total_revenue FROM payments pay JOIN orders o ON pay.order_id=o.order_id WHERE pay.status='Paid' AND o.status='Completed';
-- 4. Category-wise sales.
SELECT c.category_name,SUM(i.quantity) AS units_sold,SUM(i.quantity*i.unit_price) AS sales FROM categories c JOIN products p ON c.category_id=p.category_id JOIN order_items i ON p.product_id=i.product_id JOIN orders o ON i.order_id=o.order_id JOIN payments pay ON pay.order_id=o.order_id WHERE o.status='Completed' AND pay.status='Paid' GROUP BY c.category_id,c.category_name ORDER BY sales DESC;
-- 5. Top three products by units sold.
SELECT p.product_name,SUM(i.quantity) AS units_sold FROM products p JOIN order_items i ON p.product_id=i.product_id JOIN orders o ON i.order_id=o.order_id JOIN payments pay ON pay.order_id=o.order_id WHERE o.status='Completed' AND pay.status='Paid' GROUP BY p.product_id,p.product_name ORDER BY units_sold DESC,p.product_id LIMIT 3;
-- 6. Customers with no orders.
SELECT c.customer_id,c.name FROM customers c LEFT JOIN orders o ON c.customer_id=o.customer_id WHERE o.order_id IS NULL;
-- 7. All orders, including orders without payment records.
SELECT o.order_id,c.name,o.status AS order_status,pay.amount,pay.method,COALESCE(pay.status,'No payment record') AS payment_status FROM orders o JOIN customers c ON o.customer_id=c.customer_id LEFT JOIN payments pay ON o.order_id=pay.order_id ORDER BY o.order_id;
