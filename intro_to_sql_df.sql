SELECT *
FROM ecd
LIMIT 10;

-- How many counties are represented? How many Companies?

SELECT COUNT(DISTINCT company) AS company_count, COUNT(DISTINCT county) AS county_count
FROM ecd;

-- How many companies did not get ANY Economic Development grants (ed) for any of their projects?

SELECT COUNT(DISTINCT company) AS no_grant_count
FROM ecd
WHERE ed IS NULL;

-- What is the total capital_investment, in millions, when there was a grant received from the fjtap? Call the column fjtap_cap_invest_mil.

SELECT SUM(capital_investment)/1000000 AS fjtap_cap_invest_mil
FROM ecd
WHERE fjtap::numeric > 0;

-- What is the average number of new jobs for each county_tier?

SELECT county_tier, ROUND(AVG(new_jobs), 2) as avg_new_jobs
FROM ecd
GROUP BY county_tier
ORDER BY avg(new_jobs) DESC;

-- How many companies are LLCs? Call this value llc_companies.

SELECT COUNT(DISTINCT company) as llc_companies
FROM ecd
WHERE company ILIKE '%llc%';
