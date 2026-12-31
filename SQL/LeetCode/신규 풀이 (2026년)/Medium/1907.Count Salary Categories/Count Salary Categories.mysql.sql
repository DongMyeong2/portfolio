WITH category_name AS (
    SELECT "Low Salary" AS category
    UNION ALL
    SELECT "Average Salary" AS category
    UNION ALL
    SELECT "High Salary" AS category
), base AS (
    SELECT
        CASE
            WHEN income < 20000 THEN "Low Salary"
            WHEN income BETWEEN 20000 AND 50000 THEN "Average Salary"
            WHEN income > 50000 THEN "High Salary"
        END AS category
    FROM Accounts
)

SELECT
    c.category,
    COALESCE(b.accounts_count, 0) AS accounts_count
FROM category_name AS c LEFT JOIN (SELECT category, COUNT(*) AS accounts_count FROM base GROUP BY category) AS b ON c.category = b.category