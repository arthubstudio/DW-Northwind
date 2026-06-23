CREATE DATABASE northwind_source;
USE northwind_source;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(100),
    price DECIMAL(10,2)
);

CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    company_name VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50)
);

CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    company_name VARCHAR(100),
    country VARCHAR(50)
);

CREATE TABLE orders_source (
    order_id INT PRIMARY KEY,
    product_id INT,
    customer_id VARCHAR(10),
    employee_id INT,
    supplier_id INT,
    order_date DATE,
    quantity INT,
    price DECIMAL(10,2)
);

INSERT INTO products VALUES
(1,'Chai','Beverages',18.00),
(2,'Chang','Beverages',19.00),
(3,'Aniseed Syrup','Condiments',10.00);

INSERT INTO customers VALUES
('ALFKI','Alfreds Futterkiste','Berlin','Germany'),
('ANATR','Ana Trujillo','Mexico D.F.','Mexico');

INSERT INTO employees VALUES
(1,'Nancy','Davolio'),
(2,'Andrew','Fuller');

INSERT INTO suppliers VALUES
(1,'Exotic Liquids','UK'),
(2,'New Orleans Cajun Delights','USA');

INSERT INTO orders_source VALUES
(1,1,'ALFKI',1,1,'2025-06-01',10,18.00),
(2,2,'ANATR',2,2,'2025-06-02',5,19.00),
(3,3,'ALFKI',1,2,'2025-06-03',8,10.00);

SELECT * FROM products;
SELECT * FROM customers;
SELECT * FROM employees;
SELECT * FROM suppliers;
SELECT * FROM orders_source;

