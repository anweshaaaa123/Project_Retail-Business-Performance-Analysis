CREATE DATABASE retail_business_analysis;

USE retail_business_analysis;

CREATE TABLE retail_orders (
    row_id INT PRIMARY KEY,
    order_id VARCHAR(30),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(30),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(50),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code INT,
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(255),
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(10,2),
    order_year INT,
    order_month VARCHAR(20),
    month_no INT,
    quarter INT,
    day_name VARCHAR(20),
    shipping_days INT
);

SELECT *
FROM retail_orders
LIMIT 10;

SELECT COUNT(*)
FROM retail_orders;

DESCRIBE retail_orders;

SELECT row_id,
COUNT(*)
FROM retail_orders
GROUP BY row_id
HAVING COUNT(*)>1;

SELECT COUNT(*)
FROM retail_orders
WHERE sales IS NULL;

SELECT COUNT(*) AS total_orders
FROM retail_orders;

SELECT SUM(sales)
FROM retail_orders;

SELECT SUM(profit)
FROM retail_orders;

SELECT AVG(sales)
FROM retail_orders;

SELECT MAX(sales)
FROM retail_orders;

SELECT MIN(sales)
FROM retail_orders;

SELECT COUNT(DISTINCT customer_id)
FROM retail_orders;

SELECT COUNT(DISTINCT product_id)
FROM retail_orders;

SELECT DISTINCT category
FROM retail_orders;

SELECT DISTINCT region
FROM retail_orders;

SELECT COUNT(*) FROM retail_orders;

SELECT COUNT(*) AS total_orders
FROM retail_orders;

SELECT ROUND(SUM(sales),2) AS total_sales
FROM retail_orders;

SELECT ROUND(SUM(profit),2) AS total_profit
FROM retail_orders;

SELECT ROUND(AVG(sales),2) AS average_sales
FROM retail_orders;

SELECT MAX(sales) AS highest_sale
FROM retail_orders;

SELECT MIN(sales) AS lowest_sale
FROM retail_orders;

SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM retail_orders;

SELECT COUNT(DISTINCT product_id) AS total_products
FROM retail_orders;

SELECT DISTINCT category
FROM retail_orders;

SELECT DISTINCT region
FROM retail_orders;

SELECT
category,
ROUND(SUM(sales),2) AS total_sales
FROM retail_orders
GROUP BY category
ORDER BY total_sales DESC;

SELECT
category,
ROUND(SUM(profit),2) AS total_profit
FROM retail_orders
GROUP BY category
ORDER BY total_profit DESC;

SELECT
sub_category,
ROUND(SUM(sales),2) AS total_sales
FROM retail_orders
GROUP BY sub_category
ORDER BY total_sales DESC;

SELECT
sub_category,
ROUND(SUM(profit),2) AS total_profit
FROM retail_orders
GROUP BY sub_category
ORDER BY total_profit DESC;

SELECT
region,
ROUND(SUM(sales),2) AS total_sales
FROM retail_orders
GROUP BY region
ORDER BY total_sales DESC;

SELECT
region,
ROUND(SUM(profit),2) AS total_profit
FROM retail_orders
GROUP BY region
ORDER BY total_profit DESC;

SELECT
state,
ROUND(SUM(sales),2) AS total_sales
FROM retail_orders
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;

SELECT
state,
ROUND(SUM(profit),2) AS total_profit
FROM retail_orders
GROUP BY state
ORDER BY total_profit DESC
LIMIT 10;

SELECT
segment,
ROUND(SUM(sales),2) AS total_sales
FROM retail_orders
GROUP BY segment
ORDER BY total_sales DESC;

SELECT
customer_name,
ROUND(SUM(sales),2) AS total_sales
FROM retail_orders
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

SELECT
product_name,
ROUND(SUM(sales),2) AS total_sales
FROM retail_orders
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

SELECT
product_name,
ROUND(SUM(profit),2) AS total_profit
FROM retail_orders
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

SELECT
product_name,
ROUND(SUM(profit),2) AS total_loss
FROM retail_orders
GROUP BY product_name
ORDER BY total_loss
LIMIT 10;

SELECT
ship_mode,
ROUND(SUM(sales),2) AS total_sales
FROM retail_orders
GROUP BY ship_mode;

SELECT
ROUND(AVG(shipping_days),2) AS average_shipping_days
FROM retail_orders;

SELECT
order_month,
ROUND(SUM(sales),2) AS total_sales
FROM retail_orders
GROUP BY order_month
ORDER BY order_month;

SELECT
order_month,
ROUND(SUM(profit),2) AS total_profit
FROM retail_orders
GROUP BY order_month
ORDER BY order_month;

SELECT
quarter,
ROUND(SUM(sales),2) AS total_sales
FROM retail_orders
GROUP BY quarter
ORDER BY quarter;

SELECT
order_year,
ROUND(SUM(sales),2) AS total_sales
FROM retail_orders
GROUP BY order_year
ORDER BY order_year;

SELECT
order_year,
ROUND(SUM(profit),2) AS total_profit
FROM retail_orders
GROUP BY order_year
ORDER BY order_year;

SELECT
category,
ROUND((SUM(profit)/SUM(sales))*100,2) AS profit_margin
FROM retail_orders
GROUP BY category;

SELECT
product_name,
ROUND(SUM(profit),2) AS total_profit
FROM retail_orders
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY total_profit;

SELECT
category,
SUM(sales) AS total_sales
FROM retail_orders
GROUP BY category
HAVING SUM(sales) >
(
SELECT AVG(sales)
FROM retail_orders
);

SELECT
category,
ROUND(AVG(discount),2) AS avg_discount
FROM retail_orders
GROUP BY category;

SELECT
product_name,
COUNT(*) AS order_count
FROM retail_orders
GROUP BY product_name
ORDER BY order_count DESC
LIMIT 10;

SELECT
customer_name,
SUM(sales) AS total_sales,
RANK() OVER(
ORDER BY SUM(sales) DESC
) AS sales_rank
FROM retail_orders
GROUP BY customer_name;

SELECT
state,
SUM(profit) AS total_profit,
DENSE_RANK() OVER(
ORDER BY SUM(profit) DESC
) AS profit_rank
FROM retail_orders
GROUP BY state;

SELECT
order_month,
SUM(sales) AS monthly_sales,
SUM(SUM(sales))
OVER(
ORDER BY order_month
) AS running_total
FROM retail_orders
GROUP BY order_month;

SELECT
order_month,
SUM(sales) AS monthly_sales,
LAG(SUM(sales))
OVER(
ORDER BY order_month
) AS previous_month_sales
FROM retail_orders
GROUP BY order_month;

SELECT
order_month,
SUM(sales) AS monthly_sales,
LEAD(SUM(sales))
OVER(
ORDER BY order_month
) AS next_month_sales
FROM retail_orders
GROUP BY order_month;

CREATE VIEW vw_sales_summary AS
SELECT
    category,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM retail_orders
GROUP BY category;

CREATE VIEW vw_region_performance AS
SELECT
    region,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM retail_orders
GROUP BY region;

CREATE VIEW vw_customer_sales AS
SELECT
    customer_name,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM retail_orders
GROUP BY customer_name;

CREATE VIEW vw_product_performance AS
SELECT
    product_name,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM retail_orders
GROUP BY product_name;

CREATE VIEW vw_monthly_sales AS
SELECT
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS month_no,
    MONTHNAME(order_date) AS month_name,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit
FROM retail_orders
GROUP BY
    YEAR(order_date),
    MONTH(order_date),
    MONTHNAME(order_date);