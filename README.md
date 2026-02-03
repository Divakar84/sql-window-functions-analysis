# SQL Window Functions – Ranking & Running Totals 📊

This project demonstrates the practical use of **SQL Window Functions** for analytical queries such as ranking, running totals, and Month-over-Month (MoM) growth analysis.

It is designed to be **beginner-friendly** and uses a real-world sales dataset to showcase core SQL analytics skills.

---

## 🎯 Project Objectives

- Understand the difference between `GROUP BY` and window functions
- Rank customers and products using:
  - `ROW_NUMBER()`
  - `RANK()`
  - `DENSE_RANK()`
- Calculate running totals using `SUM() OVER`
- Perform Month-over-Month (MoM) growth analysis using `LAG()`
- Identify Top 3 products per category
- Export analytical results for reporting

---

## 🧰 Tools & Technologies

- **Database:** MySQL 8+ (Window Functions supported)
- **SQL Concepts:** Window Functions, CTEs, Aggregations
- **GUI Tools:** DBeaver / MySQL Workbench / pgAdmin
- **Dataset:** Global Superstore / E-Commerce Sales Dataset (CSV)

---

## 📂 Project Structure

├── task8_window.sql # All SQL queries used in the project

├── ranked_customers.csv # Ranked customers by sales

├── mom_growth.csv # Month-over-Month growth analysis

├── insights_task8.txt # Business insights derived from analysis

└── README.md



---

## 📊 Key SQL Features Used

### 1️⃣ Customer Ranking by Region
- `ROW_NUMBER()` for unique ranking
- `RANK()` and `DENSE_RANK()` for tie handling

### 2️⃣ Running Total of Sales
- `SUM(sales) OVER (ORDER BY order_date)`

### 3️⃣ Month-over-Month Growth
- Monthly aggregation using `YEAR()` and `MONTH()`
- `LAG()` to compare current vs previous month sales
- Percentage growth calculation

### 4️⃣ Top 3 Products per Category
- `DENSE_RANK()` with `PARTITION BY`
- Common Table Expressions (CTEs)

---

## 📈 Sample Insights

- Certain regions consistently generate higher total sales.
- Sales show seasonal trends with fluctuations in month-over-month growth.
- Technology and Office Supplies categories dominate top-performing products.

---

## ▶️ How to Run This Project

1. Import the dataset CSV into your MySQL database
2. Open and execute queries from `task8_window.sql`
3. Export query outputs to CSV using your SQL GUI tool
4. Review insights in `insights_task8.txt`

---

## 🧠 Why Use Window Functions?

> Window functions enable advanced analytics without collapsing rows, making them ideal for ranking, trend analysis, and cumulative calculations.

---

## 👤 Author

**Divakar pal**   
Skills:• Data Analysis • Web Development

---

⭐ If you find this project helpful, feel free to star the repository!


