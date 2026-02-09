-- CASE Statements

SELECT *
FROM ecd
LIMIT 10;

-- Population Categorization: Using the population table, write a query that selects the country, 2017 population, and uses a case statement to characterize the 2017 population (call this pop_category) according to the following business rule:

SELECT county, population,
CASE 
	WHEN population >= 500000 THEN 'high_population'
	WHEN population > 100000 AND population < 500000 THEN 'medium_population'
	WHEN population <= 100000 THEN 'low_population'
END AS pop_category
FROM population
WHERE year = 2017;

-- Startup Classification: Write a query that selects the company, landed date, number of new jobs, and a case statement to classify observations (rows) in the table where the project type is New Startup according to the following business rule:

SELECT company, landed, new_jobs,
	CASE
		WHEN new_jobs < 50 THEN 'small_startup'
		WHEN new_jobs BETWEEN 50 AND 100 THEN 'midsize_startup'
		WHEN new_jobs > 100 THEN 'large_startup'
	END AS startup_size_category
FROM ecd
WHERE project_type ILIKE 'New Startup';

-- Total Population Comparison: Write a query using the population table to find the total population for 2010 and 2017, labeled as total_pop_2010 and total_pop_2017.

SELECT SUM(population) AS total_pop_2010
FROM population
WHERE year = 2010;

SELECT SUM(population) AS total_pop_2017
FROM population
WHERE year = 2017;

SELECT
	SUM(CASE WHEN year = 2010 THEN population END) AS total_pop_2010,
	SUM(CASE WHEN year = 2017 THEN population END) AS total_pop_2017
FROM population;