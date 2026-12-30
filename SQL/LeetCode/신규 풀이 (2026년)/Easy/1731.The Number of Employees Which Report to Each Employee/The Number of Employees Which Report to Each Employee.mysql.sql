WITH base AS (
    SELECT
        reports_to AS employee_id,
        COUNT(reports_to) AS reports_count,
        ROUND(AVG(age)) AS average_age
    FROM Employees
    GROUP BY reports_to
)

SELECT
    e.employee_id,
    e.name,
    b.reports_count,
    b.average_age
FROM Employees AS e INNER JOIN base AS b ON e.employee_id = b.employee_id
ORDER BY e.employee_id