/*
===============================================================================
Ranking Analysis
===============================================================================
Purpose:
    - To rank items (e.g., products, customers) based on performance or other metrics.
    - To identify top performers or laggards.

SQL Functions Used:
    - Window Ranking Functions: RANK(), DENSE_RANK(), ROW_NUMBER(), TOP
    - Clauses: GROUP BY, ORDER BY
===============================================================================
*/

--which 5 poducts generate the highest revenue
select 
	*
from
(
select 
	dp.product_name ,
	sum(f.sales_amount) as total_revenue,
	row_number() over(order by sum(f.sales_amount) desc) as rank_products
from gold.fact_sales f 
left join dim_products dp 
on f.product_key = dp.product_key 
group by dp.product_name
order by total_revenue desc
)t
where rank_products <= 5

select 
	dp.product_name ,
	sum(f.sales_amount) as total_revenue
from gold.fact_sales f 
left join dim_products dp 
on f.product_key = dp.product_key 
group by dp.product_name
order by total_revenue desc
limit 5

--what are worst 5 products in terms of sales
select 
	dp.product_name ,
	sum(f.sales_amount) as total_revenue
from gold.fact_sales f 
left join dim_products dp 
on f.product_key = dp.product_key 
group by dp.product_name
order by total_revenue 
limit 5



--find top 10 customers who have generated the highest revenue and 3 customers with fewest orders placed
select 
	dc.customer_key ,
	dc.first_name ,
	dc.last_name ,
	sum(f.sales_amount) as total_revenue
from gold.fact_sales f 
left join gold.dim_customers dc  
on f.customer_key = dc.customer_key 
group by dc.customer_key ,dc.first_name ,dc.last_name
order by total_revenue desc
limit 10

-- The 3 customers with the fewest orders placed
select 
	dc.customer_key ,
	dc.first_name ,
	dc.last_name ,
	count(distinct order_number) as total_orders
from gold.fact_sales f 
left join gold.dim_customers dc  
on f.customer_key = dc.customer_key 
group by dc.customer_key ,dc.first_name ,dc.last_name
order by total_orders 
limit 3


-- Many customers share the lowest number of orders, so TOP 3 picks three of them at random.
-- Rank them instead to see every customer at the lowest level.
SELECT *
FROM (
    SELECT
        c.customer_key,
        c.first_name,
        c.last_name,
        COUNT(DISTINCT f.order_number)                        AS total_orders,
        RANK() OVER (ORDER BY COUNT(DISTINCT f.order_number)) AS rank_orders
    FROM gold.fact_sales f
    LEFT JOIN gold.dim_customers c
        ON c.customer_key = f.customer_key
    GROUP BY
        c.customer_key,
        c.first_name,
        c.last_name
) AS ranked_customers
WHERE rank_orders = 1;































