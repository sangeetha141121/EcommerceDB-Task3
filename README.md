# EcommerceDB-Task3
SQL internship task – e‑commerce database with SELECT queries for filtering, sorting, and data retrieval.
# Task 3 – Writing Basic SELECT Queries

## 📌 Objective
Practice extracting data from one or more tables using SQL `SELECT` queries, applying filters, sorting, and limits to understand data retrieval.

## 🛠️ Tools Used
- PostgreSQL (via pgAdmin / DB Browser for SQLite / MySQL Workbench)
- GitHub for submission

## 📂 Deliverables
- `task3.sql` → SQL script with SELECT queries
- `README.md` → Explanation of steps and learnings
- Screenshots (optional) → Showing query execution results

---

## 🗄️ Table Schema (E-Commerce Example)
```sql
CREATE TABLE products (
    id SERIAL PRIMARY KEY,          -- Unique product ID
    name VARCHAR(100) NOT NULL,     -- Product name
    category VARCHAR(50),           -- Product category
    price DECIMAL(10,2) NOT NULL,   -- Product price
    stock INT DEFAULT 0             -- Available stock
);
