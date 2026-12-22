WITH base AS (
    SELECT
        query_name,
        rating / position AS each_quality,
        IF(rating < 3, 1, 0) AS check_poor
    FROM Queries
)

SELECT
    query_name,
    ROUND(SUM(each_quality) / COUNT(query_name), 2) AS quality,
    SUM(check_poor) / COUNT(query_name) * 100 AS poor_query_percentage
FROM base
GROUP BY query_name