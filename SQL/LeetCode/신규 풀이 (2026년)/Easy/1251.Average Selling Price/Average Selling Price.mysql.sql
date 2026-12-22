WITH base AS (
    SELECT
        P.product_id,
        U.purchase_date,
        P.price,
        U.units,
        COALESCE(P.price * U.units, 0) AS total_price
    FROM Prices AS P LEFT JOIN UnitsSold AS U ON P.product_id = U.product_id
    WHERE U.purchase_date BETWEEN P.start_date AND P.end_date
)

SELECT
    P.product_id,
    CASE
        WHEN B.product_id IS NULL THEN 0
        WHEN SUM(B.units) IS NULL THEN 0
        WHEN SUM(B.total_price) = 0 THEN 0
        ELSE ROUND(SUM(B.total_price) / SUM(B.units), 2)
    END AS average_price
FROM (SELECT DISTINCT product_id FROM Prices) AS P LEFT JOIN base AS B ON P.product_id = B.product_id
GROUP BY P.product_id