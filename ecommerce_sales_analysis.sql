CREATE DATABASE ecommerce_db;
USE ecommerce_db;
SELECT DATABASE();
create table customers(customer_id int auto_increment primary key, customer_name varchar(100) not null,email varchar(150) unique not null, phone varchar(15), city varchar(60), state varchar(60), registration_date date);
show tables;
Describe customers;

Create Table products (product_id int auto_increment primary key, product_name varchar(100) not null,category varchar(60) not null, price decimal(10,2) not null, stck_quantity int default 0, added_date date);
SHOW TABLES;
DESCRIBE products;

Create table orders ( order_id  INT AUTO_INCREMENT PRIMARY KEY, customer_id int not null, order_date date not null, order_status varchar(30) Default 'Pending', shipping_address varchar(255), FOREIGN KEY (customer_id) REFERENCES customers(customer_id));
SHOW TABLES;
DESCRIBE orders;
SHOW create table orders;

create table order_items (order_item_id int auto_increment primary key, order_id int not null, product_id int not null, quantity int not null, unit_price decimal(10,2) not null, foreign key (order_id) references orders(order_id), foreign key (product_id) references products(product_id));
show tables;
Describe order_items;

insert into customers (customer_name, email, phone, city, state, registration_date) values ('Rahul', 'rahul@gmail.com', '9876543210', 'Kochi', 'Kerala', '2026-01-10'),
('Anu', 'anu@gmail.com', '9876543211', 'Kottayam', 'Kerala', '2026-01-15'),
('Arjun', 'arjun@gmail.com', '9876543212', 'Thrissur', 'Kerala', '2026-02-01'),
('Meera', 'meera@gmail.com', '9876543213', 'Kozhikode', 'Kerala', '2026-02-10'),
('Akhil', 'akhil@gmail.com', '9876543214', 'Chennai', 'Tamil Nadu', '2026-02-15');



select * from customers;

insert into products (product_name, category, price, stck_quantity, added_date) values ('Laptop', 'Electronics', 55000.00, 10, '2026-01-10'),
('Mouse', 'Accessories', 500.00, 50, '2026-01-12'),
('Keyboard', 'Accessories', 1200.00, 30, '2026-01-15'),
('Monitor', 'Electronics', 12000.00, 15, '2026-01-20'),
('Headphones', 'Accessories', 2500.00, 25, '2026-02-01'),
('Mobile Phone', 'Electronics', 25000.00, 20, '2026-02-05'),
('USB Cable', 'Accessories', 300.00, 100, '2026-02-10'),
('Printer', 'Electronics', 8500.00, 8, '2026-02-15');

desc products;

INSERT INTO products
(product_name, category, price, stck_quantity, added_date)
VALUES
('Laptop', 'Electronics', 55000.00, 10, '2026-01-10'),
('Mouse', 'Accessories', 500.00, 50, '2026-01-12'),
('Keyboard', 'Accessories', 1200.00, 30, '2026-01-15'),
('Monitor', 'Electronics', 12000.00, 15, '2026-01-20'),
('Headphones', 'Accessories', 2500.00, 25, '2026-02-01'),
('Mobile Phone', 'Electronics', 25000.00, 20, '2026-02-05'),
('USB Cable', 'Accessories', 300.00, 100, '2026-02-10'),
('Printer', 'Electronics', 8500.00, 8, '2026-02-15');

select * from products;

select * from products where category = 'Electronics';

select * from products where price > 1000;

select * from products where stck_quantity < 20;
select * from products where order by price ASC;

SELECT * FROM products
ORDER BY price ASC;

SELECT * FROM products
ORDER BY price DESC;

SELECT COUNT(*) FROM products;

SELECT MAX(price) FROM products;

SELECT MIN(price) FROM products;

SELECT AVG(price) FROM products;

SELECT SUM(price) FROM products;

SELECT category, COUNT(*) FROM products GROUP BY category;

SELECT category, AVG(price) FROM products GROUP BY category;

SELECT category, SUM(stck_quantity) FROM products GROUP BY category;
SELECT category, MAX(price) FROM products GROUP BY category;

SELECT category, COUNT(*) AS total_products FROM products GROUP BY category HAVING COUNT(*) > 3;

SELECT category, AVG(price) AS average_price FROM products GROUP BY category HAVING AVG(price) > 5000;

SELECT category, SUM(stck_quantity) AS total_stck FROM products GROUP BY category HAVING SUM(stck_quantity) > 50;

SELECT category, AVG(price) AS average_price FROM products WHERE price > 1000 GROUP BY categeory HAVING AVG(price) > 5000;

SELECT category, AVG(price) AS average_price
FROM products
WHERE price > 1000
GROUP BY category
HAVING AVG(price) > 5000;


DESC orders;
DESC order_items;

UPDATE products
SET price = 60000
WHERE product_id = 1;

UPDATE products SET stck_quantity = 60 WHERE product_id = 2;
select * from products;

DELETE FROM products where product_id =7;

Alter table products ADD brand VARCHAR(50);

Alter table products ADD supplier VARCHAR(100);

DESC products;


DESC customers;
DESC orders;

SElECT * FROM customers;
SELECT * FROM orders;

select customers.customer_name, orders.order_id from customers inner join orders on customers.customer_id = orders.customer_id;

INSERT INTO orders
(customer_id, order_date, order_status, shipping_address)
VALUES
(1, '2026-11-20', 'Delivered', 'Kochi, Kerala'),
(2, '2026-11-21', 'Pending', 'Kottayam, Kerala'),
(1, '2026-11-22', 'Shipped', 'Thrissur, Kerala'),
(3, '2026-11-23', 'Delivered', 'Kozhikode, Kerala'),
(4, '2026-11-24', 'Pending', 'Kochi, Kerala');

SELECT * FROM orders;

SELECT
    customers.customer_name,
    orders.order_id,
    orders.order_status
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

select customers.customer_name, orders.order_id, orders.order_status from customers left join orders on customers.customer_id = orders.customer_id;

select customers.customer_name, orders.order_id, orders.order_status from customers right join orders on customers.customer_id = orders.customer_id;

select * from order_items;

SELECT
    product_id,
    product_name,
    price
FROM products;

insert into order_items(order_id, product_id, quantity, unit_price) values (1,1,1,60000.00), (1,2,2,500.00), (2,6,1,25000.00), (3,3,1,1200.00), (4,4,1,12000.00), (5,5,2,2500.00);


select
 customers.customer_name,
 orders.order_id,
 orders.order_date,
 products.product_name,
 order_items.quantity,
 order_items.unit_price,
 (order_items.quantity * 
 order_items.unit_price) AS total_amount 
 from customers 
 inner join orders 
 on customers.customer_id = 
 orders.customer_id 
 inner join order_items 
 on orders.order_id =
 order_items.order_id inner join products on order_items.product_id = products.product_id;
 
 select products.product_name, sum(order_items.quantity) AS total_quantity_sold, sum(order_items.quantity * order_items.unit_price) AS total_revenue from products inner join order_items on products.product_id group by products.product_id, products.product_name order by total_revenue DESC;
 

SELECT
    customers.customer_name,
    COUNT(DISTINCT orders.order_id) AS total_orders,
    COALESCE(
        SUM(order_items.quantity * order_items.unit_price),
        0
    ) AS total_spent
FROM customers
LEFT JOIN orders
    ON customers.customer_id = orders.customer_id
LEFT JOIN order_items
    ON orders.order_id = order_items.order_id
GROUP BY
    customers.customer_id,
    customers.customer_name
ORDER BY total_spent DESC;


SELECT
    COUNT(DISTINCT orders.order_id) AS total_orders,
    SUM(order_items.quantity * order_items.unit_price) AS total_revenue,
    ROUND(
        SUM(order_items.quantity * order_items.unit_price)
        / COUNT(DISTINCT orders.order_id),
        2
    ) AS average_order_value
FROM orders
INNER JOIN order_items
    ON orders.order_id = order_items.order_id;
    
    SELECT
    YEAR(orders.order_date) AS sales_year,
    MONTHNAME(orders.order_date) AS sales_month,
    COUNT(DISTINCT orders.order_id) AS total_orders,
    SUM(order_items.quantity * order_items.unit_price) AS monthly_revenue
FROM orders
INNER JOIN order_items
    ON orders.order_id = order_items.order_id
GROUP BY
    YEAR(orders.order_date),
    MONTH(orders.order_date),
    MONTHNAME(orders.order_date)
ORDER BY
    sales_year,
    MONTH(orders.order_date);
    
    SELECT
    products.category,
    COUNT(DISTINCT order_items.product_id) AS total_products_sold,
    SUM(order_items.quantity) AS total_quantity_sold,
    SUM(order_items.quantity * order_items.unit_price) AS total_revenue
FROM products
INNER JOIN order_items
    ON products.product_id = order_items.product_id
GROUP BY products.category
ORDER BY total_revenue DESC;

SELECT
    orders.order_status,
    COUNT(DISTINCT orders.order_id) AS total_orders,
    SUM(order_items.quantity * order_items.unit_price) AS total_sales
FROM orders
LEFT JOIN order_items
    ON orders.order_id = order_items.order_id
GROUP BY orders.order_status
ORDER BY total_orders DESC;

SELECT
    products.product_name,
    products.category,
    SUM(order_items.quantity) AS total_quantity_sold,
    SUM(order_items.quantity * order_items.unit_price) AS total_revenue
FROM products
INNER JOIN order_items
    ON products.product_id = order_items.product_id
GROUP BY
    products.product_id,
    products.product_name,
    products.category
ORDER BY total_quantity_sold DESC;

SELECT
    products.product_name,
    products.category,
    SUM(order_items.quantity) AS total_quantity_sold,
    SUM(order_items.quantity * order_items.unit_price) AS total_revenue
FROM products
INNER JOIN order_items
    ON products.product_id = order_items.product_id
GROUP BY
    products.product_id,
    products.product_name,
    products.category
ORDER BY total_quantity_sold DESC;

select avg(price) as Average_price from products;

select product_name,
 category,
 price
 from products 
 where price > 
 (select avg(price) from products) order by price DESC;
 
 SELECT
    customer_name,
    total_spent
FROM (
    SELECT
        customers.customer_id,
        customers.customer_name,
        COALESCE(
            SUM(order_items.quantity * order_items.unit_price),
            0
        ) AS total_spent
    FROM customers
    LEFT JOIN orders
        ON customers.customer_id = orders.customer_id
    LEFT JOIN order_items
        ON orders.order_id = order_items.order_id
    GROUP BY
        customers.customer_id,
        customers.customer_name
) AS customer_sales
WHERE total_spent > (
    SELECT AVG(total_spent)
    FROM (
        SELECT
            customers.customer_id,
            COALESCE(
                SUM(order_items.quantity * order_items.unit_price),
                0
            ) AS total_spent
        FROM customers
        LEFT JOIN orders
            ON customers.customer_id = orders.customer_id
        LEFT JOIN order_items
            ON orders.order_id = order_items.order_id
        GROUP BY customers.customer_id
    ) AS average_sales
)
ORDER BY total_spent DESC;

select product_name, price, CASE when price < 1000 then 'Budget' When price Between 1000 and 10000 then 'Mid-Range' else 'premium' end as price_category from products order by price DESC;


SELECT
    products.product_name,
    SUM(order_items.quantity * order_items.unit_price) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(order_items.quantity * order_items.unit_price) DESC
    ) AS sales_rank
FROM products
INNER JOIN order_items
    ON products.product_id = order_items.product_id
GROUP BY
    products.product_id,
    products.product_name;
    
    SELECT
    products.product_name,
    SUM(order_items.quantity * order_items.unit_price) AS total_revenue,
    ROW_NUMBER() OVER (
        ORDER BY SUM(order_items.quantity * order_items.unit_price) DESC
    ) AS row_num
FROM products
INNER JOIN order_items
    ON products.product_id = order_items.product_id
GROUP BY
    products.product_id,
    products.product_name;
    
    SELECT
    products.product_name,
    SUM(order_items.quantity * order_items.unit_price) AS total_revenue,
    DENSE_RANK() OVER (
        ORDER BY SUM(order_items.quantity * order_items.unit_price) DESC
    ) AS sales_rank
FROM products
INNER JOIN order_items
    ON products.product_id = order_items.product_id
GROUP BY
    products.product_id,
    products.product_name;
    
  
SELECT
    product_id,
    product_name,
    category,
    stck_quantity,
    CASE
        WHEN stck_quantity <= 10 THEN 'Critical Stock'
        WHEN stck_quantity <= 20 THEN 'Low Stock'
        ELSE 'Available'
    END AS stock_status
FROM products
ORDER BY stck_quantity ASC;

select product_name, stck_quantity from products where stck_quantity <= 10 order by stck_quantity asc;

SHOW TABLES;



SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;

SELECT
    SUM(quantity * unit_price) AS total_revenue
FROM order_items;

USE ecommerce_db;

SHOW CREATE TABLE customers;

SHOW CREATE TABLE products;

SHOW CREATE TABLE orders;

SHOW CREATE TABLE order_items;
    
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'ecommerce_db'
AND REFERENCED_TABLE_NAME IS NOT NULL;