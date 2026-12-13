/*
===============================================================================
Cumulative Analysis
===============================================================================
Purpose:
    - To calculate running totals or moving averages for key metrics.
    - To track performance over time cumulatively.
    - Useful for growth analysis or identifying long-term trends.

SQL Functions Used:
    - Window Functions: SUM() OVER(), AVG() OVER()
===============================================================================
*/

--calcualate the total sales per month
--and the running total of sales over time
select 
	order_date,
	total_sales,
	sum(total_sales) over(order by order_date) as Running_total,
	round(avg(avg_price)  over(order by order_date) :: numeric,2) as Moving_Avereage
from 
(
select 
	date_trunc('month', order_date):: DATE as order_date,
	sum(t.sales_amount) as total_sales,
	count(distinct t.customer_key ) as total_customers,
	sum(t.quantity ) as total_quantity,
	avg(price) as avg_price
from gold.fact_sales t 
where t.order_date is not null
group by date_trunc('month', order_date)
)t
order by order_date ;
