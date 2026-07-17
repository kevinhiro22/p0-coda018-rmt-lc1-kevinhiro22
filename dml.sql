-- DML
COPY orders(order_id, user_id, status, created_at, returned_at, shipped_at, delivered_at, num_of_item)
FROM 
DELIMITER ','
CSV HEADER;

COPY order_items(id, order_id, user_id, product_id, inventory_item_id, returned_at)
FROM 
DELIMITER ','
CSV HEADER;

COPY users(id, first_name, last_name, email, age, gender, state, city, country, traffic_source, created_at)
FROM 
DELIMITER ','
CSV HEADER;

COPY products(id, cost, category, name, brand, retail_price, department, sku, distribution_center_id)
FROM 
DELIMITER ','
CSV HEADER;