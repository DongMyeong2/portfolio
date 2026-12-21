WITH base AS (
    SELECT
        *
    FROM Subjects AS S
        CROSS JOIN (SELECT DISTINCT student_id FROM Students) AS I
), final AS (
    SELECT
        B.student_id,
        B.subject_name,
        COALESCE(attended_exams, 0) AS attended_exams
    FROM base AS B
        LEFT JOIN (SELECT student_id, subject_name, COUNT(*) AS attended_exams FROM Examinations GROUP BY student_id, subject_name) AS E ON B.student_id = E.student_id AND B.subject_name = E.subject_name
)

SELECT
    S.student_id,
    S.student_name,
    F.subject_name,
    F.attended_exams
FROM Students AS S JOIN final AS F ON S.student_id = F.student_id
ORDER BY S.student_id, F.subject_name