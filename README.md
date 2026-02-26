# 📘 Database Normalization Project (MySQL)

## 📌 Project Description
This project demonstrates the implementation of Database Normalization concepts using MySQL.  
The goal of this assignment is to eliminate data redundancy, improve data integrity, and organize the database structure using Normal Forms (1NF, 2NF, and 3NF).

This project was created as part of my Data Science learning journey.

---

## 🎯 Objectives
- Create an Unnormalized table (UNF)
- Convert UNF to First Normal Form (1NF)
- Convert 1NF to Second Normal Form (2NF)
- Convert 2NF to Third Normal Form (3NF)
- Establish proper Primary and Foreign Key relationships

---

## 🛠️ Technologies Used
- MySQL
- SQL (DDL & DML Commands)
- MySQL Workbench

---

## 🗂️ Project Files
- `Normalization_assignments.sql` – Contains all SQL queries for normalization process
- `README.md` – Project documentation

---

## 🔄 Normalization Process

### 1️⃣ Unnormalized Form (UNF)
- Created a table with redundant and repeating data.
- Observed anomalies such as update anomaly, insertion anomaly, and deletion anomaly.

### 2️⃣ First Normal Form (1NF)
- Removed repeating groups.
- Ensured atomic (single) values in each column.
- Defined Primary Key.

### 3️⃣ Second Normal Form (2NF)
- Removed partial dependency.
- Separated data into multiple related tables.
- Established Foreign Key relationships.

### 4️⃣ Third Normal Form (3NF)
- Removed transitive dependency.
- Ensured all non-key attributes depend only on the Primary Key.

---

## 📊 Concepts Covered
- Data Redundancy
- Functional Dependency
- Primary Key
- Foreign Key
- Normal Forms (1NF, 2NF, 3NF)
- Relational Database Design

---

## ▶️ How to Execute

1. Open MySQL Workbench
2. Create a database:
   ```sql
   CREATE DATABASE normalization_db;
   USE normalization_db;
