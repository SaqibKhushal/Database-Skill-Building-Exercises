-- Create Database
CREATE DATABASE CompanyDB;
USE CompanyDB;

-- Create Table Employees with Numeric, String, Date & Time Data Types
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,           -- Numeric
    emp_name VARCHAR(50) NOT NULL,                   -- String
    salary DECIMAL(10,2) NOT NULL,                   -- Numeric with precision
    bonus FLOAT,                                     -- Numeric (float)
    rating DOUBLE,                                   -- Numeric (double)
    joining_date DATE NOT NULL,                      -- Date
    last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP,  -- Date & Time
    working_hours TIME,                              -- Time
    profile_text TEXT,                               -- String (long text)
    profile_picture BLOB                             -- Binary Large Object
);

-- Insert Sample Data
INSERT INTO Employees 
(emp_name, salary, bonus, rating, joining_date, working_hours, profile_text, profile_picture)
VALUES
('Alice Johnson', 55000.75, 2500.50, 4.8, '2023-02-15', '09:00:00', 'Experienced backend developer.', NULL),
('Bob Smith', 48000.00, 1500.00, 4.5, '2022-11-20', '08:30:00', 'Specialist in AI and ML.', NULL),
('Charlie Brown', 60000.25, 3000.00, 4.9, '2021-07-10', '09:15:00', 'Expert in IoT systems.', NULL);

-- Retrieve All Data
SELECT * FROM Employees;

-- Retrieve Employees with Salary > 50000
SELECT emp_name, salary FROM Employees
WHERE salary > 50000;

-- Retrieve Employees Joined in 2023
SELECT emp_name, joining_date FROM Employees
WHERE YEAR(joining_date) = 2023;

-- Calculate Average Salary
SELECT AVG(salary) AS avg_salary FROM Employees;