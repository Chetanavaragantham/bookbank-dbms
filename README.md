# 📚 Book Bank — Database Management System

A relational database project for managing a school **Book Bank** — a library system that issues free textbooks to students (Classes 5–12), tracks returns, and generates fines for overdue books.

> **Academic project completed in 2022** as part of a Database Management Systems course.  
> The original presentation with ER diagrams and SQL screenshots is available here: [View Presentation (Google Drive)](https://docs.google.com/presentation/d/1VgrtyTJP51GM5r57_JOKVxZd3_tCvhkd/edit?usp=sharing&ouid=118308907528196928195&rtpof=true&sd=true)

---

## 🗂️ Project Structure

```
bookbank-dbms/
├── schema.sql      # Database and table definitions (DDL)
├── seed.sql        # Sample data (INSERT statements)
├── queries.sql     # All SQL operations with comments
└── README.md       # This file
```

---

## 🏗️ Entity-Relationship Overview

### Entities & Attributes

| Entity | Primary Key | Key Attributes |
|--------|------------|----------------|
| **STUDENT** | STU_ID | STU_NAME, STU_CLASS, EMAIL, ADDRESS *(composite)*, PERSONAL_DETAILS *(composite)*, PHONE_NO *(multivalued → separate table)* |
| **BOOK** | BOOK_CODE | BOOK_NAME, EDITION, AUTHOR_NAME, IS_AVAILABLE, TOTAL_COPIES |
| **ADMINISTRATOR** | ADMIN_ID | ADMIN_NAME, ADMIN_PH_NO, ADMIN_EMAIL |
| **STUDENT_ACCOUNT** | REGISTRATION_ID | ISSUE_DATE, RETURN_DATE, BOOKS_TAKEN, FINE_AMOUNT |

### Relationships

```
STUDENT ──< STUDENT_ACCOUNT >── BOOK
                  │
             ADMINISTRATOR
```

- A **STUDENT** can have many issue records (`STUDENT_ACCOUNT`)
- A **BOOK** can appear in many issue records
- Each issue is processed by one **ADMINISTRATOR**
- `STUDENT_PHONE` is a separate table to handle the multivalued phone attribute

---

## ⚙️ Setup Instructions

### Prerequisites
- MySQL 8.0+ (or MariaDB 10.5+)
- Any MySQL client: MySQL Workbench, DBeaver, or the CLI

### Run the scripts in order

```bash
# 1. Create schema
mysql -u root -p < schema.sql

# 2. Load sample data
mysql -u root -p bookbank_db < seed.sql

# 3. Run queries (optional — explore in your SQL client)
mysql -u root -p bookbank_db < queries.sql
```

Or paste each file directly into MySQL Workbench / DBeaver.

---

## 🧩 SQL Concepts Covered

### DDL (Data Definition Language)
| Operation | Example in Project |
|-----------|-------------------|
| `CREATE DATABASE` | `bookbank_db` |
| `CREATE TABLE` | All 5 tables with constraints |
| `ALTER TABLE` | Add / modify / drop columns |
| `RENAME COLUMN` | `CHECK_AVAILABILITY` → `IS_AVAILABLE` |
| `TRUNCATE` | Remove all rows, keep structure |
| `DROP TABLE` | Cleanup example |
| `COMMENT` | Table-level documentation |

### DML (Data Manipulation Language)
`SELECT` · `SELECT *` · `INSERT` · `UPDATE` · `DELETE` · `ORDER BY`

### Aggregate Functions
`COUNT` · `MIN` · `MAX` · `SUM` · `AVG`

### Logical Operators
`AND` · `OR` · `NOT`

### Join Types
| Join | Used For |
|------|---------|
| `INNER JOIN` | Students + their issued books |
| `LEFT OUTER JOIN` | All students, including those with no issues |
| `RIGHT OUTER JOIN` | All issue records |
| `CROSS JOIN` | Cartesian product demo |
| `UNION` | Combined people list (students + admins) |

### Grouping & Filtering
`GROUP BY` · `HAVING`

### Constraints
`PRIMARY KEY` · `FOREIGN KEY` · `NOT NULL` · `UNIQUE` · `CHECK` · `DEFAULT`

---

## 👥 Actors

| Role | Capabilities |
|------|-------------|
| **Administrator** | Add/edit books, issue books, process returns, view all accounts, generate fine reports |
| **Student** | Register, view available books, request books, view issue history, search catalogue |

---

## 📌 Design Decisions

- **Multivalued attribute** (`PHONE_NO`) is normalized into a separate `STUDENT_PHONE` table to satisfy 1NF.
- **Composite attributes** (`ADDRESS`, `PERSONAL_DETAILS`) are flattened into individual columns.
- `FINE_AMOUNT` is stored on the `STUDENT_ACCOUNT` record and enforced as `>= 0` via a CHECK constraint.
- `ON DELETE RESTRICT` on foreign keys prevents accidental deletion of students/books with active records.

---

## 🛠️ Built With

- **MySQL 8.0**
- Concepts: ER Modeling, Relational Schema Design, Normalization (1NF/2NF/3NF)

---

*This project was completed as part of a DBMS course. It demonstrates foundational database design and SQL skills relevant to data management and DBA roles.*
