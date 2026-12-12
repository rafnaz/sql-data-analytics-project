/*
=============================================================
Create Schemas, Tables & Load Data (PostgreSQL - Part 2)
=============================================================
Script Purpose:
    Creates the 'gold' schema, defines the dimension and fact tables in
    'DataWarehouseAnalytics', and loads data from CSV files.

Usage:
    1. Run Part 1 while connected to 'postgres'.
    2. Connect to 'DataWarehouseAnalytics'.
    3. Update the CSV file paths below to match your local Linux path
       (or use DBeaver's Import Data wizard / psql \copy if the server
       cannot read your home directory directly).
=============================================================
*/

CREATE SCHEMA gold;

CREATE TABLE gold.dim_customers (
    customer_key    INT,
    customer_id     INT,
    customer_number VARCHAR(50),
    first_name      VARCHAR(50),
    last_name       VARCHAR(50),
    country         VARCHAR(50),
    marital_status  VARCHAR(50),
    gender          VARCHAR(50),
    birthdate       DATE,
    create_date     DATE
);

CREATE TABLE gold.dim_products (
    product_key    INT,
    product_id     INT,
    product_number VARCHAR(50),
    product_name   VARCHAR(50),
    category_id    VARCHAR(50),
    category       VARCHAR(50),
    subcategory    VARCHAR(50),
    maintenance    VARCHAR(50),
    cost           INT,
    product_line   VARCHAR(50),
    start_date     DATE
);

CREATE TABLE gold.fact_sales (
    order_number  VARCHAR(50),
    product_key   INT,
    customer_key  INT,
    order_date    DATE,
    shipping_date DATE,
    due_date      DATE,
    sales_amount  INT,
    quantity      SMALLINT,
    price         INT
);

TRUNCATE TABLE gold.dim_customers;
COPY gold.dim_customers
FROM '/home/lenovo/rafnas/SQL/data-analytics-project/datasets/flat-files/dim_customers.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ','
);

TRUNCATE TABLE gold.dim_products;
COPY gold.dim_products
FROM '/home/lenovo/rafnas/SQL/data-analytics-project/datasets/flat-files/dim_products.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ','
);

TRUNCATE TABLE gold.fact_sales;
COPY gold.fact_sales
FROM '/home/lenovo/rafnas/SQL/data-analytics-project/datasets/flat-files/fact_sales.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ','
);