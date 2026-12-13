/*
===============================================================================
Change Over Time Analysis
===============================================================================
Purpose:
    - To track trends, growth, and changes in key metrics over time.
    - For time-series analysis and identifying seasonality.
    - To measure growth or decline over specific periods.

SQL Functions Used:
    - Date Functions: DATEPART(), DATETRUNC(), FORMAT()
    - Aggregate Functions: SUM(), COUNT(), AVG()
===============================================================================
*/
--analysse sales performance over time
-- Quick Date Functions
select 
	date_part('year', order_date) as order_year,
	sum(t.sales_amount) as total_sales,
	count(distinct t.customer_key ) as total_customers,
	sum(t.quantity ) as total_quantity
from gold.fact_sales t 
where t.order_date is not null
group by date_part('year', order_date)
order by order_year 

-- DATETRUNC()
select 
	date_trunc('month', order_date):: DATE as order_date,
	sum(t.sales_amount) as total_sales,
	count(distinct t.customer_key ) as total_customers,
	sum(t.quantity ) as total_quantity
from gold.fact_sales t 
where t.order_date is not null
group by date_trunc('month', order_date)
order by order_date

