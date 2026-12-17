SELECT 
	country, 
	SUM(score) AS total_score,
	COUNT(customer_id) AS total_customers
FROM Sales_DB.dbo.customer_data
GROUP BY country