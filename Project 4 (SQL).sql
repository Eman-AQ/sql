create database librarydb;
go

use librarydb;

create table books(
bookid int primary key,
title varchar(100),
author varchar(100),
genre varchar(50),
publicationyear int,
availabilitystatus varchar(20),
categoryid int

);
create table members(
memberid int primary key,
name varchar(100),
contact varchar(50),
membershiptype varchar(20),
registrationdate date
);
create table memberbook(
id int primary key,
memberid int,
bookid int,
borrowingdate date,
deudate date,
returndate date,
foreign key(memberid) references members(memberid),
foreign key (bookid) references books(bookid)
);
create table librarystaff(
staffid int primary key,
Name varchar(100),
contact varchar(50),
assignedsection varchar(50),
employmentdate date
);
create table catigories(
categoryid int primary key,
name varchar(50),
description varchar(200)
);
create table reservations(
reservationid int primary key,
memberid int,
bookid int,
reservationdate date,
status varchar(20),
foreign key(memberid) references members(memberid),
foreign key(bookid) references books(bookid)
);
create table financialfines(
fineid int primary key,
memberid int,
amount decimal(5,2),
paymentstatus varchar(20),
foreign key(memberid) references members(memberid)
);

INSERT INTO catigories (CategoryID, Name, Description) VALUES
(1, 'Programming', 'Books about programming languages and coding'),
(2, 'Database', 'Books about databases and SQL'),
(3, 'Science Fiction', 'Fictional science-based stories'),
(4, 'Networking', 'Books about computer networks'),
(5, 'Mathematics', 'Books about mathematics and logic');

INSERT INTO Books (BookID, Title, Author, Genre, PublicationYear, AvailabilityStatus, CategoryID) VALUES
(1, 'SQL for Beginners', 'John Smith', 'Education', 2020, 'Available', 2),
(2, 'Database Fundamentals', 'Maria Brown', 'Education', 2019, 'Available', 2),
(3, 'C# Programming', 'Ahmed Ali', 'Programming', 2021, 'Borrowed', 1),
(4, 'The Time Machine', 'H. G. Wells', 'Science Fiction', 1895, 'Available', 3),
(5, 'Network Basics', 'David Johnson', 'Technology', 2018, 'Available', 4),
(6, 'Discrete Mathematics', 'Kenneth Rosen', 'Education', 2017, 'Available', 5);

INSERT INTO Members (MemberID, Name, Contact, MembershipType, RegistrationDate, Email) VALUES
(1, 'Lina', '0791111111', 'Student', '2025-01-01', 'lina@gmail.com'),
(2, 'Omar', '0792222222', 'Student', '2024-06-05', 'omar@gmail.com'),
(3, 'Sara', '0793333333', 'Teacher', '2025-01-01', 'sara@gmail.com'),
(4, 'Khaled', '0794444444', 'Visitor', '2024-01-07', 'khaled@gmail.com'),
(5, 'Noor', '0795555555', 'Student', '2024-01-10', 'noor@gmail.com');

INSERT INTO LibraryStaff (StaffID, Name, Contact, AssignedSection, EmploymentDate) VALUES
(1, 'Rana', '0781111111', 'Programming Section', '2022-03-10'),
(2, 'Majd', '0782222222', 'Database Section', '2021-06-15'),
(3, 'Huda', '0783333333', 'Science Fiction Section', '2020-09-20'),
(4, 'Anas', '0784444444', 'Networking Section', '2023-01-05'),
(5, 'Reem', '0785555555', 'Mathematics Section', '2022-11-11');

INSERT INTO MemberBook (ID, MemberID, BookID, BorrowingDate, deudate, ReturnDate) VALUES
(1, 1, 1, '2024-01-02', '2024-01-09', '2024-01-08'),
(2, 2, 1, '2024-01-03', '2024-01-10', '2024-01-12'),
(3, 3, 1, '2024-01-05', '2024-01-12', '2024-01-11'),
(4, 4, 1, '2024-01-08', '2024-01-15', NULL),
(5, 2, 3, '2024-02-01', '2024-02-08', '2024-02-07'),
(6, 5, 3, '2024-02-10', '2024-02-17', '2024-02-20'),
(7, 3, 2, '2025-01-01', '2025-01-08', '2025-01-05'),
(8, 1, 4, '2024-03-01', '2024-03-08', NULL),
(9, 6, 5, '2024-01-09', '2024-01-16', '2024-01-14'),
(10, 5, 6, '2024-04-01', '2024-04-08', '2024-04-08');

INSERT INTO Reservations (ReservationID, MemberID, BookID, ReservationDate, Status) VALUES
(1, 1, 2, '2025-01-02', 'Pending'),
(2, 2, 4, '2024-06-06', 'Completed'),
(3, 3, 1, '2025-01-03', 'Cancelled'),
(4, 4, 5, '2024-01-09', 'Pending'),
(5, 5, 3, '2024-02-11', 'Completed');

INSERT INTO FinancialFines (FineID, MemberID, Amount, PaymentStatus) VALUES
(1, 2, 5.00, 'Paid'),
(2, 5, 7.50, 'Unpaid'),
(3, 4, 3.00, 'Unpaid'),
(4, 1, 2.50, 'Paid'),
(5, 3, 4.00, 'Paid');

SELECT *
FROM Members
WHERE RegistrationDate = '2025-01-01';

SELECT *
FROM Books
WHERE Title = 'Database Fundamentals';

ALTER TABLE Members
ADD Email VARCHAR(100);

INSERT INTO Members
VALUES (6, 'eman', '0795234104', 'Student', '2024-06-05', 'eman akram@gmail.com');

SELECT DISTINCT M.*
FROM Members M
JOIN Reservations R ON M.MemberID = R.MemberID;

SELECT DISTINCT M.*
FROM Members M
JOIN MemberBook MB ON M.MemberID = MB.MemberID
JOIN Books B ON MB.BookID = B.BookID
WHERE B.Title = 'SQL for Beginners';

SELECT DISTINCT M.*
FROM Members M
JOIN MemberBook MB ON M.MemberID = MB.MemberID
JOIN Books B ON MB.BookID = B.BookID
WHERE B.Title = 'C# Programming'
AND MB.ReturnDate IS NOT NULL;

SELECT *
FROM MemberBook
WHERE ReturnDate > deudate;

SELECT BookID, COUNT(*) AS BorrowCount
FROM MemberBook
GROUP BY BookID
HAVING COUNT(*) > 3;

SELECT DISTINCT M.*
FROM Members M
JOIN MemberBook MB ON M.MemberID = MB.MemberID
WHERE MB.BorrowingDate BETWEEN '2024-01-01' AND '2024-01-10';

SELECT COUNT(*) AS TotalBooks
FROM Books;

SELECT *
FROM MemberBook
WHERE ReturnDate IS NULL;

SELECT DISTINCT M.*
FROM Members M
JOIN MemberBook MB ON M.MemberID = MB.MemberID
JOIN Books B ON MB.BookID = B.BookID
JOIN catigories C ON B.CategoryID = C.categoryid
WHERE C.Name = 'Science Fiction';



SELECT * FROM catigories;
SELECT * FROM Books;
SELECT * FROM Members;
SELECT * FROM LibraryStaff;
SELECT * FROM MemberBook;
SELECT * FROM Reservations;
SELECT * FROM FinancialFines;