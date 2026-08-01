-- Create Database
CREATE DATABASE StudentDB;

USE StudentDB;

-- Create Table
CREATE TABLE Students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50),
    marks INT
);

-- Insert Data
INSERT INTO Students VALUES
(1,'Sonali',21,'Mathura',89),
(2,'Rahul',22,'Delhi',75),
(3,'Aman',20,'Agra',91),
(4,'Priya',21,'Delhi',82),
(5,'Neha',23,'Mathura',95);

-- View Data
SELECT * FROM Students;

-- WHERE
SELECT * FROM Students
WHERE marks > 80;

-- ORDER BY
SELECT * FROM Students
ORDER BY marks DESC;

-- DISTINCT
SELECT DISTINCT city
FROM Students;

-- Aggregate Functions
SELECT COUNT(*) AS Total_Students FROM Students;
SELECT MAX(marks) AS Highest_Marks FROM Students;
SELECT MIN(marks) AS Lowest_Marks FROM Students;
SELECT AVG(marks) AS Average_Marks FROM Students;

-- GROUP BY
SELECT city, COUNT(*) AS Total
FROM Students
GROUP BY city;

-- HAVING
SELECT city, AVG(marks) AS AvgMarks
FROM Students
GROUP BY city
HAVING AVG(marks) > 80;

-- UPDATE
UPDATE Students
SET marks = 90
WHERE id = 2;

-- DELETE
DELETE FROM Students
WHERE id = 5;

-- Create Courses Table
CREATE TABLE Courses(
    id INT,
    course_name VARCHAR(50)
);

INSERT INTO Courses VALUES
(1,'Java'),
(2,'SQL'),
(3,'React'),
(4,'Python');

-- INNER JOIN
SELECT s.name, c.course_name
FROM Students s
INNER JOIN Courses c
ON s.id = c.id;

-- LEFT JOIN
SELECT s.name, c.course_name
FROM Students s
LEFT JOIN Courses c
ON s.id = c.id;

-- Subquery
SELECT *
FROM Students
WHERE marks >
(
    SELECT AVG(marks)
    FROM Students
);
