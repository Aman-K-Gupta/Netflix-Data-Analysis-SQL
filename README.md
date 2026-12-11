# 🎬 Netflix Data Analysis — SQL Portfolio Project

An end-to-end relational database analysis project built in **MySQL Workbench** using a **13-table Netflix schema**. This project solves 15 real-world business questions covering content watch-time trends, genre rankings, subscription plans, user demographics, device usage, and city-wise revenue performance.

---

## 🗄️ Database Architecture (13 Tables)

![Netflix Database Schema](Netflix_Schema.png)

- **Users & Profiles:** `Customers`, `Profiles`, `AdultAcc`, `ChildAcc`, `CustomersLanguagePreferred`
- **Subscriptions & Billing:** `Plans`, `Subscribes`, `PaymentMethod`, `PaymentHistory`
- **Content & Engagement:** `Content`, `ViewingHistory`, `Devices`, `Uses`

---

## 🛠️ SQL Concepts & Techniques Used

- **Multi-Table Joins:** 2-table and 3-table `INNER JOIN` operations across normalized schemas
- **Window Functions:** `RANK()` and `DENSE_RANK()` with `PARTITION BY` for category-level genre ranking and city-level revenue ranking
- **Aggregations & Filtering:** `SUM()`, `AVG()`, `COUNT()`, `ROUND()`, `GROUP BY`, `WHERE`, `ORDER BY`, `LIMIT`
- **Set Operators:** `UNION` and `UNION ALL` for comparative segmentation (Adult vs. Child accounts, Unlimited vs. Limited access)
- **Subqueries & String/Date Functions:** Nested derived tables, `CONCAT()`, and `YEAR()`

---

## 📊 Key Business Questions Solved (15 Tasks)

1. Top 3 most-watched movies based on total viewing hours
2. Top genre within each category (`Movie` vs. `TV Show`) using `RANK() OVER(PARTITION BY ...)`
3. Subscriber count per subscription plan in descending order
4. Most commonly used device type for accessing Netflix content
5. Viewing trend comparison (total & average watch-time) between Movies and TV Shows
6. Most preferred customer language and total customer count
7. Comparative count of Adult accounts vs. Child accounts using `UNION ALL`
8. Average number of profiles created per customer account
9. Content title with the lowest average viewing time per user
10. Total content count split by category (`Movie` vs. `TV Show`)
11. Access comparison between Unlimited Access and Limited Access content views
12. Average monthly subscription price for plans with `unlimited` content access
13. Customers with active/valid payment expirations in `2028` or later
14. City-wise average revenue generation ranked using `DENSE_RANK()`
15. Most frequently viewed genre among Adult profiles across each content category

---

## 📂 Repository Files

- `netflix_database.sql` — Complete DDL & DML script to create and populate the 13-table database
- `netflix_analysis_queries.sql` — Clean, documented SQL queries for all 15 tasks
- `Netflix_Schema.png` — Entity-Relationship (ER) diagram of the database
- `netflix_problem_statement.pdf` — Original 15-task business problem statement
