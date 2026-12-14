SELECT s.name AS student_name, c.title AS course_name
FROM students AS s
JOIN enrollments AS e ON s.id = e.student_id
JOIN courses AS c ON e.course_id = c.id
WHERE e.status = 'active' AND c.title = 'PostgreSQL'
ORDER BY s.id, e.id;