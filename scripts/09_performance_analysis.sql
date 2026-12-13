/*
===============================================================================
Performance Analysis (Year-over-Year, Month-over-Month)
===============================================================================
Purpose:
    - To measure the performance of products, customers, or regions over time.
    - For benchmarking and identifying high-performing entities.
    - To track yearly trends and growth.

SQL Functions Used:
    - LAG(): Accesses data from previous rows.
    - AVG() OVER(): Computes average values within partitions.
    - CASE: Defines conditional logic for trend analysis.
===============================================================================
*/


--Analyaze the yearly perfomrance of products by comapring each products sales to both
--it's average sales performance and the previous year sales.

with yearly_product_sales as 
(
select 
	date_trunc('year', order_date):: date as order_year,
	dp.product_name  ,
	sum(t.sales_amount ) as current_sales
from gold.fact_sales t 
left join gold.dim_products dp 
on t.product_key = dp.product_key 
where t.order_date is not null
group by date_trunc('year', order_date), dp.product_name 
order by date_trunc('year', order_date)
)
select 
	order_year,
	product_name,
	current_sales,
	AVG(current_sales) over(partition by product_name) as avg_sales,
	current_sales - AVG(current_sales) over(partition by product_name) as diff_avg,
	case when current_sales - AVG(current_sales) over(partition by product_name) < 0 then 'Below_Average'
		 when current_sales - AVG(current_sales) over(partition by product_name) > 0 then 'Above Average'
		 else 'Average' 
	end as Average_Change,
	--year-over-year analysis 
	lag(current_sales) over(partition by product_name order by order_year) as prev_year_sale,
	current_sales - lag(current_sales) over(partition by product_name order by order_year) as diff_py,
	case when current_sales - lag(current_sales) over(partition by product_name order by order_year) < 0 then 'Decrease'
		 when current_sales - lag(current_sales) over(partition by product_name order by order_year) > 0 then 'Increase'
		 else 'No Change' 
	end as py_change
from yearly_product_sales
order by product_name, order_year










