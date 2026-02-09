-- TEST DATA
SELECT * FROM ecd;
SELECT * FROM population;
SELECT * FROM unemployment;

-- Find which country had the most months with unemployment rates above the state average:
-- Write a query to calculate the state average unemployment rate.
-- Use this query in the WHERE clause of an outer query to filter for months above the average.
-- Use Select to count the number of months each county was above the average. Which country had the most?

SELECT county, COUNT(period) AS total_months
FROM unemployment
WHERE value > 
			(SELECT AVG(value)
			FROM unemployment)
GROUP BY county
ORDER BY total_months DESC;

-- Find the average number of jobs created for each county based on projects involving the largest capital investment by each company:
    -- Write a query to find each company’s largest capital investment, returning the company name along with the relevant capital investment amount for each.
    -- Use this query in the FROM clause of an outer query, alias it, and join it with the original table.
    -- Use Select * in the outer query to make sure your join worked properly
    -- Adjust the SELECT clause to calculate the average number of jobs created by county.

SELECT company, MAX(capital_investment) AS company_max_invest
FROM ecd
GROUP BY company;


SELECT county, ROUND(AVG(new_jobs), 2) AS total_jobs
FROM (SELECT company, MAX(capital_investment) AS company_max_invest
		FROM ecd
		GROUP BY company) AS max_cap_inv
INNER JOIN ecd
	ON (max_cap_inv.company = ecd.company) 
	AND (max_cap_inv.company_max_invest = ecd.capital_investment)
GROUP BY county
ORDER BY total_jobs DESC;