IF DB_ID('LibraryDB') IS NULL
BEGIN
    CREATE DATABASE LibraryDB;
END;
GO

USE LibraryDB;
GO

-- Create Authors table
IF OBJECT_ID('dbo.Authors', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Authors (
        AuthorId INT IDENTITY(1,1) PRIMARY KEY,
        AuthorName VARCHAR(100) NOT NULL,
        Country VARCHAR(50) NOT NULL
    );
END;
GO

-- Create Books table
IF OBJECT_ID('dbo.Books', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Books (
        BookId INT IDENTITY(1,1) PRIMARY KEY,
        BookTitle VARCHAR(150) NOT NULL,
        AuthorId INT NOT NULL REFERENCES dbo.Authors(AuthorId),
        Category VARCHAR(50) NOT NULL,
        Price DECIMAL(10,2) NOT NULL CHECK (Price > 0),
        AvailableCopies INT NOT NULL CHECK (AvailableCopies >= 0)
    );
END;
GO

-- Create Members table
IF OBJECT_ID('dbo.Members', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Members (
        MemberId INT IDENTITY(1,1) PRIMARY KEY,
        MemberName VARCHAR(100) NOT NULL,
        Email VARCHAR(100) UNIQUE NOT NULL,
        City VARCHAR(50) NOT NULL,
        JoiningDate DATE DEFAULT GETDATE(),
        IsActive BIT DEFAULT 1
    );
END;
GO

-- Create Borrowings table
IF OBJECT_ID('dbo.Borrowings', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Borrowings (
        BorrowId INT IDENTITY(1,1) PRIMARY KEY,
        MemberId INT NOT NULL REFERENCES dbo.Members(MemberId),
        BookId INT NOT NULL REFERENCES dbo.Books(BookId),
        BorrowDate DATE NOT NULL,
        DueDate DATE NOT NULL,
        ReturnDate DATE NULL,
        FineAmount DECIMAL(10,2) DEFAULT 0 CHECK (FineAmount >= 0)
    );
END;
GO

-- Insert sample authors
IF NOT EXISTS (SELECT 1 FROM dbo.Authors)
BEGIN
    INSERT INTO dbo.Authors (AuthorName, Country) VALUES
    ('James Clear', 'USA'),
    ('Robert Martin', 'USA'),
    ('A P J Abdul Kalam', 'India'),
    ('J K Rowling', 'UK'),
    ('Morgan Housel', 'USA'),
    ('Chetan Bhagat', 'India'),
    ('Paulo Coelho', 'Brazil'),
    ('George Orwell', 'UK');
END;
GO

-- Insert sample books
IF NOT EXISTS (SELECT 1 FROM dbo.Books)
BEGIN
    INSERT INTO dbo.Books (BookTitle, AuthorId, Category, Price, AvailableCopies) VALUES
    ('Atomic Habits', 1, 'Self Help', 550, 10),
    ('Clean Code', 2, 'Programming', 850, 5),
    ('Clean Architecture', 2, 'Programming', 950, 3),
    ('Wings of Fire', 3, 'Biography', 350, 12),
    ('Ignited Minds', 3, 'Motivation', 300, 8),
    ('Harry Potter 1', 4, 'Fiction', 650, 6),
    ('Harry Potter 2', 4, 'Fiction', 700, 4),
    ('Psychology of Money', 5, 'Finance', 450, 15),
    ('Five Point Someone', 6, 'Fiction', 250, 7),
    ('Two States', 6, 'Fiction', 300, 0),
    ('The Alchemist', 7, 'Fiction', 400, 9),
    ('The Pilgrimage', 7, 'Fiction', 500, 2);
END;
GO

-- Insert sample members
IF NOT EXISTS (SELECT 1 FROM dbo.Members)
BEGIN
    INSERT INTO dbo.Members (MemberName, Email, City, JoiningDate) VALUES
    ('Rahul', 'rahul@example.com', 'Hyderabad', '2025-01-10'),
    ('Ayesha', 'ayesha@example.com', 'Chennai', '2025-02-15'),
    ('Vikram', 'vikram@example.com', 'Mumbai', '2025-03-20'),
    ('Sneha', 'sneha@example.com', 'Hyderabad', '2025-04-12'),
    ('Arjun', 'arjun@example.com', 'Bangalore', '2025-05-18'),
    ('Fatima', 'fatima@example.com', 'Pune', '2025-06-25'),
    ('Kiran', 'kiran@example.com', 'Hyderabad', '2025-07-14'),
    ('Divya', 'divya@example.com', 'Chennai', '2025-08-30'),
    ('Imran', 'imran@example.com', 'Mumbai', '2025-09-11'),
    ('Neha', 'neha@example.com', 'Delhi', '2025-10-22');
END;
GO

-- Insert sample borrowings
IF NOT EXISTS (SELECT 1 FROM dbo.Borrowings)
BEGIN
    INSERT INTO dbo.Borrowings (MemberId, BookId, BorrowDate, DueDate, ReturnDate, FineAmount) VALUES
    (1, 1, '2026-01-01', '2026-01-15', '2026-01-14', 0),
    (2, 2, '2026-01-03', '2026-01-17', '2026-01-20', 30),
    (3, 4, '2026-01-05', '2026-01-19', NULL, 0),
    (4, 3, '2026-01-07', '2026-01-21', '2026-01-25', 40),
    (1, 5, '2026-02-01', '2026-02-15', '2026-02-12', 0),
    (5, 6, '2026-02-03', '2026-02-17', NULL, 0),
    (6, 7, '2026-02-05', '2026-02-19', '2026-02-22', 30),
    (7, 8, '2026-02-07', '2026-02-21', '2026-02-20', 0),
    (2, 1, '2026-03-01', '2026-03-15', NULL, 0),
    (3, 9, '2026-03-03', '2026-03-17', '2026-03-20', 30),
    (4, 2, '2026-03-05', '2026-03-19', NULL, 0),
    (8, 4, '2026-03-07', '2026-03-21', '2026-03-21', 0),
    (1, 8, '2026-04-01', '2026-04-15', '2026-04-20', 50),
    (5, 3, '2026-04-03', '2026-04-17', NULL, 0),
    (6, 11, '2026-04-05', '2026-04-19', '2026-04-18', 0);
END;
GO

-- Data validation: Check the number of authors
SELECT COUNT(*) AS TotalAuthors FROM dbo.Authors;

-- Data validation: Check the number of books
SELECT COUNT(*) AS TotalBooks FROM dbo.Books;

-- Data validation: Check the number of members
SELECT COUNT(*) AS TotalMembers FROM dbo.Members;

-- Data validation: Check the number of borrowings
SELECT COUNT(*) AS TotalBorrowings FROM dbo.Borrowings;

-- Data validation: Count unreturned books
SELECT COUNT(*) AS UnreturnedBooks FROM dbo.Borrowings WHERE ReturnDate IS NULL;

-- Data validation: Find members who have never borrowed a book
SELECT COUNT(*) AS MembersNeverBorrowed
FROM dbo.Members M
LEFT JOIN dbo.Borrowings B ON M.MemberId = B.MemberId
WHERE B.BorrowId IS NULL;

-- Data validation: Find books that have never been borrowed
SELECT COUNT(*) AS BooksNeverBorrowed
FROM dbo.Books BK
LEFT JOIN dbo.Borrowings BR ON BK.BookId = BR.BookId
WHERE BR.BorrowId IS NULL;

-- Data validation: Find authors with no books
SELECT COUNT(*) AS AuthorsWithoutBooks
FROM dbo.Authors A
LEFT JOIN dbo.Books B ON A.AuthorId = B.AuthorId
WHERE B.BookId IS NULL;

-- Data validation: Calculate total fines
SELECT SUM(FineAmount) AS TotalFines FROM dbo.Borrowings;

-- Data validation: CROSS JOIN members and books
SELECT COUNT(*) AS MemberBookCombinations
FROM dbo.Members CROSS JOIN dbo.Books;

-- Data validation: Count distinct book categories
SELECT COUNT(DISTINCT Category) AS DistinctCategories FROM dbo.Books;

-- SELECT queries
-- 1. Retrieve all authors.
SELECT * FROM dbo.Authors;

-- 2. Display book titles and prices.
SELECT BookTitle, Price FROM dbo.Books;

-- 3. List all books in the Fiction category.
SELECT * FROM dbo.Books WHERE Category = 'Fiction';

-- 4. Find books priced above ₹500.
SELECT * FROM dbo.Books WHERE Price > 500;

-- 5. Find books priced between ₹300 and ₹700, including both limits.
SELECT * FROM dbo.Books WHERE Price BETWEEN 300 AND 700;

-- 6. List all members from Hyderabad.
SELECT * FROM dbo.Members WHERE City = 'Hyderabad';

-- 7. Use IN to find members from Hyderabad or Chennai.
SELECT * FROM dbo.Members WHERE City IN ('Hyderabad', 'Chennai');

-- 8. Find members whose names start with 'A'.
SELECT * FROM dbo.Members WHERE MemberName LIKE 'A%';

-- 9. Find books with 'Clean' anywhere in the title.
SELECT * FROM dbo.Books WHERE BookTitle LIKE '%Clean%';

-- 10. List books with fewer than five available copies.
SELECT * FROM dbo.Books WHERE AvailableCopies < 5;

-- 11. Find books that are out of stock.
SELECT * FROM dbo.Books WHERE AvailableCopies = 0;

-- 12. Display the five most expensive books.
SELECT TOP 5 * FROM dbo.Books ORDER BY Price DESC;

-- 13. List the distinct book categories.
SELECT DISTINCT Category FROM dbo.Books;

-- 14. Sort all books by price in descending order.
SELECT * FROM dbo.Books ORDER BY Price DESC;

-- 15. Find members who joined after 1 June 2025.
SELECT * FROM dbo.Members WHERE JoiningDate > '2025-06-01';

-- 16. List all borrowings for which the book has yet to be returned.
SELECT * FROM dbo.Borrowings WHERE ReturnDate IS NULL;

-- 17. Find all borrowing records with a fine greater than zero.
SELECT * FROM dbo.Borrowings WHERE FineAmount > 0;

-- 18. List the books borrowed during February 2026.
SELECT B.BookTitle, BR.BorrowDate
FROM dbo.Borrowings BR
INNER JOIN dbo.Books B ON BR.BookId = B.BookId
WHERE BR.BorrowDate >= '2026-02-01' AND BR.BorrowDate < '2026-03-01';

-- INNER JOIN
-- 1. Display each book title with its author's name.
SELECT B.BookTitle, A.AuthorName
FROM dbo.Books B INNER JOIN dbo.Authors A ON B.AuthorId = A.AuthorId;

-- 2. Show each book title, its author and the author's country.
SELECT B.BookTitle, A.AuthorName, A.Country
FROM dbo.Books B INNER JOIN dbo.Authors A ON B.AuthorId = A.AuthorId;

-- 3. List member names alongside the titles they borrowed.
SELECT M.MemberName, B.BookTitle
FROM dbo.Members M
INNER JOIN dbo.Borrowings BR ON M.MemberId = BR.MemberId
INNER JOIN dbo.Books B ON BR.BookId = B.BookId;

-- 4. Show member names, book titles and borrowing dates.
SELECT M.MemberName, B.BookTitle, BR.BorrowDate
FROM dbo.Members M
INNER JOIN dbo.Borrowings BR ON M.MemberId = BR.MemberId
INNER JOIN dbo.Books B ON BR.BookId = B.BookId;

-- 5. List members who incurred fines, the books involved and the fine amounts.
SELECT M.MemberName, B.BookTitle, BR.FineAmount
FROM dbo.Members M
INNER JOIN dbo.Borrowings BR ON M.MemberId = BR.MemberId
INNER JOIN dbo.Books B ON BR.BookId = B.BookId
WHERE BR.FineAmount > 0;

-- 6. Find books borrowed by members from Hyderabad.
SELECT DISTINCT B.BookTitle
FROM dbo.Books B
INNER JOIN dbo.Borrowings BR ON B.BookId = BR.BookId
INNER JOIN dbo.Members M ON BR.MemberId = M.MemberId
WHERE M.City = 'Hyderabad';

-- 7. Show borrowed Programming books and the names of the members who borrowed them.
SELECT B.BookTitle, M.MemberName
FROM dbo.Books B
INNER JOIN dbo.Borrowings BR ON B.BookId = BR.BookId
INNER JOIN dbo.Members M ON BR.MemberId = M.MemberId
WHERE B.Category = 'Programming';

-- 8. Join all four tables to show member, book title, author and borrowing date.
SELECT M.MemberName, B.BookTitle, A.AuthorName, BR.BorrowDate
FROM dbo.Borrowings BR
INNER JOIN dbo.Members M ON BR.MemberId = M.MemberId
INNER JOIN dbo.Books B ON BR.BookId = B.BookId
INNER JOIN dbo.Authors A ON B.AuthorId = A.AuthorId;

-- LEFT JOIN
-- 9. Show all members with their borrowing details, including members with no borrowings.
SELECT M.MemberName, BR.BorrowId, BR.BookId, BR.BorrowDate
FROM dbo.Members M
LEFT JOIN dbo.Borrowings BR ON M.MemberId = BR.MemberId;

-- 10. Identify members who have never borrowed a book.
SELECT M.MemberId, M.MemberName
FROM dbo.Members M
LEFT JOIN dbo.Borrowings BR ON M.MemberId = BR.MemberId
WHERE BR.BorrowId IS NULL;

-- 11. Show every book with its borrowing details, including books with no borrowings.
SELECT B.BookTitle, BR.BorrowId, BR.MemberId, BR.BorrowDate
FROM dbo.Books B
LEFT JOIN dbo.Borrowings BR ON B.BookId = BR.BookId;

-- 12. Identify books that have never been borrowed.
SELECT B.BookId, B.BookTitle
FROM dbo.Books B
LEFT JOIN dbo.Borrowings BR ON B.BookId = BR.BookId
WHERE BR.BorrowId IS NULL;

-- 13. Find authors who have no books registered in the library.
SELECT A.AuthorId, A.AuthorName
FROM dbo.Authors A
LEFT JOIN dbo.Books B ON A.AuthorId = B.AuthorId
WHERE B.BookId IS NULL;

-- RIGHT JOIN
-- 14. List all authors and their books, including authors without books.
SELECT A.AuthorName, B.BookTitle
FROM dbo.Books B
RIGHT JOIN dbo.Authors A ON B.AuthorId = A.AuthorId;

-- 15. List all members and their borrowing records, including members without borrowings.
SELECT M.MemberName, BR.BorrowId, BR.BorrowDate
FROM dbo.Borrowings BR
RIGHT JOIN dbo.Members M ON BR.MemberId = M.MemberId;

-- FULL OUTER JOIN
-- 16. Join Authors and Books on AuthorId. Include rows without a match on either side.
SELECT A.AuthorId, A.AuthorName, B.BookId, B.BookTitle
FROM dbo.Authors A
FULL OUTER JOIN dbo.Books B ON A.AuthorId = B.AuthorId;

-- 17. Filter the result to show only unmatched records.
SELECT A.AuthorId, A.AuthorName, B.BookId, B.BookTitle
FROM dbo.Authors A
FULL OUTER JOIN dbo.Books B ON A.AuthorId = B.AuthorId
WHERE A.AuthorId IS NULL OR B.BookId IS NULL;

-- SELF JOIN
-- 18. Find pairs of members who live in the same city. Exclude self-matches and show each pair once.
SELECT M1.MemberName AS Member1, M2.MemberName AS Member2, M1.City
FROM dbo.Members M1
INNER JOIN dbo.Members M2 ON M1.City = M2.City AND M1.MemberId < M2.MemberId;

-- 19. Find pairs of books written by the same author. Exclude self-matches and show each pair once.
SELECT B1.BookTitle AS Book1, B2.BookTitle AS Book2, B1.AuthorId
FROM dbo.Books B1
INNER JOIN dbo.Books B2 ON B1.AuthorId = B2.AuthorId AND B1.BookId < B2.BookId;

-- CROSS JOIN
-- 20. Generate every possible combination of a member and a book.
SELECT M.MemberName, B.BookTitle
FROM dbo.Members M CROSS JOIN dbo.Books B;

-- Aggregates and reporting
-- 1. Count the book titles registered in the library.
SELECT COUNT(*) AS TotalBookTitles FROM dbo.Books;

-- 2. Calculate the total number of available copies.
SELECT SUM(AvailableCopies) AS TotalAvailableCopies FROM dbo.Books;

-- 3. Find the highest book price.
SELECT MAX(Price) AS HighestPrice FROM dbo.Books;

-- 4. Find the lowest book price.
SELECT MIN(Price) AS LowestPrice FROM dbo.Books;

-- 5. Calculate the average book price.
SELECT AVG(Price) AS AveragePrice FROM dbo.Books;

-- 6. Calculate the total amount of recorded fines.
SELECT SUM(FineAmount) AS TotalFines FROM dbo.Borrowings;

-- 7. Count members in each city.
SELECT City, COUNT(*) AS MemberCount
FROM dbo.Members GROUP BY City;

-- 8. Count book titles in each category.
SELECT Category, COUNT(*) AS BookCount
FROM dbo.Books GROUP BY Category;

-- 9. Calculate the average price for each category.
SELECT Category, AVG(Price) AS AveragePrice
FROM dbo.Books GROUP BY Category;

-- 10. Count the books written by each author, including authors with zero books.
SELECT A.AuthorName, COUNT(B.BookId) AS BookCount
FROM dbo.Authors A
LEFT JOIN dbo.Books B ON A.AuthorId = B.AuthorId
GROUP BY A.AuthorId, A.AuthorName;

-- 11. Count borrowings for each member, including members with zero borrowings.
SELECT M.MemberName, COUNT(BR.BorrowId) AS BorrowingCount
FROM dbo.Members M
LEFT JOIN dbo.Borrowings BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName;

-- 12. Find members with more than one borrowing.
SELECT M.MemberName, COUNT(BR.BorrowId) AS BorrowingCount
FROM dbo.Members M
INNER JOIN dbo.Borrowings BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName
HAVING COUNT(BR.BorrowId) > 1;

-- 13. Find categories containing more than two titles.
SELECT Category, COUNT(*) AS BookCount
FROM dbo.Books GROUP BY Category
HAVING COUNT(*) > 2;

-- 14. Calculate the total fine recorded for each member.
SELECT M.MemberName, SUM(BR.FineAmount) AS TotalFine
FROM dbo.Members M
INNER JOIN dbo.Borrowings BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName;

-- 15. Identify the most frequently borrowed books. Include all ties.
WITH BookBorrowCounts AS (
    SELECT B.BookId, B.BookTitle, COUNT(BR.BorrowId) AS BorrowCount
    FROM dbo.Books B
    INNER JOIN dbo.Borrowings BR ON B.BookId = BR.BookId
    GROUP BY B.BookId, B.BookTitle
)
SELECT BookTitle, BorrowCount
FROM BookBorrowCounts
WHERE BorrowCount = (SELECT MAX(BorrowCount) FROM BookBorrowCounts);

-- 16. Calculate the total inventory value using each book's price and available copies.
SELECT SUM(Price * AvailableCopies) AS TotalInventoryValue FROM dbo.Books;

-- Challenge questions
-- 1. Find the second-highest distinct book price.
SELECT MAX(Price) AS SecondHighestPrice
FROM dbo.Books
WHERE Price < (SELECT MAX(Price) FROM dbo.Books);

-- 2. Find books priced above the average price of all books.
SELECT BookTitle, Price
FROM dbo.Books
WHERE Price > (SELECT AVG(Price) FROM dbo.Books);

-- 3. Find the most expensive book in each category.
WITH CategoryPrices AS (
    SELECT BookTitle, Category, Price,
           DENSE_RANK() OVER (PARTITION BY Category ORDER BY Price DESC) AS PriceRank
    FROM dbo.Books
)
SELECT BookTitle, Category, Price
FROM CategoryPrices
WHERE PriceRank = 1;

-- 4. Find members who have borrowed books from more than one category.
SELECT M.MemberName, COUNT(DISTINCT B.Category) AS CategoryCount
FROM dbo.Members M
INNER JOIN dbo.Borrowings BR ON M.MemberId = BR.MemberId
INNER JOIN dbo.Books B ON BR.BookId = B.BookId
GROUP BY M.MemberId, M.MemberName
HAVING COUNT(DISTINCT B.Category) > 1;

-- 5. Find members who have borrowed books but have never incurred a recorded fine.
SELECT M.MemberId, M.MemberName
FROM dbo.Members M
WHERE EXISTS (SELECT 1 FROM dbo.Borrowings BR WHERE BR.MemberId = M.MemberId)
AND NOT EXISTS (
    SELECT 1 FROM dbo.Borrowings BR
    WHERE BR.MemberId = M.MemberId AND BR.FineAmount > 0
);

-- 6. List books still overdue on 29 December 2026.
SELECT B.BookTitle, BR.BorrowDate, BR.DueDate, DATEDIFF(DAY, BR.DueDate, '2026-12-29') AS OverdueDays
FROM dbo.Borrowings BR
INNER JOIN dbo.Books B ON BR.BookId = B.BookId
WHERE BR.ReturnDate IS NULL AND BR.DueDate < '2026-12-29';

-- 7. Calculate pending fines on that date at ₹10 per overdue day for each unreturned book.
SELECT B.BookTitle,
       DATEDIFF(DAY, BR.DueDate, '2026-12-29') AS OverdueDays,
       DATEDIFF(DAY, BR.DueDate, '2026-12-29') * 10 AS PendingFine
FROM dbo.Borrowings BR
INNER JOIN dbo.Books B ON BR.BookId = B.BookId
WHERE BR.ReturnDate IS NULL AND BR.DueDate < '2026-12-29';

-- 8. Identify the author whose books were borrowed most often. Include ties.
WITH AuthorBorrowCounts AS (
    SELECT A.AuthorId, A.AuthorName, COUNT(BR.BorrowId) AS BorrowCount
    FROM dbo.Authors A
    INNER JOIN dbo.Books B ON A.AuthorId = B.AuthorId
    INNER JOIN dbo.Borrowings BR ON B.BookId = BR.BookId
    GROUP BY A.AuthorId, A.AuthorName
)
SELECT AuthorName, BorrowCount
FROM AuthorBorrowCounts
WHERE BorrowCount = (SELECT MAX(BorrowCount) FROM AuthorBorrowCounts);

-- 9. Rank the top three members by borrowing count. Break ties by ascending MemberId.
SELECT TOP 3
       M.MemberId, M.MemberName, COUNT(BR.BorrowId) AS BorrowingCount
FROM dbo.Members M
LEFT JOIN dbo.Borrowings BR ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName
ORDER BY COUNT(BR.BorrowId) DESC, M.MemberId ASC;

-- 10. Join all four tables to generate a report with one row per borrowing.
-- BorrowStatus is calculated as of 29 December 2026.
SELECT M.MemberName, M.City, B.BookTitle, A.AuthorName,
       BR.BorrowDate, BR.DueDate, BR.ReturnDate, BR.FineAmount,
       CASE
           WHEN BR.ReturnDate IS NULL AND BR.DueDate < '2026-12-29' THEN 'Overdue'
           WHEN BR.ReturnDate IS NULL THEN 'Currently Borrowed'
           WHEN BR.ReturnDate <= BR.DueDate THEN 'Returned on Time'
           ELSE 'Returned Late'
       END AS BorrowStatus
FROM dbo.Borrowings BR
INNER JOIN dbo.Members M ON BR.MemberId = M.MemberId
INNER JOIN dbo.Books B ON BR.BookId = B.BookId
INNER JOIN dbo.Authors A ON B.AuthorId = A.AuthorId;

-- INSERT
-- Add Robin Sharma from Canada to Authors. Use the generated AuthorId for both books.
DECLARE @RobinAuthorId INT;

INSERT INTO dbo.Authors (AuthorName, Country)
VALUES ('Robin Sharma', 'Canada');

SET @RobinAuthorId = SCOPE_IDENTITY();

INSERT INTO dbo.Books (BookTitle, AuthorId, Category, Price, AvailableCopies)
VALUES
('The 5 AM Club', @RobinAuthorId, 'Self Help', 600, 10),
('The Monk Who Sold His Ferrari', @RobinAuthorId, 'Self Help', 450, 8);

-- Add both members using the default values for JoiningDate and IsActive.
INSERT INTO dbo.Members (MemberName, Email, City)
VALUES
('Zaid', 'zaid@example.com', 'Hyderabad'),
('Kavya', 'kavya@example.com', 'Bangalore');

-- Record the borrowing using the new MemberId and BookId. Leave ReturnDate empty.
INSERT INTO dbo.Borrowings (MemberId, BookId, BorrowDate, DueDate)
SELECT M.MemberId, B.BookId, '2026-12-20', '2027-01-03'
FROM dbo.Members M
CROSS JOIN dbo.Books B
WHERE M.Email = 'zaid@example.com'
AND B.BookTitle = 'The 5 AM Club';

-- UPDATE
-- 1. Set the price of Atomic Habits to ₹650.
UPDATE dbo.Books SET Price = 650 WHERE BookTitle = 'Atomic Habits';

-- 2. Increase the price of all Programming books by 10%.
UPDATE dbo.Books SET Price = Price * 1.10 WHERE Category = 'Programming';

-- 3. Reduce the price of all Fiction books by 5%.
UPDATE dbo.Books SET Price = Price * 0.95 WHERE Category = 'Fiction';

-- 4. Change Rahul's city to Bangalore.
UPDATE dbo.Members SET City = 'Bangalore' WHERE MemberName = 'Rahul';

-- 5. Mark Neha as inactive.
UPDATE dbo.Members SET IsActive = 0 WHERE MemberName = 'Neha';

-- 6. Increase the available copies of Clean Code by five.
UPDATE dbo.Books SET AvailableCopies = AvailableCopies + 5 WHERE BookTitle = 'Clean Code';

-- 7. Set the available copies of Two States to ten.
UPDATE dbo.Books SET AvailableCopies = 10 WHERE BookTitle = 'Two States';

-- 8. Reduce the available copies of The 5 AM Club by one.
UPDATE dbo.Books SET AvailableCopies = AvailableCopies - 1 WHERE BookTitle = 'The 5 AM Club';

-- 9. Set ReturnDate to 25 January 2026 for BorrowId 3.
UPDATE dbo.Borrowings SET ReturnDate = '2026-01-25' WHERE BorrowId = 3;

-- 10. Use DATEDIFF() to update the fine for BorrowId 3 at ₹10 per overdue day.
UPDATE dbo.Borrowings
SET FineAmount = CASE
    WHEN ReturnDate > DueDate THEN DATEDIFF(DAY, DueDate, ReturnDate) * 10
    ELSE 0
END
WHERE BorrowId = 3;

-- DELETE
-- 1. Delete Kavya's member record.
DELETE M
FROM dbo.Members M
WHERE M.MemberName = 'Kavya'
AND NOT EXISTS (SELECT 1 FROM dbo.Borrowings BR WHERE BR.MemberId = M.MemberId);

-- 2. Delete inactive members who have no borrowing history.
DELETE M
FROM dbo.Members M
WHERE M.IsActive = 0
AND NOT EXISTS (SELECT 1 FROM dbo.Borrowings BR WHERE BR.MemberId = M.MemberId);

-- 3. Delete The Pilgrimage from Books.
DELETE B
FROM dbo.Books B
WHERE B.BookTitle = 'The Pilgrimage'
AND NOT EXISTS (SELECT 1 FROM dbo.Borrowings BR WHERE BR.BookId = B.BookId);

-- 4. Delete authors who have no books in the library.
DELETE A
FROM dbo.Authors A
WHERE NOT EXISTS (SELECT 1 FROM dbo.Books B WHERE B.AuthorId = A.AuthorId);

-- 5. Delete borrowing records for books returned before 1 February 2026.
DELETE FROM dbo.Borrowings WHERE ReturnDate < '2026-02-01';

-- 6. Attempt to delete an author who still has books. Observe the foreign key error.

DELETE FROM dbo.Authors WHERE AuthorName = 'James Clear';
GO

-- This statement is expected to fail because the author is referenced by rows in Books.
