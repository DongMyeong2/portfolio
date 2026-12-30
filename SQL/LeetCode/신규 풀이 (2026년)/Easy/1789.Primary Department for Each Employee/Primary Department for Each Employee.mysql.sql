SELECT
    employee_id,
    department_id
FROM (
    SELECT
        employee_id,
        department_id,
        COUNT(employee_id) OVER (PARTITION BY employee_id) AS check_primary
    FROM Employee
) AS `check`
WHERE check_primary = 1

UNION ALL

SELECT
    employee_id,
    department_id
FROM Employee
WHERE primary_flag = "Y"