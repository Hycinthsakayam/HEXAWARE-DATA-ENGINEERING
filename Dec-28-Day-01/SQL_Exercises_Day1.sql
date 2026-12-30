-- Hexaware Data Engineering Training
-- Date: 28 December 2026
-- Day 1: Employee Management System (MS SQL Server)

-- 1. CREATE DATABASE AND TABLE

-- Create a database named EmployeeDB.
IF DB_ID('EmployeeDB') IS NULL
BEGIN
    CREATE DATABASE EmployeeDB;
END
GO

USE EmployeeDB;
GO

-- Create a table named Employees with the required columns and constraints.
IF OBJECT_ID('dbo.Employees', 'U') IS NULL
BEGIN
    CREATE TABLE Employees
    (
        EmployeeId INT PRIMARY KEY IDENTITY(1,1),
        EmployeeName VARCHAR(100) NOT NULL,
        Department VARCHAR(50) NOT NULL,
        Salary DECIMAL(10,2) CHECK (Salary > 0),
        City VARCHAR(50),
        JoiningDate DATE,
        IsActive BIT DEFAULT 1
    );
END
GO

-- 2. CREATE - INSERT OPERATIONS

-- Insert the given employee records.
-- EmployeeId is generated automatically and IsActive uses its default value.
IF NOT EXISTS (SELECT 1 FROM Employees)
BEGIN
    INSERT INTO Employees (EmployeeName, Department, Salary, City, JoiningDate)
    VALUES
    ('Rahul', 'IT', 55000, 'Hyderabad', '2023-01-15'),
    ('Priya', 'HR', 45000, 'Bangalore', '2022-06-10'),
    ('Ahmed', 'IT', 75000, 'Chennai', '2021-03-20'),
    ('Sneha', 'Finance', 65000, 'Hyderabad', '2023-08-12'),
    ('Arjun', 'Sales', 35000, 'Mumbai', '2024-02-18'),
    ('Ayesha', 'HR', 50000, 'Chennai', '2022-11-25'),
    ('Kiran', 'IT', 90000, 'Bangalore', '2020-05-14'),
    ('Divya', 'Finance', 70000, 'Mumbai', '2021-09-30'),
    ('Rohit', 'Sales', 40000, 'Hyderabad', '2024-01-10'),
    ('Neha', 'IT', 60000, 'Pune', '2023-07-22');
END
GO

-- 3. READ - SELECT OPERATIONS

-- 1. Retrieve all employees.
SELECT * FROM Employees;

-- 2. Display only employee names and salaries.
SELECT EmployeeName, Salary
FROM Employees;

-- 3. Retrieve employees working in IT.
SELECT *
FROM Employees
WHERE Department = 'IT';

-- 4. Retrieve employees earning more than Rs. 50,000.
SELECT *
FROM Employees
WHERE Salary > 50000;

-- 5. Retrieve employees living in Hyderabad.
SELECT *
FROM Employees
WHERE City = 'Hyderabad';

-- 6. Retrieve employees earning between Rs. 40,000 and Rs. 70,000.
SELECT *
FROM Employees
WHERE Salary BETWEEN 40000 AND 70000;

-- 7. Retrieve employees whose names start with 'A'.
SELECT *
FROM Employees
WHERE EmployeeName LIKE 'A%';

-- 8. Retrieve employees belonging to IT or HR.
SELECT *
FROM Employees
WHERE Department IN ('IT', 'HR');

-- 9. Retrieve employees who joined after 1 January 2023.
SELECT *
FROM Employees
WHERE JoiningDate > '2023-01-01';

-- 10. Display employees in descending order of salary.
SELECT *
FROM Employees
ORDER BY Salary DESC;

-- 11. Retrieve the top three highest-paid employees.
SELECT TOP 3 *
FROM Employees
ORDER BY Salary DESC;

-- 12. Display distinct department names.
SELECT DISTINCT Department
FROM Employees;

-- 13. Retrieve employees working in IT and earning above Rs. 60,000.
SELECT *
FROM Employees
WHERE Department = 'IT' AND Salary > 60000;

-- 14. Retrieve employees who do not belong to Sales.
SELECT *
FROM Employees
WHERE Department <> 'Sales';

-- 15. Retrieve employees whose names end with 'a'.
SELECT *
FROM Employees
WHERE EmployeeName LIKE '%a';

-- 4. UPDATE OPERATIONS

-- 1. Update Rahul's salary to Rs. 65,000.
UPDATE Employees
SET Salary = 65000
WHERE EmployeeName = 'Rahul';

-- 2. Increase the salary of all IT employees by 10%.
UPDATE Employees
SET Salary = Salary * 1.10
WHERE Department = 'IT';

-- 3. Change Priya's city to Hyderabad.
UPDATE Employees
SET City = 'Hyderabad'
WHERE EmployeeName = 'Priya';

-- 4. Transfer Arjun from Sales to Marketing.
UPDATE Employees
SET Department = 'Marketing'
WHERE EmployeeName = 'Arjun';

-- 5. Mark Rohit as inactive.
UPDATE Employees
SET IsActive = 0
WHERE EmployeeName = 'Rohit';

-- 6. Increase salaries by Rs. 5,000 for employees earning below Rs. 50,000.
UPDATE Employees
SET Salary = Salary + 5000
WHERE Salary < 50000;

-- 7. Change all Bangalore city values to Bengaluru.
UPDATE Employees
SET City = 'Bengaluru'
WHERE City = 'Bangalore';

-- Display the updated employee records.
SELECT * FROM Employees;

-- 5. DELETE OPERATIONS

-- 1. Delete the employee named Neha.
DELETE FROM Employees
WHERE EmployeeName = 'Neha';

-- 2. Delete all inactive employees.
DELETE FROM Employees
WHERE IsActive = 0;

-- 3. Delete employees earning below Rs. 45,000.
DELETE FROM Employees
WHERE Salary < 45000;

-- 4. Delete employees belonging to Finance.
DELETE FROM Employees
WHERE Department = 'Finance';

-- Display the remaining employee records after delete operations.
SELECT * FROM Employees;

-- 6. ADDITIONAL CHALLENGES

-- 1. Find the total number of employees.
SELECT COUNT(*) AS TotalEmployees
FROM Employees;

-- 2. Find the highest and lowest salaries.
SELECT
    MAX(Salary) AS HighestSalary,
    MIN(Salary) AS LowestSalary
FROM Employees;

-- 3. Calculate the average salary.
SELECT AVG(Salary) AS AverageSalary
FROM Employees;

-- 4. Calculate the total monthly salary expenditure.
SELECT SUM(Salary) AS TotalMonthlySalaryExpenditure
FROM Employees;

-- 5. Find the number of employees in each department.
SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department;

-- 6. Find the average salary of each department.
SELECT Department, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;

-- 7. Retrieve departments having more than two employees.
SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 2;

-- 8. Find the second-highest distinct salary.
SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (SELECT MAX(Salary) FROM Employees);

-- End of Day 1 assignment.
