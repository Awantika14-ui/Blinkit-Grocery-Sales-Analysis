# 🛒 Blinkit Grocery Sales Analysis | SQL

An SQL project focused on cleaning and analyzing grocery sales data using **MySQL** to uncover meaningful business insights.

## 📌 Project Overview

This project analyzes a grocery sales dataset to understand product performance, sales distribution, and outlet performance.

- Worked with **8,523 records** and 12 columns.
- Cleaned missing values and standardized inconsistent data.
- Analyzed sales across product categories, fat content, outlet types, and location tiers.
- Developed **16 SQL queries** (12 basic + 4 advanced) to explore sales trends and business performance.
- Used CTEs and window functions to perform advanced analysis, including product rankings and cumulative sales contributions.

## 🛠️ Tools & Technologies

- MySQL
- MySQL Workbench
- SQL

## 🧹 Data Cleaning

- Handled missing item weights using matching product identifiers.
- Standardized inconsistent fat-content values.
- Classified selected non-food categories as `Non-Edible`.
- Investigated missing outlet sizes and zero visibility values.

## 📊 Key Insights

| Metric | Result |
|---|---:|
| Total Sales | 18.59 Million |
| Average Sales per Record | 2,181.29 |
| Distinct Products | 1,559 |
| Total Records | 8,523 |

**Business Findings:**

- **Product Categories:** Fruits and Vegetables generated the highest sales, followed by Snack Foods. Together, these two categories contributed approximately **29.87%** of total sales.
- **Outlet Performance:** Supermarket Type1 recorded the highest sales among outlet types, while OUT027 was the highest-performing individual outlet.
- **Location Analysis:** Tier 3 outlets contributed the highest total sales compared with Tier 1 and Tier 2.
- **Fat Content:** Low Fat products generated the highest total sales among the three fat-content classifications.
- **Price Analysis:** The Medium Price category recorded the highest sales among the three project-defined price ranges.

## 💡 SQL Concepts Used

`SELECT` · `WHERE` · `GROUP BY` · `ORDER BY` · `JOIN` · `CASE` · Aggregate Functions · CTEs · Window Functions · `RANK()`

## 📁 Dataset

Source: [Blinkit Grocery Dataset – Kaggle](https://www.kaggle.com/datasets/mukeshgadri/blinkit-dataset)

*Note: This is a publicly available practice dataset from Kaggle, not verified live Blinkit company data.*

## 👩‍💻 Author

**Awantika**

[GitHub Profile](https://github.com/Awantika14-ui)