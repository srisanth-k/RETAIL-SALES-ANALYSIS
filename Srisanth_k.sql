create database Sales;
use sales;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    state VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    sales_amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1, 'srisanth', 'Mumbai', 'Maharashtra'),
(2, 'ezhumalai', 'Chennai', 'Tamil Nadu'),
(3, 'shyam', 'Ahmedabad', 'Gujarat'),
(4, 'harish', 'Delhi', 'Delhi'),
(5, 'santhosh Rao', 'Hyderabad', 'Telangana');

INSERT INTO products VALUES
(1, 'Laptop', 'Electronics', 60000),
(2, 'Smartphone', 'Electronics', 25000),
(3, 'Headphones', 'Accessories', 2000),
(4, 'Office Chair', 'Furniture', 7000),
(5, 'Desk Lamp', 'Furniture', 1500);

INSERT INTO orders VALUES
(1001, 1, '2024-01-15'),
(1002, 2, '2024-02-10'),
(1003, 3, '2024-02-18'),
(1004, 1, '2024-03-05'),
(1005, 4, '2024-03-20');

INSERT INTO order_items VALUES
(1, 1001, 1, 1, 60000),
(2, 1001, 3, 2, 4000),
(3, 1002, 2, 1, 25000),
(4, 1003, 3, 1, 2000),
(5, 1003, 5, 2, 3000),
(6, 1004, 4, 1, 7000),
(7, 1005, 1, 1, 60000);

SELECT 
    p.product_name,
    p.category,
    SUM(oi.sales_amount) AS total_sales
FROM order_items oi
INNER JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name, p.category;

SELECT 
    c.customer_name,
    SUM(oi.sales_amount) AS total_purchase
FROM customers c
INNER JOIN orders o 
ON c.customer_id = o.customer_id
INNER JOIN order_items oi 
ON o.order_id = oi.order_id
GROUP BY c.customer_name
ORDER BY total_purchase DESC
LIMIT 5;

SELECT 
    AVG(order_total) AS average_order_value
FROM (
    SELECT 
        o.order_id,
        SUM(oi.sales_amount) AS order_total
    FROM orders o
    INNER JOIN order_items oi
    ON o.order_id = oi.order_id
    GROUP BY o.order_id
) AS order_totals;

SELECT 
    c.customer_name,
    o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

SELECT 
    p.product_name,
    SUM(oi.sales_amount) AS total_sales
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
HAVING SUM(oi.sales_amount) > 10000;

select* from order_item;
SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(oi.sales_amount) AS monthly_sales
FROM orders o
INNER JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY month
ORDER BY month;






