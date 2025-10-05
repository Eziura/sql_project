USE devcamp_project;

SELECT
    c.courses_name AS 'Curso',
    s.students_name AS 'Estudiante'
FROM
    grades g
JOIN
    courses c ON g.grades_courses_id = c.courses_id
JOIN
    students s ON g.grades_students_id = s.students_id
ORDER BY
    c.courses_name ASC,
    s.students_name ASC;