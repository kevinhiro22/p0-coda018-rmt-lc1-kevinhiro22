/*
P0LC1
Nama : Hiro Kevin
Batch : CODA-001-RMT
*/

-- DDL

CREATE TABLE orders(
order_id INTEGER,
user_id INTEGER,
status VARCHAR(200),
created_at TIMESTAMP,
returned_at TIMESTAMP,
shipped_at TIMESTAMP,
delivered_at TIMESTAMP,
num_of_item INTEGER
);

CREATE TABLE order_items(
id INTEGER,
order_id INTEGER,
user_id INTEGER,
product_id INTEGER,
inventory_item_id INTEGER,
returned_at TIMESTAMP
);

CREATE TABLE users(
id INT,
first_name VARCHAR(20),
last_name VARCHAR(20),
email VARCHAR(50),
age INT,
gender VARCHAR(1),
state VARCHAR(50),
city VARCHAR(50),
country VARCHAR(20),
traffic_source VARCHAR(20),
created_at TIMESTAMP
);

CREATE TABLE products(
id INT,
cost FLOAT,
category VARCHAR(50),
name TEXT,
brand VARCHAR(50),
retail_price FLOAT,
department VARCHAR(20),
sku VARCHAR(50),
distribution_center_id INT
);

SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM users;
SELECT * FROM products;

-- DML
COPY orders(order_id, user_id, status, created_at, returned_at, shipped_at, delivered_at, num_of_item)
FROM 'C:\tmp\orders.csv'
DELIMITER ','
CSV HEADER;

COPY order_items(id, order_id, user_id, product_id, inventory_item_id, returned_at)
FROM 'C:\tmp\order_items.csv'
DELIMITER ','
CSV HEADER;

COPY users(id, first_name, last_name, email, age, gender, state, city, country, traffic_source, created_at)
FROM 'C:\tmp\users.csv'
DELIMITER ','
CSV HEADER;

COPY products(id, cost, category, name, brand, retail_price, department, sku, distribution_center_id)
FROM 'C:\tmp\products.csv'
DELIMITER ','
CSV HEADER;

-- Nomor 1
SELECT * FROM orders
ORDER BY created_at ASC;

-- Nomor 2
SELECT * FROM orders
WHERE EXTRACT (year from created_at)= 2023
ORDER BY num_of_item DESC;

-- Nomor 3 
SELECT 
EXTRACT(year from created_at) AS YEAR,
EXTRACT(month from created_at) AS MONTH,
SUM(num_of_item) AS total_sales 
FROM orders
WHERE EXTRACT(year from created_at) between 2021 and 2023
GROUP BY 
EXTRACT (year from created_at),
EXTRACT (month from created_at)
ORDER BY total_sales DESC
LIMIT 5;

-- Nomor 4
SELECT DISTINCT u.country FROM order_items oi
JOIN users u ON oi.user_id = u.id
WHERE oi.returned_at >= '2023-01-01' 
and oi.returned_at < '2023-01-08';



-- Nomor 5 
SELECT u.id, u.first_name, u.last_name, u.email, 
COUNT (DISTINCT o.order_id) AS total_order,
SUM(o.num_of_item) AS total_items,
SUM(o.num_of_item * p.retail_price) AS total_spent
FROM orders o
JOIN order_items oi ON o.order_id =oi.order_id
JOIN products p ON oi.product_id = p.id
JOIN users u ON o.user_id = u.id
WHERE EXTRACT (year from o.created_at) = 2023
GROUP BY u.id, u.first_name, u.last_name, u.email
ORDER BY total_spent DESC
LIMIT 30;

-- Nomor 6 

SELECT p.brand,
SUM(o.num_of_item) AS total_purchased FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.id
JOIN users u ON o.user_id = u.id
WHERE EXTRACT(year from o.created_at)= 2023
AND EXTRACT(month from o.created_at)=12
AND LOWER(u.gender) = 'female'
GROUP BY p.brand
ORDER BY total_purchased DESC
LIMIT 1;

-- Nomor 8

SELECT EXTRACT(year from o.created_at) AS year,
SUM((p.retail_price-p.cost)*o.num_of_item) AS Total_pendapatan_kotor,
sum((p.retail_price - p.cost)* o.num_of_item)*0.1 as total_pendapatan_bersih,
COUNT(DISTINCT o.order_id) as total_orders,
sum(o.num_of_item) as total_items_sold
from orders o
join order_items oi ON o.order_id = oi.order_id
join products p on oi.product_id = p.id
where lower(o.status) = 'complete'
group by extract(year from o.created_at)
order by year;


