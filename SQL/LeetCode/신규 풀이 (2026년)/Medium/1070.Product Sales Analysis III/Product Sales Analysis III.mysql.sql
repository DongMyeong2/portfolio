WITH base AS (
    SELECT
        *,
        RANK() OVER (PARTITION BY product_id ORDER BY year) AS find_first_year
    FROM Sales
)

SELECT
    product_id,
    year AS first_year,
    quantity,
    price
FROM base
WHERE find_first_year = 1