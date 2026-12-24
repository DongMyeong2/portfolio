WITH base AS (
    SELECT
        player_id,
        event_date,
        LEAD(event_date) OVER (PARTITION BY player_id ORDER BY event_date) AS next_event_date,
        ROW_NUMBER() OVER (PARTITION BY player_id ORDER BY event_date) AS order_number
    FROM Activity
), base_final AS (
    SELECT
        player_id,
        CASE
            WHEN next_event_date IS NULL THEN 0
            WHEN DATEDIFF(next_event_date, event_date) = 1 THEN 1
            ELSE 0
        END AS check_fraction
    FROM base
    WHERE order_number = 1
)

SELECT
    ROUND(SUM(check_fraction) / COUNT(*), 2) AS fraction
FROM base_final