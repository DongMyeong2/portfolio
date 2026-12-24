WITH base_total AS (
    SELECT 
        DATE_FORMAT(trans_date, "%Y-%m") AS `month`,
        country,
        COUNT(*) AS trans_count,
        SUM(amount) AS trans_total_amount
    FROM Transactions
    GROUP BY DATE_FORMAT(trans_date, "%Y-%m"), country
), base_approved AS (
    SELECT 
        DATE_FORMAT(trans_date, "%Y-%m") AS `month`,
        country,
        COUNT(*) AS approved_count,
        SUM(amount) AS approved_total_amount
    FROM Transactions
    WHERE state = "approved"
    GROUP BY DATE_FORMAT(trans_date, "%Y-%m"), country
)

SELECT
    t.month,
    t.country,
    t.trans_count,
    COALESCE(a.approved_count, 0) AS approved_count,
    t.trans_total_amount,
    COALESCE(a.approved_total_amount, 0) AS approved_total_amount
FROM base_total AS t LEFT JOIN base_approved AS a ON t.month = a.month AND t.country <=> a.country