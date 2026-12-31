USE ecommerce_management;
-- COMMIT: persist a stock change, then restore baseline in a second transaction.
SELECT stock_quantity AS before_commit FROM products WHERE product_id=1;
START TRANSACTION;
UPDATE products SET stock_quantity=stock_quantity+5 WHERE product_id=1;
COMMIT;
SELECT stock_quantity AS after_commit FROM products WHERE product_id=1;
START TRANSACTION;
UPDATE products SET stock_quantity=stock_quantity-5 WHERE product_id=1;
COMMIT;
-- ROLLBACK: undo an uncommitted stock change.
START TRANSACTION;
UPDATE products SET stock_quantity=stock_quantity+10 WHERE product_id=1;
SELECT stock_quantity AS during_transaction FROM products WHERE product_id=1;
ROLLBACK;
SELECT stock_quantity AS after_rollback FROM products WHERE product_id=1;
