# Dec 29 - Day 2

## Topic: SQL Queries, Joins and Library Database

For Day 2, I practised SQL Server queries using student marks and a Library Database. I worked with filtering, ranking, table relationships and different types of joins.

## Files in this folder

1. [README.md](README.md) - Topics covered and instructions for running the exercises.
2. [StudentMarks_Exercises.pdf](StudentMarks_Exercises.pdf) - Student Marks exercise questions.
3. [StudentMarks_Exercises_Day2.sql](StudentMarks_Exercises_Day2.sql) - SQL answers for the Student Marks exercises.
4. [LibraryDB_SQL_Server_Exercise.pdf](LibraryDB_SQL_Server_Exercise.pdf) - Library Database exercise questions.
5. [LibraryDB_Exercise.sql](LibraryDB_Exercise.sql) - SQL answers for the Library Database exercises.

## Topics covered

- SELECT queries and filtering records
- Subqueries and aggregate functions
- ROW_NUMBER, RANK and DENSE_RANK
- Table scan and index seek
- Creating related tables using primary and foreign keys
- Constraints such as NOT NULL, UNIQUE, CHECK and DEFAULT
- INNER JOIN, LEFT JOIN, RIGHT JOIN and FULL OUTER JOIN
- SELF JOIN and CROSS JOIN
- GROUP BY, HAVING and common aggregate functions
- INSERT, UPDATE and DELETE statements
- Writing queries for reports and challenge questions

## A concept I learned

**JOIN:** A JOIN is used to retrieve related information from two or more tables. For example, the Books table can be joined with the Authors table using AuthorId to display each book with its author's name.

**Primary key and foreign key:** A primary key uniquely identifies each record in a table. A foreign key connects one table to another by referring to its primary key.

## Running the queries

I used SQL Server Management Studio (SSMS). For the Student Marks exercise, run the setup SQL file first if the database and tables have not already been created, then run the answer queries. For the Library Database exercise, open LibraryDB_Exercise.sql and execute it section by section. It creates the database, tables and sample records before running the practice queries.
