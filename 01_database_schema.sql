-- MySQL 8.0.16+; use a fresh database. No destructive reset.
CREATE DATABASE ecommerce_management CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ecommerce_management;
CREATE TABLE customers (
 customer_id INT PRIMARY KEY AUTO_INCREMENT, name VARCHAR(100) NOT NULL,
 email VARCHAR(150) NOT NULL UNIQUE, phone VARCHAR(20), city VARCHAR(80) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE categories (
 category_id INT PRIMARY KEY AUTO_INCREMENT, category_name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;
CREATE TABLE products (
 product_id INT PRIMARY KEY AUTO_INCREMENT, category_id INT NOT NULL,
 product_name VARCHAR(120) NOT NULL, price DECIMAL(10,2) NOT NULL CHECK(price >= 0),
 stock_quantity INT NOT NULL CHECK(stock_quantity >= 0),
 FOREIGN KEY(category_id) REFERENCES categories(category_id)
) ENGINE=InnoDB;
CREATE TABLE orders (
 order_id INT PRIMARY KEY AUTO_INCREMENT, customer_id INT NOT NULL,
 order_date DATE NOT NULL, status VARCHAR(20) NOT NULL CHECK(status IN ('Pending','Completed','Cancelled')),
 FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;
CREATE TABLE order_items (
 order_item_id INT PRIMARY KEY AUTO_INCREMENT, order_id INT NOT NULL, product_id INT NOT NULL,
 quantity INT NOT NULL CHECK(quantity > 0), unit_price DECIMAL(10,2) NOT NULL CHECK(unit_price >= 0),
 UNIQUE(order_id, product_id), FOREIGN KEY(order_id) REFERENCES orders(order_id),
 FOREIGN KEY(product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;
CREATE TABLE payments (
 payment_id INT PRIMARY KEY AUTO_INCREMENT, order_id INT NOT NULL UNIQUE,
 amount DECIMAL(12,2) NOT NULL CHECK(amount >= 0), payment_date DATE,
 method VARCHAR(20) NOT NULL CHECK(method IN ('Card','UPI','Cash')),
 status VARCHAR(20) NOT NULL CHECK(status IN ('Paid','Pending','Failed')),
 CHECK(status <> 'Paid' OR payment_date IS NOT NULL),
 FOREIGN KEY(order_id) REFERENCES orders(order_id)
) ENGINE=InnoDB;
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_products_name ON products(product_name);
CREATE INDEX idx_payments_status ON payments(status);
