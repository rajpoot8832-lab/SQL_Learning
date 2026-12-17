/* Find the average score for each country
 * considering only customers with a score not equal to 0
 * and return only those countries with an average score greater than 75
 */


SELECT 
	country,
	AVG(score) AS avg_score
FROM Sales_DB.dbo.customer_data
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 70

/*DISTINCT 
 * Key word
 */
SELECT DISTINCT country
FROM Sales_DB.dbo.customer_data

/*TOP 
key word
*/
SELECT TOP 5 *
FROM Sales_DB.dbo.customer_data

--Rtrieve the Top 3 customers with the highest scores
SELECT  TOP 3*
FROM Sales_DB.dbo.customer_data
ORDER BY score DESC
-- OEDER BY score ASC--for lowest score
