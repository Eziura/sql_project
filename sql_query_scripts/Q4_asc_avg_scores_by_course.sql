USE devcamp_project;

SELECT
	c.courses_name AS 'Curso',
    AVG(g.grades_score) AS 'Nota media'
FROM grades g
JOIN
	courses c ON c.courses_id = g.grades_courses_id
GROUP BY
	c.courses_name
ORDER BY
	`Nota media` ASC;