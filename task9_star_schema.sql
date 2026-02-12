CREATE DATABASE task9_star_schema;
USE task9_star_schema;

CREATE TABLE superstore_raw (
    row_id INT,
    order_date DATE,
    customer_id INT,
    customer_name VARCHAR(50),
    segment VARCHAR(50),
    product_id INT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    region VARCHAR(50),
    country VARCHAR(50),
    state VARCHAR(50),
    sales DECIMAL(10,2),
    quantity INT,
    profit DECIMAL(10,2)
);

INSERT INTO superstore_raw VALUES
(1,'2024-01-05',101,'Rahul','Consumer',201,'Laptop','Technology','Computers','East','India','Delhi',50000,1,5000),
(2,'2024-01-06',102,'Anita','Corporate',202,'Chair','Furniture','Office Chairs','West','India','Mumbai',8000,2,1200),
(3,'2024-02-10',103,'Kiran','Home Office',203,'Phone','Technology','Mobiles','South','India','Chennai',20000,1,3000),
(4,'2024-02-15',101,'Rahul','Consumer',204,'Table','Furniture','Tables','North','India','Punjab',15000,1,2000),
(5,'2024-03-01',104,'Sneha','Corporate',205,'Printer','Technology','Accessories','East','India','Delhi',12000,1,1800),
(6,'2024-03-12',105,'Vikas','Consumer',206,'Sofa','Furniture','Chairs','West','India','Mumbai',25000,1,3500),
(7,'2024-04-05',102,'Anita','Corporate',201,'Laptop','Technology','Computers','South','India','Chennai',52000,1,6000),
(8,'2024-04-18',106,'Rohit','Home Office',207,'Notebook','Office Supplies','Paper','North','India','Punjab',2000,5,400),
(9,'2024-05-02',107,'Priya','Consumer',208,'Pen','Office Supplies','Writing','East','India','Delhi',1000,10,200),
(10,'2024-05-15',108,'Amit','Corporate',209,'Monitor','Technology','Accessories','West','India','Mumbai',18000,1,2500),
(11,'2024-06-10',101,'Rahul','Consumer',210,'Keyboard','Technology','Accessories','South','India','Chennai',3000,2,500),
(12,'2024-06-25',104,'Sneha','Corporate',202,'Chair','Furniture','Office Chairs','North','India','Punjab',9000,1,1500),
(13,'2024-07-05',109,'Meena','Home Office',211,'Desk','Furniture','Tables','East','India','Delhi',22000,1,3200),
(14,'2024-07-19',110,'Arjun','Consumer',203,'Phone','Technology','Mobiles','West','India','Mumbai',21000,1,2800),
(15,'2024-08-01',105,'Vikas','Consumer',208,'Pen','Office Supplies','Writing','South','India','Chennai',1500,15,300);

-- Customer Dimension
CREATE TABLE dim_customer AS
SELECT DISTINCT
    customer_id,
    customer_name,
    segment
FROM superstore_raw;

ALTER TABLE dim_customer
ADD PRIMARY KEY (customer_id);

-- Product Dimension
CREATE TABLE dim_product AS
SELECT DISTINCT
    product_id,
    product_name,
    category,
    sub_category
FROM superstore_raw;

ALTER TABLE dim_product
ADD PRIMARY KEY (product_id);

-- Date Dimension
CREATE TABLE dim_date AS
SELECT DISTINCT
    order_date,
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    EXTRACT(DAY FROM order_date) AS day
FROM superstore_raw;

ALTER TABLE dim_date
ADD PRIMARY KEY (order_date);

-- Region Dimension
CREATE TABLE dim_region AS
SELECT DISTINCT
    region,
    country,
    state
FROM superstore_raw;

ALTER TABLE dim_region
ADD PRIMARY KEY (region, state);

CREATE TABLE fact_sales (
    sales_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    product_id INT,
    region VARCHAR(50),
    state VARCHAR(50),
    sales DECIMAL(10,2),
    quantity INT,
    profit DECIMAL(10,2),

    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id),
    FOREIGN KEY (order_date) REFERENCES dim_date(order_date)
);

INSERT INTO fact_sales
SELECT
    row_id AS sales_id,
    order_date,
    customer_id,
    product_id,
    region,
    state,
    sales,
    quantity,
    profit
FROM superstore_raw;

CREATE INDEX idx_customer ON fact_sales(customer_id);
CREATE INDEX idx_product ON fact_sales(product_id);
CREATE INDEX idx_date ON fact_sales(order_date);

-- Total Sales by Region
SELECT region, SUM(sales) AS total_sales
FROM fact_sales
GROUP BY region;


-- Sales by Category
SELECT p.category, SUM(f.sales) AS total_sales
FROM fact_sales f
JOIN dim_product p ON f.product_id = p.product_id
GROUP BY p.category;


-- Monthly Sales
SELECT d.year, d.month, SUM(f.sales) AS total_sales
FROM fact_sales f
JOIN dim_date d ON f.order_date = d.order_date
GROUP BY d.year, d.month
ORDER BY d.year, d.month;


SELECT COUNT(*) AS raw_count FROM superstore_raw;
SELECT COUNT(*) AS fact_count FROM fact_sales;

SELECT *
FROM fact_sales f
LEFT JOIN dim_customer c
ON f.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT *
FROM fact_sales f
LEFT JOIN dim_product p
ON f.product_id = p.product_id
WHERE p.product_id IS NULL;



