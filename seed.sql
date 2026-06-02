-- =============================================================
-- BOOK BANK DATABASE MANAGEMENT SYSTEM
-- Seed: Sample Data
-- =============================================================

USE bookbank_db;

-- -------------------------------------------------------------
-- ADMINISTRATOR
-- -------------------------------------------------------------
INSERT INTO ADMINISTRATOR (ADMIN_NAME, ADMIN_PH_NO, ADMIN_EMAIL) VALUES
('Ravi Kumar',       '9876543210', 'ravi.kumar@bookbank.edu'),
('Sunita Sharma',    '9123456789', 'sunita.sharma@bookbank.edu'),
('Mohan Das',        '9988776655', 'mohan.das@bookbank.edu');

-- -------------------------------------------------------------
-- STUDENT
-- -------------------------------------------------------------
INSERT INTO STUDENT (STU_NAME, STU_CLASS, EMAIL, ADDRESS1, CITY, PINCODE,
                     CASTE_NAME, PARENT_OCCUPATION, PARENT_INCOME) VALUES
('Aarav Mehta',     '10', 'aarav.mehta@student.edu',   'House No 12, MG Road',     'Hyderabad', '500001', 'OBC',  'Farmer',         85000.00),
('Priya Reddy',     '12', 'priya.reddy@student.edu',   'Flat 4B, Jubilee Hills',   'Hyderabad', '500033', 'SC',   'Daily Labour',   42000.00),
('Kiran Babu',      '9',  'kiran.babu@student.edu',    '22 Nehru Nagar',           'Warangal',  '506002', 'ST',   'Agriculture',    60000.00),
('Divya Nair',      '11', 'divya.nair@student.edu',    'Plot 88, Kukatpally',      'Hyderabad', '500072', 'OBC',  'Shopkeeper',    120000.00),
('Suresh Yadav',    '8',  'suresh.yadav@student.edu',  '5 Gandhi Street',          'Nizamabad', '503001', 'SC',   'Daily Labour',   35000.00),
('Meena Patel',     '7',  'meena.patel@student.edu',   '101 Shivaji Colony',       'Karimnagar','505001', 'OBC',  'Tailor',         55000.00);

-- -------------------------------------------------------------
-- STUDENT_PHONE (Multivalued)
-- -------------------------------------------------------------
INSERT INTO STUDENT_PHONE (STU_ID, PHONE_NO) VALUES
(1, '9000111222'),
(1, '9000333444'),   -- Aarav has two phone numbers
(2, '9111222333'),
(3, '9222333444'),
(4, '9333444555'),
(5, '9444555666'),
(6, '9555666777');

-- -------------------------------------------------------------
-- BOOK
-- -------------------------------------------------------------
INSERT INTO BOOK (BOOK_NAME, EDITION, AUTHOR_NAME, CHECK_AVAILABILITY, TOTAL_COPIES) VALUES
('Mathematics Class 10',            '5th', 'R.D. Sharma',       'Y', 5),
('Science Class 9',                 '3rd', 'Lakhmir Singh',     'Y', 4),
('English Literature Class 12',     '2nd', 'NCERT',             'Y', 6),
('Social Studies Class 8',          '4th', 'NCERT',             'N', 3),
('Physics Class 11',                '6th', 'H.C. Verma',        'Y', 7),
('Chemistry Class 12',              '3rd', 'P. Bahadur',        'Y', 2),
('Biology Class 11',                '2nd', 'Trueman',           'N', 4),
('Computer Science Class 12',       '1st', 'Sumita Arora',      'Y', 3);

-- -------------------------------------------------------------
-- STUDENT_ACCOUNT (Issue records)
-- -------------------------------------------------------------
INSERT INTO STUDENT_ACCOUNT (STU_ID, BOOK_CODE, ADMIN_ID, ISSUE_DATE, RETURN_DATE, BOOKS_TAKEN, FINE_AMOUNT) VALUES
(1, 1, 1, '2024-07-01', '2024-12-31', 1,   0.00),   -- returned on time
(2, 3, 1, '2024-07-03', '2024-12-28', 1,   0.00),
(3, 5, 2, '2024-07-05', NULL,         1,   0.00),   -- still issued
(4, 6, 2, '2024-06-10', '2024-12-10', 1,  50.00),   -- returned late, fine applied
(5, 2, 3, '2024-07-08', NULL,         1,   0.00),
(6, 8, 3, '2024-07-10', '2025-01-15', 1, 100.00),   -- returned very late
(1, 5, 1, '2025-01-06', NULL,         1,   0.00),   -- Aarav issued again new semester
(2, 7, 1, '2025-01-07', NULL,         1,   0.00);
