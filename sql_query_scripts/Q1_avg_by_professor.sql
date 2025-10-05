USE devcamp_project;

SELECT
	p.professors_name AS 'Profesor',
    AVG(g.grades_score) AS 'Nota media'
FROM grades g
JOIN
    courses c ON g.grades_courses_id = c.courses_id
JOIN
    professors p ON c.courses_professors_id = p.professors_id
GROUP BY p.professors_name
ORDER BY `Nota media` DESC;