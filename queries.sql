-- =========================
-- Task 1: Create Tables
-- =========================

-- Create Members table
CREATE TABLE Members (
    MemberID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL,
    Email NVARCHAR(50) NOT NULL
);

-- Create Books table
CREATE TABLE Books (
    BookID INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(50) NOT NULL,
    Author NVARCHAR(50) NOT NULL,
    Genre NVARCHAR(50)
);

-- Create BorrowRecords table linking Members and Books
CREATE TABLE BorrowRecords (
    BorrowID INT IDENTITY(1,1) PRIMARY KEY,
    MemberID INT NOT NULL,
    BookID INT NOT NULL,
    BorrowDate DATE NOT NULL,
    ReturnDate DATE NULL,
    CONSTRAINT FK_Borrow_Member FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    CONSTRAINT FK_Borrow_Book FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

-- =========================
-- Task 2: Insert Sample Data
-- =========================

-- Insert 3 sample members
INSERT INTO Members (Name, Email) VALUES
('Ali Khan', 'ali.khan@example.com'),
('Sara Ahmed', 'sara.ahmed@example.com'),
('Hassan Raza', 'hassan.raza@example.com');

-- Insert 4 sample books
INSERT INTO Books (Title, Author, Genre) VALUES
('Introduction to Computer Science', 'Dr. Ahmed', 'Computer Science'),
('Journey to Lahore', 'Imran Abbas', 'Travel'),
('Pakistani History', 'Ayesha Khan', 'History'),
('Data Structures', 'Dr. Bilal', 'Computer Science');

-- Insert 4 sample borrow records (some returned, some not)
INSERT INTO BorrowRecords (MemberID, BookID, BorrowDate, ReturnDate) VALUES
(1, 1, '2025-12-01', '2025-12-10'),  -- Returned
(1, 2, '2025-12-05', NULL),           -- Not returned
(2, 3, '2025-12-03', '2025-12-12'),  -- Returned
(3, 4, '2025-12-07', NULL);           -- Not returned

-- =========================
-- Task 2: Display Tables After Insert
-- =========================

SELECT * FROM Members;
SELECT * FROM Books;
SELECT * FROM BorrowRecords;

-- =========================
-- Task 3: Apply Joins
-- =========================

-- 3.1 All members along with the books they have borrowed
SELECT m.Name AS MemberName, b.Title AS BookTitle, br.BorrowDate, br.ReturnDate
FROM BorrowRecords br
JOIN Members m ON br.MemberID = m.MemberID
JOIN Books b ON br.BookID = b.BookID;

-- 3.2 Books currently borrowed (not yet returned)
SELECT b.Title AS BookTitle, m.Name AS BorrowedBy, br.BorrowDate
FROM BorrowRecords br
JOIN Members m ON br.MemberID = m.MemberID
JOIN Books b ON br.BookID = b.BookID
WHERE br.ReturnDate IS NULL;

-- 3.3 Members who borrowed "Computer Science" books
SELECT DISTINCT m.Name AS MemberName, b.Title AS BookTitle
FROM BorrowRecords br
JOIN Members m ON br.MemberID = m.MemberID
JOIN Books b ON br.BookID = b.BookID
WHERE b.Genre = 'Computer Science';

-- =========================
-- Task 4: Reports
-- =========================

-- 4.1 Count how many books each member has borrowed
SELECT m.Name AS MemberName, COUNT(br.BookID) AS TotalBooksBorrowed
FROM Members m
LEFT JOIN BorrowRecords br ON m.MemberID = br.MemberID
GROUP BY m.Name;

-- 4.2 Most popular genre based on borrow count
SELECT b.Genre, COUNT(*) AS BorrowCount
FROM BorrowRecords br
JOIN Books b ON br.BookID = b.BookID
GROUP BY b.Genre
ORDER BY BorrowCount DESC;

-- 4.3 Members who borrowed more than one book
SELECT m.Name AS MemberName, COUNT(br.BookID) AS TotalBooksBorrowed
FROM Members m
JOIN BorrowRecords br ON m.MemberID = br.MemberID
GROUP BY m.Name
HAVING COUNT(br.BookID) > 1;

-- 4.4 Bonus Report 1: List all returned books
SELECT b.Title AS BookTitle, m.Name AS BorrowedBy, br.ReturnDate
FROM BorrowRecords br
JOIN Members m ON br.MemberID = m.MemberID
JOIN Books b ON br.BookID = b.BookID
WHERE br.ReturnDate IS NOT NULL;

-- 4.5 Bonus Report 2: Members who have not returned any book yet
SELECT DISTINCT m.Name AS MemberName
FROM Members m
JOIN BorrowRecords br ON m.MemberID = br.MemberID
WHERE br.ReturnDate IS NULL;
