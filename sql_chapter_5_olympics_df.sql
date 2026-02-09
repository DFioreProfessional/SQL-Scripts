-- Test to confirm validity of data

SELECT *
FROM athletes
LIMIT 10;

-- Q1: Find athletes from Summer or Winter Games. 
-- Write a query to list all athlete names who participated in the Summer or Winter Olympics. Ensure no duplicates appear in the final table using a set theory clause.

SELECT name
FROM winter_Games
INNER JOIN athletes
ON winter_games.athlete_id = athletes.id
UNION
SELECT name
FROM summer_games
INNER JOIN athletes
ON summer_games.athlete_id = athletes.id;

-- Q2: Find countries participating in both games:
-- Write a query to retrieve country_id and country_name for countries in the Summer Olympics.
-- Add a JOIN to include the country’s 2016 population and exclude the country_id from the SELECT statement.
-- Repeat the process for the Winter Olympics.
-- Use a set theory clause to combine the results.

SELECT country, pop_in_millions
FROM summer_games AS sg
LEFT JOIN countries AS co
ON sg.country_id = co.id
LEFT JOIN country_stats AS cs
USING(country_id)
WHERE EXTRACT(YEAR FROM cs.year::date) = 2016
INTERSECT
SELECT country, pop_in_millions
FROM winter_games AS wg
LEFT JOIN countries AS co
ON wg.country_id = co.id
LEFT JOIN country_stats AS cs
USING(country_id)
WHERE EXTRACT(YEAR FROM cs.year::date) = 2016;

-- Q3: Identify countries exclusive to the Summer Olympics
-- Return the country_name and region for countries present in the countries table but not in the winter_games table.
-- (Hint: Use a set theory clause where the top query doesn’t involve a JOIN, but the bottom query does.)

SELECT DISTINCT country, region
FROM countries
EXCEPT
SELECT country, region
FROM winter_games
LEFT JOIN countries
ON winter_games.country_id = countries.id;