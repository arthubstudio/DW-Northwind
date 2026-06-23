CREATE DATABASE dw_northwind;
USE dw_northwind;

CREATE TABLE dim_products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(100)
);

CREATE TABLE dim_customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    company_name VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE dim_employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    reports INT
);

CREATE TABLE dim_suppliers (
    supplier_id INT PRIMARY KEY,
    company_name VARCHAR(100),
    country VARCHAR(50)
);

CREATE TABLE dim_time (
    time_id INT PRIMARY KEY,
    order_date DATE,
    year INT,
    month VARCHAR(20),
    day INT
);

CREATE TABLE fact_orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,

    product_id INT,
    customer_id VARCHAR(10),
    employee_id INT,
    supplier_id INT,
    time_id INT,

    price DECIMAL(10,2),
    amount INT,

    FOREIGN KEY (product_id)
        REFERENCES dim_products(product_id),

    FOREIGN KEY (customer_id)
        REFERENCES dim_customers(customer_id),

    FOREIGN KEY (employee_id)
        REFERENCES dim_employees(employee_id),

    FOREIGN KEY (supplier_id)
        REFERENCES dim_suppliers(supplier_id),

    FOREIGN KEY (time_id)
        REFERENCES dim_time(time_id)
);

SHOW TABLES;