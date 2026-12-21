WITH total_action_count AS (
    SELECT
        user_id,
        COUNT(*) AS total_cnt
    FROM Confirmations
    GROUP BY user_id
), confirmed_action_count AS (
    SELECT
        user_id,
        COUNT(*) AS confirmed_cnt
    FROM Confirmations
    WHERE action = "confirmed"
    GROUP BY user_id
), cal AS (
    SELECT
        T.user_id,
        ROUND((COALESCE(C.confirmed_cnt, 0) / T.total_cnt), 2) AS confirmation_rate
    FROM total_action_count AS T LEFT JOIN confirmed_action_count AS C ON T.user_id = C.user_id
)

SELECT
    S.user_id,
    COALESCE(confirmation_rate, 0) AS confirmation_rate
FROM Signups AS S LEFT JOIN cal AS C ON S.user_id = C.user_id