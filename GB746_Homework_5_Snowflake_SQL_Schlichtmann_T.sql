-- =============================================================
-- Advanced SQL and Data Warehousing — Homework 5
-- Snowflake | Analytics Schema | Tasty Bytes Food Truck Data
-- Author: Taran Schlichtmann
-- =============================================================


-- ---------------------------------------------------------------
-- Q1: How many trucks do we have by make and model?
--     Select the 3 most common models by number of vehicles.
-- ---------------------------------------------------------------

SELECT
    make,
    model,
    COUNT(*) AS truck_count
FROM analytics.truck
GROUP BY
    make,
    model
ORDER BY truck_count DESC
LIMIT 3;


-- ---------------------------------------------------------------
-- Q2: How many trucks are company-owned vs. franchise-owned?
-- ---------------------------------------------------------------

SELECT
    franchise_flag,
    COUNT(*) AS truck_count
FROM analytics.truck
GROUP BY franchise_flag
ORDER BY franchise_flag;


-- ---------------------------------------------------------------
-- Q3: What are our oldest company-owned trucks?
--     Return the 3 oldest company vehicles.
-- ---------------------------------------------------------------

SELECT
    truck_id,
    make,
    model,
    year
FROM analytics.truck
WHERE franchise_flag = 'N'
ORDER BY year ASC
LIMIT 3;


-- ---------------------------------------------------------------
-- Q4: What was the date range for the orders data?
-- ---------------------------------------------------------------

SELECT
    MIN(order_ts)::DATE AS earliest_order,
    MAX(order_ts)::DATE AS latest_order
FROM analytics.order_header;


-- ---------------------------------------------------------------
-- Q5: What were the total sales during this period?
-- ---------------------------------------------------------------

SELECT
    SUM(order_total) AS total_sales
FROM analytics.order_header;


-- ---------------------------------------------------------------
-- Q6: Daily sales and running total
--     (Running total for 10/15/2022 = 6,322,690)
-- ---------------------------------------------------------------

SELECT
    order_date,
    daily_sales,
    SUM(daily_sales) OVER (
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM (
    SELECT
        order_ts::DATE AS order_date,
        SUM(order_total) AS daily_sales
    FROM analytics.order_header
    GROUP BY order_date
)
ORDER BY order_date;


-- ---------------------------------------------------------------
-- Q7: How many customers are in our loyalty program?
-- ---------------------------------------------------------------

SELECT COUNT(*) AS loyalty_customer_count
FROM analytics.customer_loyalty;


-- ---------------------------------------------------------------
-- Q8: Year-over-year change in customer registrations
--     % growth rounded to nearest whole number (2020 → 2021 = 24%)
-- ---------------------------------------------------------------

SELECT
    year,
    registrations,
    LAG(registrations) OVER (ORDER BY year) AS prior_year_registrations,
    ROUND(
        (
            (registrations - LAG(registrations) OVER (ORDER BY year))
            / LAG(registrations) OVER (ORDER BY year)
        ) * 100
    ) AS yoy_growth_pct
FROM (
    SELECT
        YEAR(sign_up_date) AS year,
        COUNT(*) AS registrations
    FROM analytics.customer_loyalty
    GROUP BY year
)
ORDER BY year;
