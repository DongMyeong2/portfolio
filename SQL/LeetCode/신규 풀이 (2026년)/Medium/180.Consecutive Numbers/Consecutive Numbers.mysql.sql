SELECT
    DISTINCT
        num AS ConsecutiveNums 
FROM (
    SELECT
        num,
        LEAD(num, 1, null) OVER() first_lead_num,
        LEAD(num, 2, null) OVER() second_lead_num
    FROM Logs
) AS base
WHERE num = first_lead_num AND num = second_lead_num