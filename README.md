# 📊 E-Commerce Sales Analytics - SQL Project

## 🎯 Project Overview
A comprehensive SQL database project for e-commerce business analytics. This project demonstrates intermediate SQL skills including complex queries, data modeling, and business intelligence reporting.

## 🛠️ Technologies Used
- **Database**: MySQL/PostgreSQL
- **Tools**: SQL, Git, GitHub
- **Concepts**: Data Modeling, Business Analytics, ETL, Reporting

## 📁 Project Structure

ecommerce-sales-analytics/
├── database_schema.sql # Database design and tables
├── sample_data.sql # Sample business data
├── business_queries.sql # Core business analysis queries
├── advanced_analysis.sql # Advanced SQL techniques
├── dashboard_queries.sql # Queries for BI dashboards
└── insights_report.md # Business insights and findings

## 🚀 Getting Started


### 1. Setup Database
```sql
-- Run schema first
SOURCE database_schema.sql;

-- Insert sample data
SOURCE sample_data.sql;
2. Key Business Questions Answered
Monthly revenue trends and growth analysis

Customer segmentation and lifetime value

Product performance and profitability

Inventory optimization

Payment method preferences

Customer retention (Cohort Analysis)

RFM customer segmentation

📈 Business Insights
Key Findings:
Revenue Trends: Electronics category contributes 65% of total revenue

Customer Value: VIP customers generate 40% more revenue than regular customers

Inventory: 3 products are at risk of stock-out within 30 days

Payment: Credit card is the most popular payment method (60% of transactions)

Recommendations:
Focus marketing efforts on high-value customer segments

Optimize inventory for fast-moving products

Implement loyalty program for VIP customers

Expand credit card payment options

🎓 SQL Skills Demonstrated
✅ Complex JOIN operations
✅ Window Functions (ROW_NUMBER, RANK, NTILE)
✅ Common Table Expressions (CTE)
✅ Aggregation and Grouping
✅ Subqueries and Derived Tables
✅ Data Modeling and Normalization
✅ Business Metrics Calculation
✅ Performance Optimization

📊 Sample Queries

Monthly Sales Report:

SELECT 
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(total_amount) AS total_revenue,
    COUNT(*) AS order_count
FROM orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year DESC, month DESC;

Top Performing Products:

SELECT 
    product_name,
    SUM(quantity) AS total_sold,
    SUM(quantity * unit_price) AS total_revenue
FROM order_items
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 10;

🤝 Contributing
This project is open for contributions. Feel free to:

Fork the repository

Add new analytical queries

Improve database design

Add more sample data

📫 Contact
Cavid Abdullayev
Junior Data Analyst
📧 cavidabdullayev211@gmail.com
🔗 LinkedIn Profile

⭐ If you find this project useful, please give it a star!