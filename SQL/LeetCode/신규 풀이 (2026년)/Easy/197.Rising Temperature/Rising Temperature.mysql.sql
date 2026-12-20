SELECT 
    id
FROM (
    SELECT
        *,
        IF(DATE_SUB(recordDate, INTERVAL 1 DAY) = LAG(recordDate) OVER (ORDER BY recordDate), LAG(temperature) OVER (ORDER BY recordDate), null) AS yesterday_temperature
    FROM Weather
) AS Base
WHERE temperature > yesterday_temperature