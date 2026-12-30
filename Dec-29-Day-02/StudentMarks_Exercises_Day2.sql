USE StudentMarksLab;
GO

-- 1. Write a SELECT query to display all students, highest marks first.

SELECT *
FROM Students
ORDER BY Marks DESC;


-- 2. Show the names and marks of students who scored at least 85.

SELECT StudentName, Marks
FROM Students
WHERE Marks >= 85;


-- 2.1 Run the example. Add Marks to the output.

SELECT Students.StudentName, Courses.CourseName, Students.Marks
FROM Students
INNER JOIN Courses
ON Students.CourseId = Courses.CourseId;


-- 2.2 Show only students enrolled in Python.

SELECT Students.StudentName, Students.Marks, Courses.CourseName
FROM Students
INNER JOIN Courses
ON Students.CourseId = Courses.CourseId
WHERE Courses.CourseName = 'Python';


-- 2.3 Show students who scored 90 or higher, along with their course names.

SELECT Students.StudentName, Students.Marks, Courses.CourseName
FROM Students
INNER JOIN Courses
ON Students.CourseId = Courses.CourseId
WHERE Students.Marks >= 90;


-- 2.4 Start with Courses and use LEFT JOIN to show every course, even if it has no students.

SELECT Courses.CourseName, Students.StudentId, Students.StudentName, Students.Marks
FROM Courses
LEFT JOIN Students
ON Courses.CourseId = Students.CourseId;


-- 2.5 Find the course with no students. Look for a NULL StudentId.

SELECT Courses.CourseId, Courses.CourseName
FROM Courses
LEFT JOIN Students
ON Courses.CourseId = Students.CourseId
WHERE Students.StudentId IS NULL;


-- 2.6 Count the students in each course. Use COUNT(S.StudentId) to include zero counts.

SELECT Courses.CourseName, COUNT(Students.StudentId) AS StudentCount
FROM Courses
LEFT JOIN Students
ON Courses.CourseId = Students.CourseId
GROUP BY Courses.CourseId, Courses.CourseName
ORDER BY Courses.CourseId;


-- 3.1 Run the example. Which two students share the highest marks?

SELECT StudentName, Marks
FROM Students
WHERE Marks = (SELECT MAX(Marks) FROM Students);


-- 3.2 Change MAX to MIN to find the lowest scorer.

SELECT StudentName, Marks
FROM Students
WHERE Marks = (SELECT MIN(Marks) FROM Students);


-- 3.3 Find students whose marks are above the class average. Use AVG in the subquery.

SELECT StudentName, Marks
FROM Students
WHERE Marks > (SELECT AVG(Marks) FROM Students)
ORDER BY Marks DESC;


-- 3.4 Use a subquery to find the CourseId for Java, then list the students in that course.

SELECT StudentId, StudentName, Marks
FROM Students
WHERE CourseId = (SELECT CourseId FROM Courses WHERE CourseName = 'Java');


-- 3.5 Find the highest mark below the overall maximum. This is the second-highest score.

SELECT MAX(Marks) AS SecondHighestMark
FROM Students
WHERE Marks < (SELECT MAX(Marks) FROM Students);


-- 4.1 Add RANK() and DENSE_RANK() to rank the six SQL students.

SELECT StudentName, Marks,
       ROW_NUMBER() OVER (ORDER BY Marks DESC, StudentId) AS RowNum,
       RANK() OVER (ORDER BY Marks DESC) AS RankNum,
       DENSE_RANK() OVER (ORDER BY Marks DESC) AS DenseRankNum
FROM Students
WHERE CourseId = 1
ORDER BY Marks DESC, StudentId;


-- 4.2 Change CourseId to 2. Find the Python students who get the same rank.

SELECT StudentName, Marks,
       ROW_NUMBER() OVER (ORDER BY Marks DESC, StudentId) AS RowNum,
       RANK() OVER (ORDER BY Marks DESC) AS RankNum,
       DENSE_RANK() OVER (ORDER BY Marks DESC) AS DenseRankNum
FROM Students
WHERE CourseId = 2
ORDER BY Marks DESC, StudentId;


-- 4.3 Display the ranking values for the six SQL students in the exercise.

SELECT StudentName, Marks,
       ROW_NUMBER() OVER (ORDER BY Marks DESC, StudentId) AS RowNum,
       RANK() OVER (ORDER BY Marks DESC) AS RankNum,
       DENSE_RANK() OVER (ORDER BY Marks DESC) AS DenseRankNum
FROM Students
WHERE CourseId = 1
AND StudentName IN ('Asha', 'Bilal', 'Diya', 'Kabir', 'Meera', 'Ravi')
ORDER BY Marks DESC, StudentId;


-- 5. Create one clustered index on StudentId. Run this only once.

IF NOT EXISTS (
    SELECT *
    FROM sys.indexes
    WHERE name = 'IX_StudentId'
    AND object_id = OBJECT_ID('dbo.Students')
)
BEGIN
    CREATE UNIQUE CLUSTERED INDEX IX_StudentId
    ON Students(StudentId);
END;
GO


-- 5.1 Use FORCESCAN and check the Actual Execution Plan (Ctrl+M).

SELECT *
FROM Students WITH (FORCESCAN)
WHERE StudentId = 4;


-- 5.2 Use FORCESEEK and compare it with the scan in the Actual Execution Plan.

SELECT *
FROM Students WITH (FORCESEEK)
WHERE StudentId = 4;


-- Both queries should return Kabir with 80 marks.
-- Check the Actual Execution Plan in SSMS and compare the rows read.
