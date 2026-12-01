
-- ============================================================================
-- Week 1 SQL Exploratory Analysis: WHO Life Expectancy Dataset
-- ============================================================================

-- Query 1: Top 10 countries with the highest average life expectancy
SELECT Country, AVG("Life expectancy") AS avg_life_expectancy 
FROM life_expectancy_data 
GROUP BY Country 
ORDER BY avg_life_expectancy DESC 
LIMIT 10;

-- Query 2: Year-over-year life expectancy trend for 3 selected countries
SELECT Country, Year, "Life expectancy" 
FROM life_expectancy_data 
WHERE Country IN ('India', 'United States of America', 'Japan') 
ORDER BY Country, Year;

-- Query 3: Average life expectancy grouped by status (Developed vs Developing)
SELECT Status, AVG("Life expectancy") AS avg_life_expectancy 
FROM life_expectancy_data 
GROUP BY Status;

-- Query 4a: Top 10 countries with the highest average years of schooling
SELECT Country, AVG(Schooling) AS avg_schooling 
FROM life_expectancy_data 
GROUP BY Country 
ORDER BY avg_schooling DESC 
LIMIT 10;

-- Query 4b: Bottom 10 countries with the lowest average years of schooling
SELECT Country, AVG(Schooling) AS avg_schooling 
FROM life_expectancy_data 
GROUP BY Country 
ORDER BY avg_schooling ASC 
LIMIT 10;

-- Query 5: Average schooling vs. average life expectancy, grouped by country
SELECT Country, 
       AVG(Schooling) AS avg_schooling, 
       AVG("Life expectancy") AS avg_life_expectancy 
FROM life_expectancy_data 
GROUP BY Country 
ORDER BY avg_schooling DESC;

-- Query 6: Top 5 countries by GDP, alongside their life expectancy
SELECT Country, 
       MAX(GDP) AS max_gdp, 
       AVG("Life expectancy") AS avg_life_expectancy 
FROM life_expectancy_data 
GROUP BY Country 
ORDER BY max_gdp DESC 
LIMIT 5;

-- Query 7: The year with the biggest jump in global average life expectancy
WITH yearly_avg AS (
    SELECT Year, AVG("Life expectancy") AS global_avg
    FROM life_expectancy_data
    GROUP BY Year
),
yearly_diff AS (
    SELECT Year, 
           global_avg,
           global_avg - LAG(global_avg, 1) OVER (ORDER BY Year) AS expectancy_jump
    FROM yearly_avg
)
SELECT Year, global_avg, expectancy_jump
FROM yearly_diff
ORDER BY expectancy_jump DESC
LIMIT 1;

-- Query 8: Countries with immunization coverage below 50%, with their life expectancy
SELECT Country, Year, "Hepatitis B", "Life expectancy"
FROM life_expectancy_data
WHERE "Hepatitis B" < 50
ORDER BY "Hepatitis B" ASC;

-- Query 9: Income-group level averages based on Income composition of resources
SELECT 
    CASE 
        WHEN "Income composition of resources" < 0.5 THEN 'Low Income'
        WHEN "Income composition of resources" BETWEEN 0.5 AND 0.8 THEN 'Medium Income'
        ELSE 'High Income'
    END AS income_group,
    AVG("Life expectancy") AS avg_life_expectancy,
    AVG(GDP) AS avg_gdp
FROM life_expectancy_data
GROUP BY income_group
ORDER BY avg_life_expectancy DESC;

-- Query 10 (Open-ended): Relationship between Adult Mortality and Life Expectancy
SELECT Country, 
       AVG("Adult Mortality") AS avg_adult_mortality, 
       AVG("Life expectancy") AS avg_life_expectancy
FROM life_expectancy_data
GROUP BY Country
ORDER BY avg_adult_mortality ASC
LIMIT 10;