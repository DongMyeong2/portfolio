SELECT
    P.product_name,
    S.year,
    s.price
FROM Sales AS S JOIN Product AS P ON S.product_id = P.product_id