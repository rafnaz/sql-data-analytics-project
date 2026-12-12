/*
===============================================================================
Dimensions Exploration
===============================================================================
Purpose:
    - To explore the structure of dimension tables.

SQL Functions Used:
    - DISTINCT
    - ORDER BY
===============================================================================
*/

-- Retrieve a list of unique countries from which customers originate
SELECT DISTINCT
    country
FROM gold.dim_customers
ORDER BY country;

--explore all categories "The major divisions"
select distinct 
	category, 
	subcategory, 
	product_name, 
	count(dp.product_name ) over() as total_products 
from gold.dim_products dp 
order by 1, 2, 3