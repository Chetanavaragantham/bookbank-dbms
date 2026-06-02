-- =============================================================
-- BOOK BANK DATABASE MANAGEMENT SYSTEM
-- Queries: Full SQL Operations Reference
-- Dialect: MySQL 8.0+
-- =============================================================

USE bookbank_db;

-- =============================================================
-- SECTION 1: DDL OPERATIONS
-- =============================================================

-- 1.1 CREATE — Already in schema.sql (creating database + tables)

-- 1.2 ALTER — Add a column
ALTER TABLE STUDENT ADD COLUMN SCHOLARSHIP_STATUS ENUM('Y','N') DEFAULT 'N';

-- 1.3 ALTER — Modify a column
ALTER TABLE BOOK MODIFY COLUMN EDITION VARCHAR(30) NOT NULL;

-- 1.4 DROP COLUMN
ALTER TABLE STUDENT DROP COLUMN SCHOLARSHIP_STATUS;

-- 1.5 RENAME column
ALTER TABLE BOOK RENAME COLUMN CHECK_AVAILABILITY TO IS_AVAILABLE;

-- 1.6 COMMENT on a table
ALTER TABLE STUDENT_ACCOUNT COMMENT = 'Tracks all book issue and return transactions';

-- 1.7 TRUNCATE — Remove all rows but keep structure
-- TRUNCATE TABLE STUDENT_ACCOUNT;   -- commented out to preserve demo data

-- 1.8 DROP TABLE (example — not executed to keep data)
-- DROP TABLE IF EXISTS STUDENT_PHONE;


-- =============================================================
-- SECTION 2: DML OPERATIONS
-- =============================================================

-- 2.1 SELECT — Specific columns
SELECT STU_ID, STU_NAME, STU_CLASS
FROM STUDENT;

-- 2.2 SELECT ALL
SELECT * FROM BOOK;

-- 2.3 INSERT — New student
INSERT INTO STUDENT (STU_NAME, STU_CLASS, EMAIL, ADDRESS1, CITY, PINCODE)
VALUES ('Rahul Verma', '10', 'rahul.verma@student.edu', '9 Lake View', 'Hyderabad', '500034');

-- 2.4 UPDATE — Update return date and fine for a record
UPDATE STUDENT_ACCOUNT
SET RETURN_DATE = CURDATE(),
    FINE_AMOUNT = 75.00
WHERE REGISTRATION_ID = 3;

-- 2.5 DELETE — Remove a student record (use with care in production)
DELETE FROM STUDENT
WHERE STU_ID = 7;  -- removes the test record inserted above

-- 2.6 ORDER BY — Students ordered by class
SELECT STU_NAME, STU_CLASS
FROM STUDENT
ORDER BY STU_CLASS ASC, STU_NAME ASC;


-- =============================================================
-- SECTION 3: AGGREGATE FUNCTIONS
-- =============================================================

-- 3.1 COUNT — Total books in library
SELECT COUNT(*) AS total_books FROM BOOK;

-- 3.2 COUNT — Books currently issued (not returned)
SELECT COUNT(*) AS books_currently_issued
FROM STUDENT_ACCOUNT
WHERE RETURN_DATE IS NULL;

-- 3.3 MIN — Smallest fine ever charged
SELECT MIN(FINE_AMOUNT) AS min_fine FROM STUDENT_ACCOUNT;

-- 3.4 MAX — Largest fine charged
SELECT MAX(FINE_AMOUNT) AS max_fine FROM STUDENT_ACCOUNT;

-- 3.5 SUM — Total fine collected
SELECT SUM(FINE_AMOUNT) AS total_fines_collected FROM STUDENT_ACCOUNT;

-- 3.6 AVG — Average fine per transaction
SELECT ROUND(AVG(FINE_AMOUNT), 2) AS avg_fine FROM STUDENT_ACCOUNT;


-- =============================================================
-- SECTION 4: LOGICAL OPERATORS
-- =============================================================

-- 4.1 AND — Students from Hyderabad in Class 10 or higher
SELECT STU_NAME, STU_CLASS, CITY
FROM STUDENT
WHERE CITY = 'Hyderabad' AND STU_CLASS >= '10';

-- 4.2 OR — Books that are unavailable OR have fewer than 3 copies
SELECT BOOK_NAME, IS_AVAILABLE, TOTAL_COPIES
FROM BOOK
WHERE IS_AVAILABLE = 'N' OR TOTAL_COPIES < 3;

-- 4.3 NOT — Students whose caste is NOT listed (NULL / unknown)
SELECT STU_NAME, CASTE_NAME
FROM STUDENT
WHERE NOT (CASTE_NAME IS NULL);


-- =============================================================
-- SECTION 5: JOIN OPERATIONS
-- =============================================================

-- 5.1 INNER JOIN — Students with their issued book names
SELECT s.STU_NAME, b.BOOK_NAME, sa.ISSUE_DATE, sa.RETURN_DATE
FROM STUDENT_ACCOUNT sa
INNER JOIN STUDENT s  ON sa.STU_ID    = s.STU_ID
INNER JOIN BOOK    b  ON sa.BOOK_CODE = b.BOOK_CODE;

-- 5.2 LEFT OUTER JOIN — All students, even those with no issued books
SELECT s.STU_NAME, s.STU_CLASS, sa.REGISTRATION_ID, sa.ISSUE_DATE
FROM STUDENT s
LEFT JOIN STUDENT_ACCOUNT sa ON s.STU_ID = sa.STU_ID;

-- 5.3 RIGHT OUTER JOIN — All issue records even if student data is missing
SELECT sa.REGISTRATION_ID, sa.ISSUE_DATE, s.STU_NAME
FROM STUDENT s
RIGHT JOIN STUDENT_ACCOUNT sa ON s.STU_ID = sa.STU_ID;

-- 5.4 CROSS JOIN — Cartesian product: every student paired with every admin
SELECT s.STU_NAME, a.ADMIN_NAME
FROM STUDENT s
CROSS JOIN ADMINISTRATOR a;

-- 5.5 NATURAL JOIN — Auto-join on matching column names
-- (Works when column names are identical across tables)
-- SELECT * FROM STUDENT NATURAL JOIN STUDENT_ACCOUNT;

-- 5.6 UNION — Combine all names (students + admins) into one list
SELECT STU_NAME  AS person_name, 'Student'       AS role FROM STUDENT
UNION
SELECT ADMIN_NAME,               'Administrator' AS role FROM ADMINISTRATOR;


-- =============================================================
-- SECTION 6: GROUP BY & HAVING
-- =============================================================

-- 6.1 GROUP BY — Total copies per author
SELECT AUTHOR_NAME, SUM(TOTAL_COPIES) AS total_copies
FROM BOOK
GROUP BY AUTHOR_NAME
ORDER BY total_copies DESC;

-- 6.2 GROUP BY + HAVING — Students who have been issued more than 1 book
SELECT s.STU_NAME, COUNT(sa.REGISTRATION_ID) AS books_issued
FROM STUDENT_ACCOUNT sa
INNER JOIN STUDENT s ON sa.STU_ID = s.STU_ID
GROUP BY s.STU_ID, s.STU_NAME
HAVING COUNT(sa.REGISTRATION_ID) > 1;

-- 6.3 GROUP BY — Fine total per student
SELECT s.STU_NAME, SUM(sa.FINE_AMOUNT) AS total_fine_paid
FROM STUDENT_ACCOUNT sa
JOIN STUDENT s ON sa.STU_ID = s.STU_ID
GROUP BY s.STU_ID, s.STU_NAME
ORDER BY total_fine_paid DESC;


-- =============================================================
-- SECTION 7: SQL CONSTRAINTS DEMO
-- =============================================================

-- 7.1 NOT NULL violation (will error — for documentation only)
-- INSERT INTO STUDENT (STU_CLASS, EMAIL, ADDRESS1, PINCODE)
-- VALUES ('10', 'test@test.com', 'Some Address', '500001');
-- Error: STU_NAME cannot be NULL

-- 7.2 UNIQUE violation (will error — for documentation only)
-- INSERT INTO BOOK (BOOK_NAME, EDITION, AUTHOR_NAME)
-- VALUES ('Mathematics Class 10', '5th', 'R.D. Sharma');
-- Error: Duplicate entry violates UNQ_BOOK constraint

-- 7.3 CHECK constraint violation (will error — for documentation only)
-- INSERT INTO STUDENT (STU_NAME, STU_CLASS, EMAIL, ADDRESS1, PINCODE)
-- VALUES ('Test', '13', 'x@x.com', 'Address', '500001');
-- Error: STU_CLASS must be between 5 and 12

-- 7.4 FOREIGN KEY violation (will error — for documentation only)
-- INSERT INTO STUDENT_ACCOUNT (STU_ID, BOOK_CODE, ADMIN_ID, ISSUE_DATE)
-- VALUES (999, 1, 1, CURDATE());
-- Error: STU_ID 999 does not exist in STUDENT table

-- 7.5 DEFAULT constraint demo — insert without specifying city
INSERT INTO STUDENT (STU_NAME, STU_CLASS, EMAIL, ADDRESS1, PINCODE)
VALUES ('Test Student', '6', 'test.stu@school.edu', 'Unknown Street', '500000');
-- CITY will default to 'Unknown'
SELECT STU_NAME, CITY FROM STUDENT WHERE EMAIL = 'test.stu@school.edu';
DELETE FROM STUDENT WHERE EMAIL = 'test.stu@school.edu';


-- =============================================================
-- SECTION 8: USEFUL BUSINESS QUERIES (Bonus)
-- =============================================================

-- 8.1 Currently issued books (overdue candidates)
SELECT s.STU_NAME, b.BOOK_NAME, sa.ISSUE_DATE,
       DATEDIFF(CURDATE(), sa.ISSUE_DATE) AS days_elapsed
FROM STUDENT_ACCOUNT sa
JOIN STUDENT s ON sa.STU_ID    = s.STU_ID
JOIN BOOK    b ON sa.BOOK_CODE = b.BOOK_CODE
WHERE sa.RETURN_DATE IS NULL
ORDER BY days_elapsed DESC;

-- 8.2 Book availability report
SELECT BOOK_NAME, AUTHOR_NAME, EDITION, IS_AVAILABLE, TOTAL_COPIES
FROM BOOK
ORDER BY IS_AVAILABLE ASC, BOOK_NAME ASC;

-- 8.3 Fine summary report
SELECT
    s.STU_NAME,
    COUNT(sa.REGISTRATION_ID)        AS total_issues,
    SUM(sa.FINE_AMOUNT)              AS total_fines,
    MAX(sa.FINE_AMOUNT)              AS highest_single_fine
FROM STUDENT_ACCOUNT sa
JOIN STUDENT s ON sa.STU_ID = s.STU_ID
GROUP BY s.STU_ID, s.STU_NAME
HAVING SUM(sa.FINE_AMOUNT) > 0
ORDER BY total_fines DESC;
