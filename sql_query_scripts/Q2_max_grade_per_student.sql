USE devcamp_project;

SELECT
    s.students_name AS 'Estudiante',
    MAX(g.grades_score) AS 'Mejor nota'
FROM
    grades g
JOIN
    students s ON g.grades_students_id = s.students_id
GROUP BY
    s.students_name;
