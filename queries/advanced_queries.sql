-- Top scorer in each subject
SELECT sub.subject_name, s.name, MAX(m.marks)
FROM marks m
JOIN students s ON m.student_id = s.student_id
JOIN subjects sub ON m.subject_id = sub.subject_id
GROUP BY sub.subject_id;
