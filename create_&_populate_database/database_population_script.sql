USE devcamp_project;

INSERT INTO students (students_name)
VALUES 
	('Ane'),
    ('Aketza'),
    ('Julen'),
    ('Aitor'),
    ('Sara'),
    ('Marcos'),
    ('Iratxe'),
    ('Aitziber'),
    ('Lidia'),
    ('Iker');
    
INSERT INTO professors (professors_name)
VALUES 
    ('Maitane'),
    ('Sonia'),
    ('Jorge');

INSERT INTO courses (courses_professors_id, courses_name)
VALUES
	(1, 'Python'),
    (2, 'JavaScript'),
    (3, 'HTML'),
    (3, 'CSS');

INSERT INTO grades (grades_students_id, grades_courses_id, grades_score)
VALUES
	(1, 1, 10),
    (4, 1, 8),
    (5, 1, 7),
    (6, 1, 6),
    (7, 1, 4),
    (8, 1, 8),
    (9, 1, 6),
    (10, 1, 3),
	(1, 2, 9),
    (2, 2, 8),
    (3, 2, 6),
    (4, 2, 8),
    (5, 2, 7),
    (9, 2, 6),
    (10, 2, 5),
    (1, 3, 10),
    (2, 3, 10),
    (3, 3, 9),
    (4, 3, 5),
    (5, 3, 7),
    (6, 3, 6),
    (7, 3, 4),
    (8, 3, 8),
    (9, 3, 4),
    (2, 4, 9),
    (3, 4, 7),
    (4, 4, 6),
    (5, 4, 5),
    (6, 4, 4),
    (8, 4, 7),
    (9, 4, 6),
    (10, 4, 5);