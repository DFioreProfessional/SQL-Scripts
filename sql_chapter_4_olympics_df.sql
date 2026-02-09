-- Test to ensure validity of data
SELECT *
FROM athletes
LIMIT 10;

-- Q1: How many rows are in the athletes table? How many distinct athlete ids?
-- A: There are 4216 unique athlete ids within the table.

SELECT DISTINCT(COUNT(id))
FROM athletes;

-- Q2: Which years are represented in the summer_games, winter_games, and country_stats tables?
-- All years from 2000 through 2016 are represented between all three tables.

SELECT year
FROM summer_games
UNION
SELECT year
FROM winter_games
UNION
SELECT year::DATE
FROM country_stats;

-- Alternate Option

SELECT DISTINCT summer_games.year, winter_games.year, country_stats.year
FROM summer_games
FULL JOIN winter_games
USING(year)
FULL JOIN country_stats
ON winter_games.year = country_stats.year::date;

-- Q3: How many distinct countries are represented in the countries and country_stats table?
-- A: There are 203 unique country IDs, implying that there are 203 unique countries listed between the two tables.

SELECT COUNT(DISTINCT country), COUNT(DISTINCT country_id)
FROM countries
INNER JOIN country_stats
ON countries.id = country_stats.country_id;

-- Alternative

SELECT COUNT(DISTINCT(country))
FROM countries;

SELECT COUNT(DISTINCT(country_id))
FROM country_stats;

-- Q4: How many distinct events are in the winter_games and summer_games table?
-- A: There are 127 unique events between the winter games and summer games tables.

SELECT COUNT(DISTINCT event)
FROM winter_games;

SELECT COUNT(DISTINCT event)
FROM summer_games;

-- Alternative

SELECT DISTINCT(event)
FROM summer_games 
UNION
SELECT DISTINCT(event)
FROM winter_games;

-- Q5: Count the number of athletes who participated in the summer games for each country. Your output should have country name and number of athletes in their own columns. Did any country have no athletes?
-- A: There were no countries with no athletes.

SELECT country, COUNT(DISTINCT athlete_id) AS total_athletes
FROM countries
LEFT JOIN summer_games
ON countries.id = summer_games.country_id
GROUP BY country
ORDER BY total_athletes;

-- Q6: Write a query to list countries by total bronze medals, with the highest totals at the top and nulls at the bottom. 
-- Adjust the query to only return the country with the most bronze medals. 

SELECT country, SUM(bronze) AS total_bronze
FROM countries
LEFT JOIN summer_games
ON countries.id = summer_games.country_id
GROUP BY country
ORDER BY total_bronze DESC NULLS LAST;

-- Q7: Calculate the average population in the country_stats table for countries in the winter_games. This will require 2 joins.
-- First query gives you country names and the average population
-- Second query returns only countries that participated in the winter_games

SELECT country, AVG(pop_in_millions::NUMERIC) AS avg_pop
FROM winter_games
INNER JOIN countries
ON winter_games.country_id = countries.id
INNER JOIN country_stats
ON countries.id = country_stats.country_id
GROUP BY country
ORDER BY avg_pop DESC;

-- Q8: Identify countries where the population decreased from 2000 to 2006.

SELECT country, a.year, a.pop_in_millions, b.year, b.pop_in_millions
FROM country_stats AS a
INNER JOIN country_stats AS b
ON a.country_id = b.country_id
INNER JOIN countries
ON a.country_id = countries.id
WHERE a.year = '2000-01-01' AND b.year = '2006-01-01'
AND a.pop_in_millions::NUMERIC > b.pop_in_millions::NUMERIC;