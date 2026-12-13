/*
===============================================================================
Part-to-Whole Analysis
===============================================================================
Purpose:
    - To find the proportion of each part relative to the whole.
    - To see which categories contribute the most to overall sales.

SQL Functions Used:
    - SUM(): Aggregates values per category.
    - Window Functions: SUM() OVER() for the overall total.
===============================================================================
*/


--which category contribute to most overall sales
with category_sales as (
select 
	dp.category ,
	 sum(t.sales_amount ) as total_sales
from gold.fact_sales t  
left join gold.dim_products dp 
on t.product_key = dp.product_key 
group by category 
)
select 
	category,
	total_sales,
	sum(total_sales ) over() as overall_sales,
	concat(round((total_sales / sum(total_sales) over())* 100,2),'%') as percentage_of_total
from category_sales 
order by total_sales desc