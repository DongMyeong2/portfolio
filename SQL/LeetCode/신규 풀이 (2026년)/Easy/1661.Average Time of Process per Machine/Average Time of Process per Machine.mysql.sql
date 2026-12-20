WITH base_start AS (
    SELECT
        *
    FROM Activity
    WHERE activity_type = 'start'
), base_end AS (
    SELECT
        *
    FROM Activity
    WHERE activity_type = 'end'
), base AS (
    SELECT
        A.machine_id,
        A.process_id,
        B.timestamp - A.timestamp AS process_time
    FROM base_start AS A JOIN base_end AS B ON A.machine_id = B.machine_id AND A.process_id = B.process_id
)

SELECT
    machine_id,
    ROUND(AVG(process_time), 3) AS processing_time
FROM base
GROUP BY machine_id