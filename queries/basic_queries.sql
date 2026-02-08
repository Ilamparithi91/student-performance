-- View all students
SELECT * FROM students;

-- Students scoring above 80
SELECT s.name, m.marks
FROM students s
JOIN marks m ON s.student_id = m.student_id
WHERE m.marks > 80;
