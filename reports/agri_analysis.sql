CREATE TABLE  crop_production (
    state_name VARCHAR(100),
    district_name VARCHAR(100),
    crop_year INTEGER,
    season VARCHAR(50),
    crop VARCHAR(100),
    area float,
    production float,
    yield float
);

SELECT * FROM crop_production;

ALTER TABLE crop_production
ADD COLUMN production_status VARCHAR(50);


SELECT *
FROM crop_production
LIMIT 10;

SELECT COUNT(*)
FROM crop_production;

SELECT COUNT(*)
FROM crop_production
WHERE production IS NULL;

--top 10 crop-producing states

SELECT
    state_name,
    SUM(production) AS total_production
FROM crop_production
GROUP BY state_name
ORDER BY total_production DESC
LIMIT 10;

--top 10 crops by production

SELECT
    crop,
    SUM(production) AS total_production
FROM crop_production
GROUP BY crop
ORDER BY total_production DESC
LIMIT 10;

--crops have the highest average yield
SELECT
    crop,
    AVG(yield) AS average_yield
FROM crop_production
GROUP BY crop
HAVING COUNT(yield) >= 30
ORDER BY average_yield DESC
LIMIT 10;

--states cultivate the largest area
SELECT
    state_name,
    SUM(area) AS total_area
FROM crop_production
GROUP BY state_name
ORDER BY total_area DESC
LIMIT 10;

--seasons contribute the most production

SELECT
    season,
    SUM(production) AS total_production
FROM crop_production
GROUP BY season
ORDER BY total_production DESC;

--crop production changed over the years
SELECT
    crop_year,
    SUM(production) AS total_production
FROM crop_production
GROUP BY crop_year
ORDER BY crop_year;

--crops have declining production

WITH yearly_production AS (
    SELECT
        crop,
        crop_year,
        SUM(production) AS total_production
    FROM crop_production
    GROUP BY crop, crop_year
),
ranked AS (
    SELECT
        crop,
        crop_year,
        total_production,
        ROW_NUMBER() OVER (
            PARTITION BY crop
            ORDER BY crop_year ASC
        ) AS first_rank,
        ROW_NUMBER() OVER (
            PARTITION BY crop
            ORDER BY crop_year DESC
        ) AS last_rank
    FROM yearly_production
)
SELECT
    crop,
    MAX(CASE WHEN first_rank = 1
        THEN crop_year END) AS first_year,
    MAX(CASE WHEN first_rank = 1
        THEN total_production END) AS first_production,
    MAX(CASE WHEN last_rank = 1
        THEN crop_year END) AS last_year,
    MAX(CASE WHEN last_rank = 1
        THEN total_production END) AS last_production
FROM ranked
GROUP BY crop
HAVING COUNT(*) >= 2
ORDER BY (
    MAX(CASE WHEN last_rank = 1
        THEN total_production END) -
    MAX(CASE WHEN first_rank = 1
        THEN total_production END)
) ASC;


--crops are cultivated in Maharashtra

SELECT DISTINCT
    crop
FROM crop_production
WHERE state_name = 'Maharashtra'
ORDER BY crop;

--districts have the highest Jowar production in Maharashtra
SELECT
    district_name,
    SUM(production) AS total_production
FROM crop_production
WHERE state_name = 'Maharashtra'
AND crop = 'Jowar'
GROUP BY district_name
ORDER BY total_production DESC
LIMIT 10;

--Compare Kharif and Rabi production for selected crops
SELECT
    crop,
    season,
    SUM(production) AS total_production,
    SUM(area) AS total_area,
    SUM(production) / NULLIF(SUM(area), 0)
        AS weighted_yield
FROM crop_production
WHERE season IN ('Kharif', 'Rabi')
GROUP BY crop, season
ORDER BY crop, season;