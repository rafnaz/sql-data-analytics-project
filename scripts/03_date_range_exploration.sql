/*
===============================================================================
Date Range Exploration
===============================================================================
Purpose:
    - To determine the temporal boundaries of key data points.
    - To understand the range of historical data.

SQL Functions Used:
    - MIN(), MAX(), DATEDIFF()
===============================================================================
*/

-- Determine the first and last order date and the total duration in months
select
	MIN(order_date) as first_order_date, 
	max(order_date) as last_order_date ,
	(
		extract(year from age(max(t.order_date), min(t.order_date))) * 12
		+ extract(month from age(max(t.order_date), min(t.order_date)))
	) :: int as order_range_months
from gold.fact_sales t 



--Find the youngest and oldest customer based on birthdate
select  
	min(birthdate) as oldest_birthdate,
	max(birthdate) as youngest_birthdate,
	extract(year from age(current_date, min(birthdate))) :: int as age_oldest,
	extract(year from age(current_date, max(birthdate))) :: int as age_youngest
from gold.dim_customers dc 










