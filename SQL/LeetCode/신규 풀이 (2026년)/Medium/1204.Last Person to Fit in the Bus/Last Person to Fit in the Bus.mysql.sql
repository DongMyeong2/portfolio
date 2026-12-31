WITH base AS (
    SELECT
        turn,
        person_name,
        SUM(weight) OVER (ORDER BY turn ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_weight 
    FROM Queue
)

SELECT
    person_name
FROM base
WHERE cumulative_weight <= 1000
ORDER By cumulative_weight DESC
LIMIT 1