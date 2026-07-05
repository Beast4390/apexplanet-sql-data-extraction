-- 1
SELECT * FROM covid19_cleaned;

-- 2
SELECT *
FROM covid19_cleaned
LIMIT 10;

-- 3
SELECT *
FROM covid19_cleaned
ORDER BY Confirmed DESC;

-- 4
SELECT *
FROM covid19_cleaned
WHERE Confirmed > 100000;

-- 5
SELECT COUNT(*)
FROM covid19_cleaned;

-- 6
SELECT SUM(Confirmed)
FROM covid19_cleaned;

-- 7
SELECT AVG(Deaths)
FROM covid19_cleaned;

-- 8
SELECT MAX(Recovered)
FROM covid19_cleaned;

-- 9
SELECT MIN(Deaths)
FROM covid19_cleaned;

-- 10
SELECT `WHO Region`,
COUNT(*) AS country_count
FROM covid19_cleaned
GROUP BY `WHO Region`;
-- 11
SELECT `WHO Region`,
SUM(Confirmed) AS total_cases
FROM covid19_cleaned
GROUP BY `WHO Region`;

-- 12
SELECT `WHO Region`,
SUM(Deaths) AS total_deaths
FROM covid19_cleaned
GROUP BY `WHO Region`;

-- 13
SELECT *
FROM covid19_cleaned
WHERE Confirmed >
(
SELECT AVG(Confirmed)
FROM covid19_cleaned
);

-- 14
SELECT Country_Region,
Confirmed
FROM covid19_cleaned
ORDER BY Confirmed DESC
LIMIT 10;

-- 15
SELECT Country_Region,
Deaths
FROM covid19_cleaned
ORDER BY Deaths DESC
LIMIT 10;

-- 16
SELECT Country_Region,
Recovered
FROM covid19_cleaned
ORDER BY Recovered DESC
LIMIT 10;

-- 17
SELECT Country_Region,
Confirmed,
RANK() OVER(
ORDER BY Confirmed DESC
) AS country_rank
FROM covid19_cleaned;

-- 18
SELECT Country_Region,
Confirmed,
ROW_NUMBER() OVER(
ORDER BY Confirmed DESC
) AS row_num
FROM covid19_cleaned;

-- 19
SELECT Country_Region,
`WHO Region`
FROM covid19_cleaned
ORDER BY `WHO Region`;

-- 20
SELECT *
FROM covid19_cleaned
WHERE Deaths > 10000;

