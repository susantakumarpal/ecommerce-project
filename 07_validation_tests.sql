USE ecommerce_management;
SHOW TABLES;
DESCRIBE customers;
DESCRIBE categories;
DESCRIBE products;
DESCRIBE orders;
DESCRIBE order_items;
DESCRIBE payments;
SELECT 'customers' AS table_name,COUNT(*) AS row_count FROM customers UNION ALL SELECT 'categories',COUNT(*) FROM categories UNION ALL SELECT 'products',COUNT(*) FROM products UNION ALL SELECT 'orders',COUNT(*) FROM orders UNION ALL SELECT 'order_items',COUNT(*) FROM order_items UNION ALL SELECT 'payments',COUNT(*) FROM payments;
-- Expected zero rows: payments not matching order totals.
SELECT pay.order_id,pay.amount,SUM(i.quantity*i.unit_price) AS item_total FROM payments pay JOIN order_items i ON pay.order_id=i.order_id GROUP BY pay.order_id,pay.amount HAVING pay.amount <> SUM(i.quantity*i.unit_price);
-- Expected zero: orphan order items.
SELECT COUNT(*) AS orphan_items FROM order_items i LEFT JOIN orders o ON i.order_id=o.order_id LEFT JOIN products p ON i.product_id=p.product_id WHERE o.order_id IS NULL OR p.product_id IS NULL;
-- Negative tests: run each separately after uncommenting; each must fail.
-- INSERT INTO customers(name,email,city) VALUES ('Duplicate','aarav@example.com','Pune');
-- INSERT INTO orders(customer_id,order_date,status) VALUES (99999,'2026-12-08','Pending');
-- UPDATE products SET stock_quantity=-1 WHERE product_id=1;
-- INSERT INTO order_items(order_id,product_id,quantity,unit_price) VALUES (7,1,0,1200);
