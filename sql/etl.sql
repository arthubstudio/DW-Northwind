USE northwind_source;

INSERT INTO dw_northwind.dim_products
(product_id, product_name, category)
SELECT
    product_id,
    product_name,
    category
FROM northwind_source.products;

INSERT INTO dw_northwind.dim_customers
(customer_id, company_name, city, country)
SELECT
    customer_id,
    company_name,
    city,
    country
FROM northwind_source.customers;

INSERT INTO dw_northwind.dim_employees
(employee_id, first_name, last_name, reports)
SELECT
    employee_id,
    first_name,
    last_name,
    NULL
FROM northwind_source.employees;

INSERT INTO dw_northwind.dim_suppliers
(supplier_id, company_name, country)
SELECT
    supplier_id,
    company_name,
    country
FROM northwind_source.suppliers;

INSERT INTO dw_northwind.dim_time
(time_id, order_date, year, month, day)
SELECT
    order_id,
    order_date,
    YEAR(order_date),
    MONTHNAME(order_date),
    DAY(order_date)
FROM northwind_source.orders_source;

INSERT INTO dw_northwind.fact_orders
(
    product_id,
    customer_id,
    employee_id,
    supplier_id,
    time_id,
    price,
    amount
)
SELECT
    product_id,
    customer_id,
    employee_id,
    supplier_id,
    order_id,
    price,
    quantity
FROM northwind_source.orders_source;

SELECT * FROM dw_northwind.dim_products;
SELECT * FROM dw_northwind.dim_customers;
SELECT * FROM dw_northwind.dim_employees;
SELECT * FROM dw_northwind.dim_suppliers;
SELECT * FROM dw_northwind.dim_time;
SELECT * FROM dw_northwind.fact_orders;