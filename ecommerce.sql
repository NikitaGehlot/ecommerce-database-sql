CREATE TABLE customers (
customer_id INT,
customer_name VARCHAR(50),
city VARCHAR(50)
);

CREATE TABLE products (
product_id INT,
product_name VARCHAR(50),
price INT
);

CREATE TABLE orders (
order_id INT,
customer_id INT,
product_id INT,
quantity INT
);

INSERT INTO customers VALUES (1, 'Nikita', 'Pune');
INSERT INTO customers VALUES (2, 'Rahul', 'Mumbai');
INSERT INTO customers VALUES (3, 'Priya', 'Chakan');
INSERT INTO customers VALUES (4, 'Amit', 'Delhi');

INSERT INTO products VALUES (101, 'Mobile Cover', 299);
INSERT INTO products VALUES (102, 'Earphones', 999);
INSERT INTO products VALUES (103, 'T-Shirt', 499);
INSERT INTO products VALUES (104, 'Water Bottle', 349);

INSERT INTO orders VALUES (1, 1, 101, 2);
INSERT INTO orders VALUES (2, 2, 102, 1);
INSERT INTO orders VALUES (3, 3, 103, 3);
INSERT INTO orders VALUES (4, 1, 102, 1);
INSERT INTO orders VALUES (5, 4, 104, 2);

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT customer_name, product_name FROM customers, products, orders WHERE customers.customer_id = orders.customer_id AND products.product_id = orders.product_id;
