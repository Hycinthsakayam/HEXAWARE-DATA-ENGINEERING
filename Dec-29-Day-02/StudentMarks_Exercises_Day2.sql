USE StudentMarksLab;
GO

-- 1. Write a SELECT query to display all students, highest marks first.
SELECT StudentId, StudentName, CourseId, Marks FROM dbo.Students ORDER BY Marks DESC;

-- 2. Show the names and marks of students who scored at least 85.
SELECT StudentName, Marks FROM dbo.Students WHERE Marks >= 85;

-- 2.1 Run the example. Add Marks to the output.
SELECT S.StudentName, C.CourseName, S.Marks FROM dbo.Students AS S INNER JOIN dbo.Courses AS C ON S.CourseId = C.CourseId;

-- 2.2 Show only students enrolled in Python.
SELECT S.StudentName, S.Marks, C.CourseName FROM dbo.Students AS S INNER JOIN dbo.Courses AS C ON S.CourseId = C.CourseId WHERE C.CourseName = 'Python';

-- 2.3 Show students who scored 90 or higher, along with their course names.
SELECT S.StudentName, S.Marks, C.CourseName FROM dbo.Students AS S INNER JOIN dbo.Courses AS C ON S.CourseId = C.CourseId WHERE S.Marks >= 90;

-- 2.4 Start with Courses and use LEFT JOIN to show every course, even if it has no students.
SELECT C.CourseName, S.StudentId, S.StudentName, S.Marks FROM dbo.Courses AS C LEFT JOIN dbo.Students AS S ON C.CourseId = S.CourseId;

-- 2.5 Find the course with no students. Look for a NULL StudentId.
SELECT C.CourseId, C.CourseName FROM dbo.Courses AS C LEFT JOIN dbo.Students AS S ON C.CourseId = S.CourseId WHERE S.StudentId IS NULL;

-- 2.6 Count the students in each course. Use COUNT(S.StudentId) to include zero counts.
SELECT C.CourseName, COUNT(S.StudentId) AS StudentCount FROM dbo.Courses AS C LEFT JOIN dbo.Students AS S ON C.CourseId = S.CourseId GROUP BY C.CourseId, C.CourseName ORDER BY C.CourseId;

-- 3.1 Run the example. Which two students share the highest marks?
SELECT StudentName, Marks FROM dbo.Students WHERE Marks = (SELECT MAX(Marks) FROM dbo.Students);

-- 3.2 Change MAX to MIN to find the lowest scorer.
SELECT StudentName, Marks FROM dbo.Students WHERE Marks = (SELECT MIN(Marks) FROM dbo.Students);

-- 3.3 Find students whose marks are above the class average. Use AVG in the subquery.
SELECT StudentName, Marks FROM dbo.Students WHERE Marks > (SELECT AVG(Marks) FROM dbo.Students) ORDER BY Marks DESC;

-- 3.4 Use a subquery to find the CourseId for Java, then list the students in that course.
SELECT StudentId, StudentName, Marks FROM dbo.Students WHERE CourseId = (SELECT CourseId FROM dbo.Courses WHERE CourseName = 'Java');

-- 3.5 Find the highest mark below the overall maximum. This is the second-highest score.
SELECT MAX(Marks) AS SecondHighestMark FROM dbo.Students WHERE Marks < (SELECT MAX(Marks) FROM dbo.Students);

-- 4.1 Add RANK() and DENSE_RANK() to rank the six SQL students.
SELECT StudentName, Marks, ROW_NUMBER() OVER (ORDER BY Marks DESC, StudentId) AS RowNum, RANK() OVER (ORDER BY Marks DESC) AS RankNum, DENSE_RANK() OVER (ORDER BY Marks DESC) AS DenseRankNum FROM dbo.Students WHERE CourseId = 1 ORDER BY Marks DESC, StudentId;

-- 4.2 Change CourseId to 2. Find the Python students who get the same rank.
SELECT StudentName, Marks, ROW_NUMBER() OVER (ORDER BY Marks DESC, StudentId) AS RowNum, RANK() OVER (ORDER BY Marks DESC) AS RankNum, DENSE_RANK() OVER (ORDER BY Marks DESC) AS DenseRankNum FROM dbo.Students WHERE CourseId = 2 ORDER BY Marks DESC, StudentId;

-- 4.3 Display the ranking values for the six SQL students in the exercise.
SELECT StudentName, Marks, ROW_NUMBER() OVER (ORDER BY Marks DESC, StudentId) AS RowNum, RANK() OVER (ORDER BY Marks DESC) AS RankNum, DENSE_RANK() OVER (ORDER BY Marks DESC) AS DenseRankNum FROM dbo.Students WHERE CourseId = 1 AND StudentName IN ('Asha', 'Bilal', 'Diya', 'Kabir', 'Meera', 'Ravi') ORDER BY Marks DESC, StudentId;

-- 5. Create one clustered index on StudentId. Run this only once.
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_StudentId' AND object_id = OBJECT_ID('dbo.Students'))
BEGIN
 CREATE UNIQUE CLUSTERED INDEX IX_StudentId ON dbo.Students(StudentId);
END;
GO

-- 5.1 Use FORCESCAN and check the Actual Execution Plan (Ctrl+M).
SELECT * FROM dbo.Students WITH (FORCESCAN) WHERE StudentId = 4;

-- 5.2 Use FORCESEEK and compare it with the scan in the Actual Execution Plan.
SELECT * FROM dbo.Students WITH (FORCESEEK) WHERE StudentId = 4;

-- Both queries should return Kabir with 80 marks. Record Actual Rows Read from your own SSMS execution plan.
-- A seek normally reads fewer rows for this single StudentId lookup; exact plan values depend on SQL Server.
