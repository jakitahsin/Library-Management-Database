-- Library Management System
-- Course: SE223 Database System
-- DBMS: MySQL (XAMPP)

-- @S0: Create the database
CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;
DROP TABLE IF EXISTS fine, borrow, staff, member, book, category;

-- ===================== CREATE TABLES =====================

-- @T1: category table
CREATE TABLE category (
    category_id   INT PRIMARY KEY,
    category_name VARCHAR(40) NOT NULL UNIQUE
);

-- @T2: book table
CREATE TABLE book (
    book_id     INT PRIMARY KEY,
    title       VARCHAR(100) NOT NULL,
    author      VARCHAR(60)  NOT NULL,
    category_id INT NOT NULL,
    price       DECIMAL(8,2) CHECK (price > 0),
    copies      INT NOT NULL CHECK (copies >= 0),
    FOREIGN KEY (category_id) REFERENCES category(category_id)
);

-- @T3: member table
CREATE TABLE member (
    member_id  INT PRIMARY KEY,
    name       VARCHAR(50) NOT NULL,
    phone      VARCHAR(15) NOT NULL UNIQUE,
    email      VARCHAR(60) UNIQUE,
    join_date  DATE NOT NULL
);

-- @T4: staff table
CREATE TABLE staff (
    staff_id  INT PRIMARY KEY,
    name      VARCHAR(50) NOT NULL,
    phone     VARCHAR(15) NOT NULL UNIQUE,
    salary    DECIMAL(10,2) CHECK (salary > 0)
);

-- @T5: borrow table
CREATE TABLE borrow (
    borrow_id   INT PRIMARY KEY,
    member_id   INT NOT NULL,
    book_id     INT NOT NULL,
    staff_id    INT NOT NULL,
    borrow_date DATE NOT NULL,
    due_date    DATE NOT NULL,
    return_date DATE,
    CHECK (due_date >= borrow_date),
    FOREIGN KEY (member_id) REFERENCES member(member_id),
    FOREIGN KEY (book_id)   REFERENCES book(book_id),
    FOREIGN KEY (staff_id)  REFERENCES staff(staff_id)
);

-- @T6: fine table
CREATE TABLE fine (
    fine_id   INT PRIMARY KEY,
    borrow_id INT NOT NULL UNIQUE,
    amount    DECIMAL(8,2) NOT NULL CHECK (amount > 0),
    paid      VARCHAR(3) NOT NULL CHECK (paid IN ('Yes','No')),
    FOREIGN KEY (borrow_id) REFERENCES borrow(borrow_id)
);

-- @T7: Check that all tables are created
SHOW TABLES;

-- @T8: Check the structure of the borrow table
DESCRIBE borrow;

-- ===================== INSERT DATA =====================

-- @I1: insert into category
INSERT INTO category VALUES
(1, 'Programming'),
(2, 'Database'),
(3, 'Mathematics'),
(4, 'Novel'),
(5, 'History');

-- @I2: insert into book
INSERT INTO book VALUES
(101, 'Learn C Programming',       'Tamim Shahriar',  1, 350.00, 5),
(102, 'Java for Beginners',        'Herbert Schildt', 1, 650.00, 3),
(103, 'Database System Concepts',  'Silberschatz',    2, 900.00, 4),
(104, 'SQL in 10 Minutes',         'Ben Forta',       2, 400.00, 2),
(105, 'Discrete Mathematics',      'Kenneth Rosen',   3, 800.00, 3),
(106, 'Himu',                      'Humayun Ahmed',   4, 250.00, 6),
(107, 'Feluda Samagra',            'Satyajit Ray',    4, 550.00, 2),
(108, 'Python Crash Course',       'Eric Matthes',    1, 700.00, 1);

-- @I3: insert into member
INSERT INTO member VALUES
(1, 'Rahim Uddin',   '01710000001', 'rahim@gmail.com',  '2026-01-10'),
(2, 'Karim Hasan',   '01710000002', 'karim@gmail.com',  '2026-02-05'),
(3, 'Nadia Islam',   '01710000003', 'nadia@gmail.com',  '2026-02-20'),
(4, 'Sumon Ahmed',   '01710000004', NULL,               '2026-03-15'),
(5, 'Tania Akter',   '01710000005', 'tania@gmail.com',  '2026-04-01'),
(6, 'Fahim Khan',    '01710000006', 'fahim@gmail.com',  '2026-05-12');

-- @I4: insert into staff
INSERT INTO staff VALUES
(1, 'Mr. Jamal',  '01810000001', 25000.00),
(2, 'Ms. Rupa',   '01810000002', 22000.00),
(3, 'Mr. Habib',  '01810000003', 20000.00);

-- @I5: insert into borrow
INSERT INTO borrow VALUES
(1, 1, 103, 1, '2026-10-01', '2026-10-15', '2026-10-14'),
(2, 2, 101, 2, '2026-10-03', '2026-10-17', '2026-10-25'),
(3, 3, 106, 1, '2026-10-05', '2026-10-19', '2026-10-18'),
(4, 1, 104, 3, '2026-10-10', '2026-10-24', '2026-11-02'),
(5, 4, 105, 2, '2026-10-12', '2026-10-26', NULL),
(6, 5, 102, 1, '2026-10-20', '2026-11-03', '2026-11-01'),
(7, 2, 108, 3, '2026-11-01', '2026-11-15', '2026-11-20'),
(8, 3, 107, 2, '2026-11-05', '2026-11-19', NULL),
(9, 1, 106, 1, '2026-11-10', '2026-11-24', NULL),
(10, 5, 103, 3, '2026-11-15', '2026-11-29', NULL);

-- @I6: insert into fine
INSERT INTO fine VALUES
(1, 2, 80.00,  'Yes'),
(2, 4, 90.00,  'No'),
(3, 7, 50.00,  'No');

-- @I7: Check number of rows in each table
SELECT 'category' AS table_name, COUNT(*) AS total_rows FROM category
UNION ALL SELECT 'book',   COUNT(*) FROM book
UNION ALL SELECT 'member', COUNT(*) FROM member
UNION ALL SELECT 'staff',  COUNT(*) FROM staff
UNION ALL SELECT 'borrow', COUNT(*) FROM borrow
UNION ALL SELECT 'fine',   COUNT(*) FROM fine;

-- ===================== QUERIES =====================

-- @Q1: Show all books
SELECT * FROM book;

-- @Q2: Books that cost more than 500 taka
SELECT title, author, price
FROM book
WHERE price > 500
ORDER BY price DESC;

-- @Q3: Books not returned yet
SELECT borrow_id, member_id, book_id, due_date
FROM borrow
WHERE return_date IS NULL;

-- @Q4: Book list with category name (JOIN)
SELECT b.title, b.author, c.category_name
FROM book b
JOIN category c ON b.category_id = c.category_id
ORDER BY b.book_id;

-- @Q5: Who borrowed which book (JOIN 3 tables)
SELECT m.name AS member, bk.title AS book, br.borrow_date
FROM borrow br
JOIN member m  ON br.member_id = m.member_id
JOIN book bk   ON br.book_id = bk.book_id
ORDER BY br.borrow_date;

-- @Q6: All members and their borrow count (LEFT JOIN)
SELECT m.name, COUNT(br.borrow_id) AS total_borrow
FROM member m
LEFT JOIN borrow br ON m.member_id = br.member_id
GROUP BY m.name
ORDER BY total_borrow DESC;

-- @Q7: Using COUNT, SUM, AVG, MIN, MAX on books
SELECT COUNT(*)           AS total_books,
       SUM(copies)        AS total_copies,
       ROUND(AVG(price),2) AS avg_price,
       MIN(price)         AS min_price,
       MAX(price)         AS max_price
FROM book;

-- @Q8: Number of books in each category (GROUP BY)
SELECT c.category_name, COUNT(b.book_id) AS books
FROM category c
JOIN book b ON c.category_id = b.category_id
GROUP BY c.category_name
ORDER BY books DESC;

-- @Q9: Members who borrowed more than 1 book (HAVING)
SELECT member_id, COUNT(*) AS total_borrow
FROM borrow
GROUP BY member_id
HAVING COUNT(*) > 1
ORDER BY member_id;

-- @Q10: Books with price above the average price (subquery)
SELECT title, price
FROM book
WHERE price > (SELECT AVG(price) FROM book)
ORDER BY price DESC;

-- @Q11: Members who never borrowed any book (subquery)
SELECT name
FROM member
WHERE member_id NOT IN (SELECT member_id FROM borrow);

-- @Q12: Total unpaid fine
SELECT SUM(amount) AS unpaid_fine
FROM fine
WHERE paid = 'No';

-- ===================== UPDATE =====================

-- @U1: Member returns book of borrow 5
UPDATE borrow SET return_date = '2026-11-28' WHERE borrow_id = 5;
SELECT borrow_id, return_date FROM borrow WHERE borrow_id = 5;

-- @U2: Fine 2 is paid now
UPDATE fine SET paid = 'Yes' WHERE fine_id = 2;
SELECT * FROM fine ORDER BY fine_id;

-- ===================== DELETE =====================

-- @D1: Delete member who never borrowed
DELETE FROM member WHERE member_id = 6;
SELECT member_id, name FROM member;

-- ===================== CONSTRAINT TEST (these must give error) =====================

-- @E1: CHECK test - book price can not be negative
INSERT INTO book VALUES (109, 'Test Book', 'Test', 1, -100.00, 1);

-- @E2: FOREIGN KEY test - can not delete a book that is in borrow table
DELETE FROM book WHERE book_id = 103;
