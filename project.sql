CREATE DATABASE StudentDB;
USE StudentDB;

-- Table for storing student information
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    course VARCHAR(50)
);

-- Table for storing marks
CREATE TABLE Marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    subject VARCHAR(50),
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

-- Insert students
INSERT INTO Students (name, age, gender, course)
VALUES 
('Amit Sharma', 20, 'Male', 'Computer Science'),
('Priya Verma', 19, 'Female', 'Information Technology'),
('Rohit Patel', 21, 'Male', 'Electronics'),
('Sneha Gupta', 20, 'Female', 'Computer Science');

-- Insert marks
INSERT INTO Marks (student_id, subject, marks)
VALUES
(1, 'DBMS', 85),
(1, 'OS', 78),
(2, 'DBMS', 92),
(2, 'OS', 88),
(3, 'DBMS', 67),
(3, 'OS', 74),
(4, 'DBMS', 81),
(4, 'OS', 79);

-- Show all students
SELECT * FROM Students;

-- Show marks of each student
SELECT s.name, m.subject, m.marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id;

-- Find average marks per student
SELECT s.name, AVG(m.marks) AS avg_marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.name;

-- Find students with marks greater than 80 in DBMS
SELECT s.name, m.marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
WHERE m.subject = 'DBMS' AND m.marks > 80;

-- Count number of students in each course
SELECT course, COUNT(*) AS total_students
FROM Students
GROUP BY course;

SELECT s.student_id, s.name, s.course, m.subject, m.marks
FROM Students s
INNER JOIN Marks m ON s.student_id = m.student_id;

SELECT s.student_id, s.name, s.course, m.subject, m.marks
FROM Students s
LEFT JOIN Marks m ON s.student_id = m.student_id;

SELECT s.student_id, s.name, s.course, m.subject, m.marks
FROM Students s
RIGHT JOIN Marks m ON s.student_id = m.student_id;
