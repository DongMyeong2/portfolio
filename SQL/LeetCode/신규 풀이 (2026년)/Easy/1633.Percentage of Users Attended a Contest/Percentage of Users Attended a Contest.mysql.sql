SELECT
    contest_id,
    COUNT(DISTINCT user_id) / (SELECT COUNT(DISTINCT user_id) FROM Users) * 100 AS percentage
FROM Register
GROUP BY contest_id
ORDER BY percentage DESC, contest_id