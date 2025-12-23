# 🚗 Vehicle Rental System

A **professional relational database design** for a Vehicle Rental System that
manages users, vehicles, and bookings.  
This project demonstrates strong understanding of **ERD design, database
constraints, and SQL query writing** following real-world business logic.

---

## 📑 Table of Contents

- [Overview](#overview)
- [Key Features](#key-features)
- [Database Design](#database-design)
- [Entity Relationship Diagram (ERD)](#entity-relationship-diagram-erd)
- [Technologies Used](#technologies-used)
- [SQL Queries](#sql-queries)
- [Theory Questions (Viva Practice)](#theory-questions-viva-practice)
- [Author](#author)

---

## 📌 Overview

The **Vehicle Rental System** is designed to handle core rental operations such
as user management, vehicle availability, and booking lifecycle tracking.

This project focuses on applying **relational database principles**, ensuring
data integrity, scalability, and clarity through well-structured tables and
relationships.

---

## ✨ Key Features

- 🔐 Role-based users (**Admin / Customer**)
- 🚘 Vehicle management with type, pricing, and availability
- 📅 Booking system with rental duration and status tracking
- 🧩 Proper use of **Primary Keys** and **Foreign Keys**
- ✅ Data validation using `UNIQUE` and `CHECK` constraints
- 🔗 Real-world relational mapping between entities

---

## 🗄️ Database Design

The database consists of **three core entities**, designed to represent a
real-world vehicle rental workflow.

### 📘 Tables

1. **Users**

   - Stores user identity and role information
   - Ensures unique email per user

2. **Vehicles**

   - Stores vehicle details such as type, model, registration number
   - Tracks rental price and availability status

3. **Bookings**
   - Connects users and vehicles
   - Tracks rental period, booking status, and total cost

---

### 🔗 Relationships

- **One-to-Many:**  
  One **User** can create multiple **Bookings**

- **Many-to-One:**  
  Multiple **Bookings** can reference the same **Vehicle**

- **One-to-One (Logical):**  
  Each **Booking** is linked to exactly **one User** and **one Vehicle**

---

## 📊 Entity Relationship Diagram (ERD)

🔗 **Public ERD Link:**  
👉 https://lucid.app/your-public-erd-link-here

> The ERD clearly illustrates:
>
> - Primary Keys (PK)
> - Foreign Keys (FK)
> - Relationship cardinality
> - Status fields for business logic enforcement

---

## 🛠️ Technologies Used

- **Database:** PostgreSQL / MySQL
- **Language:** SQL
- **Concepts:**
  - ERD Design
  - Primary & Foreign Keys
  - CHECK & UNIQUE Constraints
  - JOIN, EXISTS, WHERE, GROUP BY, HAVING

---

## 🧠 Theory Questions (Viva Practice)

> _This section is prepared for viva practice. Answers should be explained
> clearly in your own words during the recorded presentation._

---

### ❓ Question 1

**What is a foreign key and why is it important in relational databases?**

A **foreign key** is a column (or group of columns) in one table that refers to
the **primary key of another table**.  
It is important because it maintains **referential integrity**, ensuring that
relationships between tables remain valid.  
Foreign keys prevent invalid data, such as creating a booking for a user or
vehicle that does not exist.

---

### ❓ Question 2

**What is the difference between WHERE and HAVING clauses in SQL?**

The `WHERE` clause is used to filter **rows before grouping**, while the
`HAVING` clause is used to filter **groups after aggregation**.  
`WHERE` works with individual records, whereas `HAVING` works with aggregate
functions like `COUNT`, `SUM`, or `AVG`.

---

### ❓ Question 3

**What is a primary key and what are its characteristics?**

A **primary key** uniquely identifies each record in a table.  
Its main characteristics are:

- It must be **unique**
- It cannot be **NULL**
- Each table can have **only one primary key** Primary keys ensure that every
  row can be identified reliably.

---

### ❓ Question 4

**What is the difference between INNER JOIN and LEFT JOIN in SQL?**

An **INNER JOIN** returns only the rows where matching values exist in both
tables.  
A **LEFT JOIN** returns all rows from the left table and the matched rows from
the right table; if there is no match, NULL values are returned for the right
table.  
LEFT JOIN is useful when you want to include all records from one table even if
no related data exists.

---

## 👨‍💻 Author

**Mohammad Saiful Islam**  
Database Design & Full-Stack Development Enthusiast
