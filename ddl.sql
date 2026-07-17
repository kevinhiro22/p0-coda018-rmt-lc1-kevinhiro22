-- DDL
CREATE TABLE orders(
	order_id INT,
	user_id INT,
	status VARCHAR(20),
	created_at TIMESTAMP,
	returned_at TIMESTAMP,
	shipped_at TIMESTAMP,
	delivered_at TIMESTAMP,
	num_of_item INT);

CREATE TABLE order_items(
	id INT,
	order_id INT,
	user_id INT,
	product_id INT,
	inventory_item_id INT,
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