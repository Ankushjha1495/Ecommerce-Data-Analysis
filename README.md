# Ecommerce-Data-Analysis
Performed some CTE and Advance Query to Help the Company make more profit with less Investments
# Ecommerce Data Analysis (MySQL)

A comprehensive data analysis project using **MySQL Workbench** to uncover key business insights, understand customer purchasing behavior, and optimize revenue strategies for an E-commerce platform.

---

## 🚀 Project Overview
The objective of this project is to analyze transactional e-commerce data to help the company increase profitability and optimize its marketing and discount strategies with data-driven decisions. The analysis covers sales trends, customer segmentation, payment preferences, and discount impacts.

## 🛠️ Key SQL Concepts Applied
*   **Advanced Window Functions:** `DENSE_RANK()` over partitions to extract localized top trends.
*   **Common Table Expressions (CTEs):** For structuring complex multi-step queries clearly.
*   **Data Aggregation & Grouping:** Deep dive using `GROUP BY`, `SUM()`, `COUNT()`, and `ROUND()`.
*   **Data Formatting & Transformation:** `MONTHNAME()` and `DAYNAME()` for temporal analysis, along with `CASE WHEN` statements for dynamic customer/ticket segmentation.

---

## 📊 Key Insights Uncovered

### 1. Zero Discount Revenue Drivers
*   Analyzed product categories driving maximum sales *without* any discounts (`Discount = 0`). 
*   **Business Impact:** Helps identify high-demand core products where margins can be maximized without dropping prices.

### 2. Time-Based Sales Optimization (Months & Days)
*   Aggregated data chronologically to find peak shopping periods.
*   **Insight:** Identified specific months (e.g., October) and days (e.g., Sundays) that bring in the highest revenue.
*   **Business Impact:** Provides a roadmap for scheduling targeted marketing campaigns and inventory stocking.

### 3. Customer & Order Segmentation (Ticket Size)
*   Segmented orders dynamically into **High Ticket** and **Low Ticket** using `CASE WHEN` based on price thresholds.
*   **Business Impact:** Allows the business to understand which payment methods are preferred for large purchases versus everyday cheap items.

### 4. Preferred Payment Methods by Category
*   Implemented `DENSE_RANK() OVER (PARTITION BY Category ORDER BY SUM(Final_Price) DESC)` to find the **Top 3 Payment Methods** for every single category.
*   **Business Impact:** Optimizes checkout gateway tie-ups and targeted payment discounts (e.g., specific bank offers for high-performing categories).

---

## 💻 Tech Stack
*   **Database:** MySQL
*   **Tool:** MySQL Workbench

---

## 📈 How to Run This Project
1. Clone the repository or download the `.sql` file.
2. Import your dataset into MySQL Workbench.
3. Run the analytical queries provided in the scripts to view the insight grids.
