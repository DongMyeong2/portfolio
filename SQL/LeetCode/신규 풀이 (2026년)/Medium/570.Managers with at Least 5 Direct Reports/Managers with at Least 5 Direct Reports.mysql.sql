SELECT
    E.name
FROM Employee AS E
    INNER JOIN (SELECT managerId FROM Employee GROUP BY managerId HAVING COUNT(managerId) >= 5) AS M ON E.id = M.managerId