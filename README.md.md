E-Commerce Sales Data Analysis using SQL

1. Project Overview

This project focuses on analysing e-commerce sales data using SQL and MySQL Workbench.

The main objective of this project is to understand sales performance, product revenue, customer spending, order status, payment status, and monthly sales trends.

2. Tools Used

- MySQL
- MySQL Workbench
- SQL

3. Database Information

Database Name: `ecommerce_analysis`

This project contains five tables:

| Table Name | Description |
|---|---|
| Customers | Stores customer information |
| Products | Stores product details and prices |
| Orders | Stores customer order information |
| Order_Details | Stores products and quantities in each order |
| Payments | Stores payment information and payment status |

The database contains 95 records across all five tables.

4. Business Questions

The following business questions were analysed:

1. What is the total sales revenue?
2. Which products generate the highest revenue?
3. Which product category performs best?
4. Who are the top-spending customers?
5. How many orders are delivered, pending, or cancelled?
6. What are the successful, pending, and failed payments?
7. How do sales change month by month?

5. SQL Concepts Used

- SELECT
- WHERE
- INNER JOIN
- GROUP BY
- ORDER BY
- Aggregate Functions (SUM, COUNT)
- MONTH() function
- Column Aliases

6. Key Findings

Sales Analysis
- Total revenue from delivered orders was ₹3,41,900.

Product Analysis
- Laptop generated the highest revenue of ₹1,65,000.
- Smartphone generated the second-highest revenue of ₹90,000.

Category Analysis
- Electronics was the best-performing category, generating ₹2,94,500.
- Furniture generated ₹40,000.
- Accessories generated ₹7,400.

Customer Analysis
- Ravi Kumar was the highest-spending customer with ₹67,700.
- Priya Sharma was the second-highest-spending customer with ₹62,500.

Order Analysis
- Total orders: 20
- Delivered: 15
- Pending: 3
- Cancelled: 2

Payment Analysis
- Successful payments: 15
- Pending payments: 3
- Failed payments: 2

Monthly Sales Analysis

| Month | Revenue |
|---   |---:      |
| June | ₹97,400 |
| July | ₹1,08,500 |
| August | ₹85,600 |
| September | ₹50,400 |

July recorded the highest monthly revenue.

7. Project Files

- `Ecommerce_Sales_Data_Analysis.sql` – Contains the SQL queries used for business analysis.
- `README.md` – Contains project details, business questions, and key findings.

8. Conclusion

Through this project, I practised using SQL to analyse e-commerce sales data and answer business-related questions.

I used joins, aggregate functions, grouping, filtering, and sorting to identify important business insights.

This project helped me improve my SQL skills and understand how SQL can be used in real-world Data Analyst tasks.
