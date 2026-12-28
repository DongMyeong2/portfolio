WITH base AS (
    SELECT
        DISTINCT
            num,
            COUNT(*) OVER (PARTITION BY num) AS is_single
    FROM MyNumbers

    UNION ALL

    SELECT null AS num, 1 AS is_single
)

SELECT
    num
FROM base
WHERE is_single = 1
ORDER BY num DESC
LiMIT 1