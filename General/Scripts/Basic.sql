SELECT*
FROM company_db.customers


SELECT 
	first_name,
	country,
	score
FROM company_db.customers 



SELECT*
FROM company_db.customers 
WHERE score != 0


SELECT*
FROM company_db.customers 
WHERE country = 'Germany'

-- Data sorting using orderBy

SELECT*
FROM company_db.customers 
ORDER BY score DESC



SELECT*
FROM company_db.customers c 
ORDER BY score ASC


SELECT*
FROM company_db.customers c 
ORDER BY country ASC, score DESC


SELECT
	country,
	SUM(score) total_score,
	COUNT(id)
	
FROM company_db.customers
GROUP BY country

-- HAVING -- filter data after aggregation, used only with GROUP BY

SELECT 
	country,
	SUM(score),
	COUNT(id)
FROM  company_db.customers 
GROUP BY country 
HAVING SUM(score)> 800



/*
 * Find the average score for each country considering only customers with a score not equal to zero and 
 * return only those countries with an average score greater than 430
 */

SELECT
	country,
	AVG(score) AS avg_score
	
FROM company_db.customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 430

-- DISTINCT -- remove duplicates--- can slow down query when apply DISTINCT

-- Return unique list of all countries

SELECT DISTINCT 
	country
FROM company_db.customers




-- Top(Limit) -- restrict number of rows returned

-- Retrieve only 3 customers

SELECT *
FROM company_db.customers
LIMIT 3;


-- RETRIEVE THE top 3 customers with the Highest Score

SELECT *
FROM company_db.customers c 
ORDER BY score DESC
LIMIT 3;

-- RETRIEVE THE LOWEST 2 CUSTOMERS BASED ON THE SCORE
SELECT *
FROM company_db.customers c 
ORDER BY score ASC 
LIMIT 2;

-- Get the two most recent orders

SELECT*
FROM company_db.orders o 
ORDER BY order_date DESC 
LIMIT 2;


-- Execution Order Vs Coding Order
-- Coding order
/*
 * SELECT DISTINCT TOP2
 * 	col1,
 * 	sum(col2
 * LIMIT 2;  --FOR MYSQL
 *FROM TABLE
 *WHERE col =10
 *GROUP BY col1
 *HAVING SUM(Col2) > 30
 *ORDER BY col1 ASC
 *  */

-- Execute Order
/*
 * 1. FROM
 * 2. WHERE
 * 3. GROUP BY
 * 4. HAVING
 * 5. SELECT DISTINCT
 * 6. ORDER BY
 * 7. TOP OR LIMIT
 */


