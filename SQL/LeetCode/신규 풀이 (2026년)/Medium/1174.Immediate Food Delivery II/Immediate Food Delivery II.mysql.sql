WITH base AS (
    SELECT
        *,
        IF(order_date = customer_pref_delivery_date, 1, 0) AS check_immediate,
        ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date) AS order_number
    FROM Delivery 
)

SELECT
    (SUM(check_immediate) / COUNT(customer_id)) * 100 AS immediate_percentage
FROM base
WHERE order_number = 1