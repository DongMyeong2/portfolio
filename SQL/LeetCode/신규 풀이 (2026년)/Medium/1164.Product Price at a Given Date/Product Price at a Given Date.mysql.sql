WITH base AS (
    SELECT
        product_id,
        new_price,
        change_date,
        ROW_NUMBER() OVER (PARTITION BY product_id ORDER BY change_date DESC) AS last_day
    FROM Products
    WHERE change_date <= "2019-08-16"
)

SELECT
    i.product_id,
    COALESCE(b.new_price, 10) AS price
FROM (SELECT DISTINCT product_id FROM Products) AS i
    LEFT JOIN (SELECT * FROM base WHERE last_day = 1) AS b ON i.product_id = b.product_id