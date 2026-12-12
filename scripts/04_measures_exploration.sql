/*
===============================================================================
Measures Exploration (Key Metrics)
===============================================================================
Purpose:
    - To calculate aggregated metrics (e.g., totals, averages) for quick insights.
    - To identify overall trends or spot anomalies.

SQL Functions Used:
    - COUNT(), SUM(), AVG()
===============================================================================
*/

-- Find the Total Sales
SELECT SUM(sales_amount) AS total_sales FROM gold.fact_sales

--find how many items are sold
select sum(quantity) as total_quantity from gold.fact_sales t 

--find average selling price
select ROUND(avg(price), 2) as avg_price from gold.fact_sales t 

--find total no.of orders
select count(order_number) as total_orders from gold.fact_sales t 
select count(distinct order_number) as total_orders from gold.fact_sales 

--find total number of products
select count(product_name) as total_products from gold.dim_products dp 

--find total no.of customers
select count(customer_key) as total_customers from gold.dim_customers dc 

--find total no.of customers that has placed an order
select count(distinct customer_key) as total_customers from gold.fact_sales t 

--generate a report that shows all key metrics of the business
select 'Total Sales' as measure_name, sum(t.sales_amount )as measure_value from gold.fact_sales t 
union all
select 'Total Quantity', sum(quantity) from gold.fact_sales t 
union all
select 'Average Price',avg(price) :: int from gold.fact_sales t 
union all
select 'Total Orders', count(distinct order_number) from gold.fact_sales 
union all
select 'Total Products', count(distinct product_name) from gold.dim_products dp 
union all
select 'Total Customers', count(customer_key) from gold.dim_customers dc












