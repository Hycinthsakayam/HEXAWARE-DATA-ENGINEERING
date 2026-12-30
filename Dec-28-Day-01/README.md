# Dec 28 - Day 1

**Training:** Hexaware Data Engineering  
**Topic:** Employee Management System (MS SQL Server)  
**Date:** 28 December 2026

## Files

- `SQL_Exercises_Day1.sql` - Complete SQL Server solution for all questions in the trainer's exercise PDF.

## Topics covered

1. Database and table creation
2. Constraints: PRIMARY KEY, IDENTITY, NOT NULL, CHECK and DEFAULT
3. INSERT operations
4. SELECT queries with WHERE, BETWEEN, LIKE, IN and ORDER BY
5. UPDATE operations
6. DELETE operations
7. Aggregate functions: COUNT, MAX, MIN, AVG and SUM
8. GROUP BY, HAVING and subqueries

## How to run

1. Open SQL Server Management Studio (SSMS).
2. Open `SQL_Exercises_Day1.sql`.
3. Connect to your SQL Server instance.
4. Execute the script from top to bottom.
5. Check the **Messages** and **Results** tabs in SSMS.

The script creates `EmployeeDB` if it does not already exist and creates `Employees` if the table does not already exist. The initial INSERT is guarded so that the ten sample employees are not inserted again when the script is rerun. UPDATE and DELETE sections change the data, so review or reset the table before rerunning those sections.

## Expected output for the additional challenges

When all statements are executed in order from a fresh database:

| Challenge | Expected result |
|---|---:|
| Total employees | 5 |
| Highest salary | 99000 |
| Lowest salary | 50000 |
| Average salary | 70600 |
| Total monthly salary expenditure | 353000 |
| IT employees | 3 |
| HR employees | 2 |
| Second-highest distinct salary | 82500 |

The SELECT statements show their results directly in SSMS. UPDATE and DELETE statements report affected row counts in the Messages tab.
