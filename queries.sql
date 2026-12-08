-- QUERY 1: Count businesses by city

SELECT
    city,
    COUNT(*) AS total_businesses
FROM businesses
GROUP BY city
ORDER BY city;

-- QUERY 2: Count businesses by industry

SELECT
    industry,
    COUNT(*) AS total_businesses
FROM businesses
GROUP BY industry
ORDER BY industry;

-- QUERY 3: Find businesses with missing websites

SELECT
    business_id,
    business_name,
    city
FROM businesses
WHERE website IS NULL;

-- QUERY 4: Count observations by source

SELECT
    source_name,
    COUNT(*) AS total_observations
FROM source_observations
GROUP BY source_name
ORDER BY source_name;

-- QUERY 5: Join businesses with source observations

SELECT
    b.business_id,
    b.business_name,
    b.city,
    o.source_name,
    o.source_url,
    o.observed_at
FROM businesses AS b
INNER JOIN source_observations AS o
    ON b.business_id = o.business_id
ORDER BY b.business_id;
