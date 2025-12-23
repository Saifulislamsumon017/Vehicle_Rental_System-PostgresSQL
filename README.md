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

- **One-to-Many:** One **User** can create multiple **Bookings**
- **Many-to-One:** Multiple **Bookings** can reference the same **Vehicle**
- **One-to-One (Logical):** Each **Booking** is linked to exactly **one User**
  and **one Vehicle**

---

## 📊 Entity Relationship Diagram (ERD)

🔗 **Public ERD Link:**  
👉 https://drawsql.app/teams/php-33/diagrams/vehicle-rental-system-2

> The ERD illustrates:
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
  - JOIN, WHERE, GROUP BY, HAVING

---

## 🧠 Theory Questions (Viva Practice – Spoken Version)

> _Prepared for viva and presentation practice.  
> Answers are written in both **English and Bangla**._

---

### ✅ Question 1

**What is a foreign key and why is it important in relational databases?**

#### 🔹 English (Spoken Answer)

A foreign key is a column in one table that refers to the primary key of another
table.  
Its main purpose is to create a relationship between two tables.

Foreign keys are important because they maintain **data integrity**.  
They make sure that we cannot insert **invalid data**.  
For example, if an `order` table has a `user_id`, that user must exist in the
`users` table.

So, foreign keys help keep data **consistent, accurate, and connected** across
tables.

#### 🔹 বাংলা (Spoken Answer)

Foreign key হলো একটি টেবিলের এমন একটি কলাম, যা অন্য একটি টেবিলের **primary key**
কে রেফার করে।

এটা খুব গুরুত্বপূর্ণ কারণ এটি টেবিলগুলোর মধ্যে **সম্পর্ক তৈরি করে**  
এবং ভুল বা **invalid ডাটা** ঢুকতে বাধা দেয়।

যেমন, যদি `order` টেবিলে `user_id` থাকে, তাহলে সেই user অবশ্যই `users` টেবিলে
থাকতে হবে।

এইভাবে foreign key ডাটাকে **সঠিক ও consistent** রাখে।

---

### ✅ Question 2

**What is the difference between WHERE and HAVING clauses in SQL?**

#### 🔹 English (Spoken Answer)

The **WHERE** clause is used to filter rows **before grouping**.  
It works on **individual records**.

The **HAVING** clause is used to filter **groups after GROUP BY**.  
It is mainly used with **aggregate functions** like `COUNT`, `SUM`, or `AVG`.

So, WHERE is used **before GROUP BY**, and HAVING is used **after GROUP BY**.

#### 🔹 বাংলা (Spoken Answer)

`WHERE` clause ব্যবহার করা হয় **row level এ filter করার জন্য**,  
মানে GROUP BY এর **আগেই কাজ করে**।

`HAVING` clause ব্যবহার করা হয় **GROUP BY এর পরে**,  
এবং সাধারণত `COUNT`, `SUM` এর মতো **aggregate function** এর সাথে।

সংক্ষেপে:

- WHERE → grouping এর আগে
- HAVING → grouping এর পরে

---

### ✅ Question 3

**What is a primary key and what are its characteristics?**

#### 🔹 English (Spoken Answer)

A **primary key** is a column that **uniquely identifies each record** in a
table.

Its main characteristics are:

- It must be **unique**
- It cannot be **NULL**
- There can be **only one primary key** in a table
- It ensures **entity integrity**

For example, `user_id` is commonly used as a primary key.

#### 🔹 বাংলা (Spoken Answer)

Primary key হলো এমন একটি কলাম, যা টেবিলের প্রতিটি রেকর্ডকে **আলাদা করে চিহ্নিত
করে**।

এর বৈশিষ্ট্যগুলো হলো:

- **Unique** হতে হবে
- **NULL** হতে পারবে না
- একটি টেবিলে মাত্র **একটি primary key** থাকে
- এটি ডাটার **integrity** নিশ্চিত করে

যেমন, `id` বা `user_id` সাধারণত primary key হয়।

---

### ✅ Question 4

**What is the difference between INNER JOIN and LEFT JOIN in SQL?**

#### 🔹 English (Spoken Answer)

An **INNER JOIN** returns only the records that **match in both tables**.

A **LEFT JOIN** returns **all records from the left table**,  
and matching records from the right table.  
If there is no match, the result will show **NULL**.

So:

- INNER JOIN → shows **common data**
- LEFT JOIN → shows **all data from the left table**

#### 🔹 বাংলা (Spoken Answer)

**INNER JOIN** শুধু সেই রেকর্ডগুলো দেখায়,  
যেগুলো দুই টেবিলেই **match করে**।

**LEFT JOIN** বাম টেবিলের **সব ডাটা** দেখায়,  
আর ডান টেবিলে match না থাকলে সেখানে **NULL** দেখায়।

সংক্ষেপে:

- INNER JOIN → common data
- LEFT JOIN → left table এর সব data

---

## 👨‍💻 Author

**Mohammad Saiful Islam**  
Database Design & Full-Stack Development Enthusiast
