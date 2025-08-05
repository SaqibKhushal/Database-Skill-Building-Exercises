-- Create Students table
CREATE TABLE Students (
    ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Department VARCHAR(50)
);

-- Insert sample data
INSERT INTO Students VALUES
(1, 'Ayesha', 'CS'),
(2, 'Bilal', 'CS'),
(3, 'Hira', 'EE'),
(4, 'Zain', 'BBA'),
(5, 'Sana', 'CS'),
(6, 'Ahmed', 'EE');

-- Count number of students in each department
SELECT Department, COUNT(*) AS Total_Students
FROM Students
GROUP BY Department;