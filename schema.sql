-- =============================================================
-- BOOK BANK DATABASE MANAGEMENT SYSTEM
-- Schema: Database & Table Definitions
-- Dialect: MySQL 8.0+
-- =============================================================

CREATE DATABASE IF NOT EXISTS bookbank_db;
USE bookbank_db;

-- -------------------------------------------------------------
-- Table: ADMINISTRATOR
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS ADMINISTRATOR (
    ADMIN_ID        INT             NOT NULL AUTO_INCREMENT,
    ADMIN_NAME      VARCHAR(100)    NOT NULL,
    ADMIN_PH_NO     VARCHAR(15)     NOT NULL UNIQUE,
    ADMIN_EMAIL     VARCHAR(100)    NOT NULL UNIQUE,
    CREATED_AT      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT PK_ADMIN PRIMARY KEY (ADMIN_ID),
    CONSTRAINT CHK_ADMIN_PHONE CHECK (ADMIN_PH_NO REGEXP '^[0-9]{10,15}$')
);

-- -------------------------------------------------------------
-- Table: STUDENT
-- Composite attributes: ADDRESS (street, city, pincode)
--                       PERSONAL_DETAILS (caste, parent_occupation, parent_income)
-- Multivalued attribute: PHONE_NO handled in STUDENT_PHONE table
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS STUDENT (
    STU_ID              INT             NOT NULL AUTO_INCREMENT,
    STU_NAME            VARCHAR(100)    NOT NULL,
    STU_CLASS           VARCHAR(10)     NOT NULL,
    EMAIL               VARCHAR(100)    NOT NULL UNIQUE,

    -- Composite: ADDRESS
    ADDRESS1            VARCHAR(200)    NOT NULL,
    CITY                VARCHAR(50)     NOT NULL DEFAULT 'Unknown',
    PINCODE             VARCHAR(10)     NOT NULL,

    -- Composite: PERSONAL DETAILS
    CASTE_NAME          VARCHAR(50),
    PARENT_OCCUPATION   VARCHAR(100),
    PARENT_INCOME       DECIMAL(12, 2)  CHECK (PARENT_INCOME >= 0),

    REGISTERED_AT       TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT PK_STUDENT   PRIMARY KEY (STU_ID),
    CONSTRAINT CHK_CLASS    CHECK (STU_CLASS IN ('5','6','7','8','9','10','11','12')),
    CONSTRAINT CHK_PINCODE  CHECK (PINCODE REGEXP '^[0-9]{6}$')
);

-- -------------------------------------------------------------
-- Table: STUDENT_PHONE (Multivalued attribute of STUDENT)
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS STUDENT_PHONE (
    PHONE_ID    INT         NOT NULL AUTO_INCREMENT,
    STU_ID      INT         NOT NULL,
    PHONE_NO    VARCHAR(15) NOT NULL,

    CONSTRAINT PK_PHONE         PRIMARY KEY (PHONE_ID),
    CONSTRAINT FK_PHONE_STUDENT FOREIGN KEY (STU_ID)
        REFERENCES STUDENT(STU_ID) ON DELETE CASCADE,
    CONSTRAINT CHK_PHONE_NO     CHECK (PHONE_NO REGEXP '^[0-9]{10,15}$')
);

-- -------------------------------------------------------------
-- Table: BOOK
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS BOOK (
    BOOK_CODE           INT             NOT NULL AUTO_INCREMENT,
    BOOK_NAME           VARCHAR(200)    NOT NULL,
    EDITION             VARCHAR(20)     NOT NULL DEFAULT '1st',
    AUTHOR_NAME         VARCHAR(100)    NOT NULL,
    CHECK_AVAILABILITY  ENUM('Y','N')   NOT NULL DEFAULT 'Y',
    TOTAL_COPIES        INT             NOT NULL DEFAULT 1,
    ADDED_ON            TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT PK_BOOK  PRIMARY KEY (BOOK_CODE),
    CONSTRAINT CHK_COPIES CHECK (TOTAL_COPIES >= 0),
    CONSTRAINT UNQ_BOOK UNIQUE (BOOK_NAME, AUTHOR_NAME, EDITION)
);

-- -------------------------------------------------------------
-- Table: STUDENT_ACCOUNT (Issue / Return tracking)
-- -------------------------------------------------------------
CREATE TABLE IF NOT EXISTS STUDENT_ACCOUNT (
    REGISTRATION_ID     INT             NOT NULL AUTO_INCREMENT,
    STU_ID              INT             NOT NULL,
    BOOK_CODE           INT             NOT NULL,
    ADMIN_ID            INT             NOT NULL,
    ISSUE_DATE          DATE            NOT NULL,
    RETURN_DATE         DATE,
    BOOKS_TAKEN         INT             NOT NULL DEFAULT 1,
    FINE_AMOUNT         DECIMAL(8, 2)   NOT NULL DEFAULT 0.00,

    CONSTRAINT PK_ACCOUNT           PRIMARY KEY (REGISTRATION_ID),
    CONSTRAINT FK_ACCOUNT_STUDENT   FOREIGN KEY (STU_ID)
        REFERENCES STUDENT(STU_ID)      ON DELETE RESTRICT,
    CONSTRAINT FK_ACCOUNT_BOOK      FOREIGN KEY (BOOK_CODE)
        REFERENCES BOOK(BOOK_CODE)      ON DELETE RESTRICT,
    CONSTRAINT FK_ACCOUNT_ADMIN     FOREIGN KEY (ADMIN_ID)
        REFERENCES ADMINISTRATOR(ADMIN_ID) ON DELETE RESTRICT,
    CONSTRAINT CHK_RETURN_DATE      CHECK (RETURN_DATE IS NULL OR RETURN_DATE >= ISSUE_DATE),
    CONSTRAINT CHK_FINE             CHECK (FINE_AMOUNT >= 0),
    CONSTRAINT CHK_BOOKS_TAKEN      CHECK (BOOKS_TAKEN > 0)
);
