WITH base AS (
    SELECT
        DISTINCT
            teacher_id, subject_id
    FROM Teacher
)

SELECT 
    teacher_id,
    COUNT(*) AS cnt
FROM base
GROUP BY teacher_id