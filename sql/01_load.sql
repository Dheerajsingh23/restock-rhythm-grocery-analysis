create database instacart;
use instacart;


create table departments(
department_id INT PRIMARY KEY,
department VARCHAR(50) NOT NULL
);

create table aisles(
aisle_id INT PRIMARY KEY,
aisle VARCHAR(100) NOT NULL
);

LOAD DATA LOCAL INFILE '/Users/dheeraj/Desktop/Instacart_Reorder_Analysis/data/raw/departments.csv'
INTO TABLE departments
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

LOAD DATA LOCAL INFILE '/Users/dheeraj/Desktop/Instacart_Reorder_Analysis/data/raw/aisles.csv'
INTO TABLE aisles
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


CREATE TABLE IF NOT EXISTS products (
    product_id    INT PRIMARY KEY,
    product_name  VARCHAR(200) NOT NULL,
    aisle_id      INT NOT NULL,
    department_id INT NOT NULL
);
LOAD DATA LOCAL INFILE '/Users/dheeraj/Desktop/Instacart_Reorder_Analysis/data/raw/products.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

CREATE TABLE IF NOT EXISTS orders (
    order_id               INT PRIMARY KEY,
    user_id                INT NOT NULL,
    eval_set               VARCHAR(10) NOT NULL,
    order_number           INT NOT NULL,
    order_dow              INT NOT NULL,
    order_hour_of_day      INT NOT NULL,
    days_since_prior_order INT NULL
);

LOAD DATA LOCAL INFILE '/Users/dheeraj/Desktop/Instacart_Reorder_Analysis/data/raw/orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_id, user_id, eval_set, order_number, order_dow, order_hour_of_day, @days)
SET days_since_prior_order = ROUND(NULLIF(@days, ''));

CREATE TABLE IF NOT EXISTS order_products_train (
    order_id          INT NOT NULL,
    product_id        INT NOT NULL,
    add_to_cart_order INT NOT NULL,
    reordered         TINYINT NOT NULL,
    PRIMARY KEY (order_id, product_id)
);

LOAD DATA LOCAL INFILE '/Users/dheeraj/Desktop/Instacart_Reorder_Analysis/data/raw/order_products__train.csv'
INTO TABLE order_products_train
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

CREATE TABLE IF NOT EXISTS order_products_prior (
    order_id          INT NOT NULL,
    product_id        INT NOT NULL,
    add_to_cart_order INT NOT NULL,
    reordered         TINYINT NOT NULL,
    PRIMARY KEY (order_id, product_id)
);

LOAD DATA LOCAL INFILE '/Users/dheeraj/Desktop/Instacart_Reorder_Analysis/data/raw/order_products__prior.csv'
INTO TABLE order_products_prior
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES;























