USE ecommerce_management;
START TRANSACTION;
INSERT INTO customers VALUES (1,'Aarav Demo','aarav@example.com',NULL,'Bhubaneswar'),(2,'Diya Demo','diya@example.com',NULL,'Cuttack'),(3,'Kabir Demo','kabir@example.com',NULL,'Delhi'),(4,'Meera Demo','meera@example.com',NULL,'Mumbai'),(5,'Isha Demo','isha@example.com',NULL,'Pune'),(6,'Rohan Demo','rohan@example.com',NULL,'Bengaluru');
INSERT INTO categories VALUES (1,'Electronics'),(2,'Books'),(3,'Home'),(4,'Sports');
INSERT INTO products VALUES (1,1,'Keyboard',1200,30),(2,1,'Mouse',600,50),(3,2,'SQL Handbook',500,40),(4,2,'Web Development Book',800,25),(5,3,'Desk Lamp',900,20),(6,3,'Water Bottle',350,60),(7,4,'Yoga Mat',700,15),(8,4,'Skipping Rope',250,35);
INSERT INTO orders VALUES (1,1,'2026-12-01','Completed'),(2,2,'2026-12-02','Completed'),(3,1,'2026-12-03','Completed'),(4,3,'2026-12-04','Pending'),(5,4,'2026-12-05','Cancelled'),(6,2,'2026-12-06','Completed'),(7,5,'2026-12-07','Pending');
INSERT INTO order_items VALUES (1,1,1,1,1200),(2,1,2,2,600),(3,2,3,2,500),(4,2,4,1,800),(5,3,5,1,900),(6,3,6,2,350),(7,4,7,1,700),(8,5,8,2,250),(9,6,2,3,600),(10,6,3,1,500),(11,7,6,1,350);
INSERT INTO payments VALUES (1,1,2400,'2026-12-01','UPI','Paid'),(2,2,1800,'2026-12-02','Card','Paid'),(3,3,1600,'2026-12-03','UPI','Paid'),(4,4,700,NULL,'Cash','Pending'),(5,5,500,NULL,'Card','Failed'),(6,6,2300,'2026-12-06','Card','Paid');
COMMIT;
