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

## 👨‍💻 Author

**Mohammad Saiful Islam**  
Database Design & Full-Stack Development Enthusiast

---
