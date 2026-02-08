DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS subjects;
DROP TABLE IF EXISTS marks;

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    class INTEGER,
    city TEXT
);

CREATE TABLE subjects (
    subject_id INTEGER PRIMARY KEY,
    subject_name TEXT
);

CREATE TABLE marks (
    mark_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    subject_id INTEGER,
    marks INTEGER,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);

INSERT INTO students VALUES
(1,'Arun',9,'Chennai'),
(2,'Kumar',9,'Madurai'),
(3,'Priya',9,'Coimbatore');

INSERT INTO subjects VALUES
(1,'Maths'),
(2,'Science'),
(3,'English');

INSERT INTO marks VALUES
(1,1,1,85),
(2,1,2,90),
(3,2,1,78),
(4,3,3,88);
