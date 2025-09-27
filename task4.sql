BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "customers" (
	"customer_id"	INTEGER,
	"name"	TEXT,
	"city"	TEXT
);
CREATE TABLE IF NOT EXISTS "orders" (
	"order_id"	INTEGER,
	"customer_id"	INTEGER,
	"product"	TEXT,
	"amount"	INTEGER,
	"order_date"	TEXT
);
INSERT INTO "customers" ("customer_id","name","city") VALUES (1,'Sameer','Delhi'),
 (2,'Ali','Mumbai'),
 (3,'Aayan','Kolkata'),
 (4,'Rehan','Delhi');
INSERT INTO "orders" ("order_id","customer_id","product","amount","order_date") VALUES (101,1,'laptop',50000,'2025-09-01'),
 (102,2,'Mobile',20000,'2025-09-02'),
 (103,1,'Mouse',1000,'2025-09-03'),
 (104,3,'Tablet',15000,'2025-09-03'),
 (105,4,'Laptop',48000,'2025-09-04');
COMMIT;

-- Select all customers
SELECT * FROM customers;

-- Orders greater than 20000
SELECT * FROM orders WHERE amount > 20000;

-- Orders sorted by amount
SELECT * FROM orders ORDER BY amount DESC;

-- Total amount spent by each customer
SELECT customer_id, SUM(amount) AS total_spent
FROM orders
GROUP BY customer_id;

-- INNER JOIN (customers with their orders)
SELECT c.name, o.product, o.amount
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

-- LEFT JOIN (all customers even if no orders)
SELECT c.name, o.product, o.amount
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- RIGHT JOIN (all orders even if customer missing)
SELECT c.name, o.product, o.amount
FROM customers c
RIGHT JOIN orders o ON c.customer_id = o.customer_id;

-- Customers who spent more than average order amount
SELECT name 
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING SUM(amount) > (
        SELECT AVG(amount) FROM orders
    )
);

-- Total sales
SELECT SUM(amount) AS total_sales FROM orders;

-- Average order value
SELECT AVG(amount) AS avg_order_value FROM orders;

-- Create a view for customer spending
CREATE VIEW customer_spending AS
SELECT c.name, SUM(o.amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name;

SELECT * FROM customer_spending;

-- Create index on customer_id in orders table
CREATE INDEX idx_customer_id ON orders(customer_id);