-- Create Employees table
CREATE TABLE Employees (
    ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Salary DECIMAL(10, 2)
);

-- Insert sample data
INSERT INTO Employees VALUES
(1, 'Alice', 75000),
(2, 'Bob', 65000),
(3, 'Charlie', 85000),
(4, 'Diana', 60000),
(5, 'Ethan', 90000);

-- Select top 3 highest paid employees
SELECT * FROM Employees
ORDER BY Salary DESC
LIMIT 3;