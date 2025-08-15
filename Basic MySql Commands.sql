-- Create a Database
CREATE DATABASE UniversityDB;

-- Use the Database
USE UniversityDB;

-- Create Table Students
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    age INT NOT NULL,
    department VARCHAR(50) NOT NULL
);

-- Create Table Courses
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL
);

-- Create Table Enrollments (Relationship Table)
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Insert Data into Students
INSERT INTO Students (name, age, department)
VALUES
('Alice Johnson', 21, 'Computer Science'),
('Bob Smith', 22, 'Software Engineering'),
('Charlie Brown', 20, 'Artificial Intelligence');

-- Insert Data into Courses
INSERT INTO Courses (course_name, credits)
VALUES
('Database Systems', 3),
('Machine Learning', 4),
('Web Development', 3);

-- Insert Data into Enrollments
INSERT INTO Enrollments (student_id, course_id, enrollment_date)
VALUES
(1, 1, '2025-01-15'),
(1, 3, '2025-02-01'),
(2, 2, '2025-01-20'),
(3, 1, '2025-02-10');

-- Select all Students
SELECT * FROM Students;

-- Select all Courses
SELECT * FROM Courses;

-- Select all Enrollments
SELECT * FROM Enrollments;

-- Select Joined Data (Student name with course name)
SELECT s.name AS Student_Name, c.course_name AS Course_Name, e.enrollment_date
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id;