# 📚 Library Management System 

A relational database project that models the core operations of a library - branches, employees, customers, books, and the issuing/returning of books. Built entirely in SQL, this project includes schema design, an ER diagram, sample data, and 15 tested business queries.

## 🗂️ Overview

This project simulates a simple library management system where:
- Multiple **branches** are managed by **employees**
- **Customers** register and borrow **books**
- Book **issue** and **return** activity is tracked with dedicated status tables

The `.sql` file included in this repo (`Library_db.sql`) contains the complete database creation script, sample data inserts, and query set — ready to run in MySQL. The `.mwb` file (`ER_Diagram.mwb`) contains the same schema modeled visually in MySQL Workbench.


The diagram shows the six tables in the schema and how they relate:
- `Customer` has a one-to-many relationship with `IssueStatus` (one customer can issue many books)
- `Customer` has a one-to-many relationship with `ReturnStatus` (one customer can return many books)
- `Branch`, `Employee`, and `Books` currently stand alone in the schema (no formal foreign keys defined to other tables yet), though `Branch.Manager_ID` conceptually maps to `Employee.Employee_ID` and issue/return records reference book ISBNs

> 💡 Open `ER_Diagram.mwb` in [MySQL Workbench](https://www.mysql.com/products/workbench/) to view or edit the interactive version of this diagram.

## 🏗️ Database Schema

The database `LibraryManagement` consists of 6 tables:

| Table | Description |
|---|---|
| `Branch` | Library branch details (address, manager, contact) |
| `Employee` | Employee records (name, position, salary) |
| `Customer` | Registered customer details |
| `Books` | Book catalog (title, category, rental price, availability, author) |
| `IssueStatus` | Records of books issued to customers |
| `ReturnStatus` | Records of books returned by customers |

### Table: Branch

| Attribute | Type | Key |
|---|---|---|
| Branch_Number | varchar(30) | PK |
| Manager_ID | varchar(30) | |
| Branch_Address | varchar(30) | |
| Contact_Number | varchar(15) | |

### Table: Employee

| Attribute | Type | Key |
|---|---|---|
| Employee_ID | varchar(30) | PK |
| Employee_Name | varchar(30) | |
| Position | varchar(30) | |
| Salary | int | |

### Table: Customer

| Attribute | Type | Key |
|---|---|---|
| Customer_ID | varchar(30) | PK |
| Customer_Name | varchar(30) | |
| Customer_Address | varchar(30) | |
| Registration_Date | date | |

### Table: Books

| Attribute | Type | Key |
|---|---|---|
| ISBN_Number | varchar(30) | PK |
| Book_Title | varchar(50) | |
| Category | varchar(30) | |
| Rental_Price | float | |
| status | varchar(30) | |
| Author | varchar(30) | |

### Table: IssueStatus

| Attribute | Type | Key |
|---|---|---|
| Issue_ID | varchar(30) | PK |
| Customer_ID | varchar(30) | FK → Customer(Customer_ID) |
| Book_Name | varchar(70) | |
| Issue_Date | date | |
| ISBN_of_the_issued_book | varchar(30) | |

### Table: ReturnStatus

| Attribute | Type | Key |
|---|---|---|
| Return_ID | varchar(30) | PK |
| Customer_ID | varchar(30) | FK → Customer(Customer_ID) |
| Book_Name | varchar(30) | |
| Return_Date | date | |
| ISBN_of_the_returned_book | varchar(30) | |

## 🔍 Tested Queries

The project includes 15 tested SQL queries covering common library management use cases, such as:

1. Available books with title, category, and rental price
2. Employees ranked by salary (descending)
3. Book count per category
4. Employees earning above ₹50,000
5. Customers registered before 2022 who haven't issued any books
6. Books in the History category
7. Books with rental price greater than ₹7
8. Total number of registered customers
9. All employees sorted by salary (descending)
10. Average employee salary
11. Customers whose names start with "A"
12. Count of available vs. unavailable books
13. Employees working as Managers
14. Titles and authors of all books
15. Customers registered after 31-Dec-2021

All queries are included with comments in `Library_db.sql` for easy reference.

### Sample Query Results

Actual output from a few of the queries above, run against the sample data:

**Q3 — Book count per category**

| Category | Number_of_books |
|---|---|
| Classic | 4 |
| Fantasy | 2 |
| Fiction | 2 |
| History | 1 |
| Mystery | 1 |

**Q4 — Employees earning above ₹50,000**

| Employee_Name | Position |
|---|---|
| John Doe | Manager |
| Mike Johnson | Librarian |
| Michael Thompson | Manager |
| Daniel Anderson | Librarian |
| Christopher Lee | Manager |

**Q5 — Customers registered before 2022 who haven't issued any books**

| Customer_Name |
|---|
| Frank Thomas |
| Grace Taylor |
| Henry Anderson |

**Q11 — Customers whose names start with 'A'**

| Customer_Name |
|---|
| Alice Johnson |

## 🚀 How to Run

1. Clone this repository:
   ```bash
   git clone https://github.com/<your-username>/<your-repo-name>.git
   cd <your-repo-name>
   ```
2. Open a MySQL client (MySQL Workbench, CLI, etc.)
3. Run the script:
   ```sql
   source Library_db.sql;
   ```
4. This will create the `LibraryManagement` database, populate it with sample data, and let you run/review all included queries.
5. Optionally, open `ER_Diagram.mwb` in MySQL Workbench to explore the schema visually.

## 🛠️ Tech Stack

- **Database:** MySQL
- **Language:** SQL (DDL, DML, and query operations)
- **Modeling Tool:** MySQL Workbench (for the ER diagram)

## 📌 Notes

- Some rows in `IssueStatus` and `ReturnStatus` reference ISBNs not present in the `Books` table — these simulate real-world data inconsistencies and can be used for practicing data-cleaning exercises.
- `Customer_ID` in `IssueStatus` and `ReturnStatus` is a foreign key referencing `Customer(Customer_ID)`.

## 📄 License

This project is open source and available for learning purposes. Feel free to fork and build on it.

---

⭐ If you found this project useful, consider giving it a star on GitHub!
