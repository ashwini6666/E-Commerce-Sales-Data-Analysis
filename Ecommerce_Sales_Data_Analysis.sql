-------------------------------------------------------------------------
E-COMMERCE SALES DATA ANALYSIS
Database: ecommerce_analysis
Tool: MySQL Workbench
---------------------------------------------------------------------------
USE ecommerce_analysis;
--------------------------------------------------------------------------
--------------------------------------------------------------------------
QUESTION 1: WHAT IS THE TOTAL SALES REVENUE?
--------------------------------------------------------------------------
SELECT
    SUM(od.Quantity * od.UnitPrice) AS Total_Sales_Revenue
FROM Orders o
INNER JOIN Order_Details od
    ON o.OrderID = od.OrderID
WHERE o.OrderStatus = 'Delivered';
--------------------------------------------------------------------------
QUESTION 2: WHICH PRODUCTS GENERATE THE HIGHEST REVENUE?
---------------------------------------------------------------------------
SELECT
    p.ProductName,
    SUM(od.Quantity * od.UnitPrice) AS Product_Revenue
FROM Products p
INNER JOIN Order_Details od
    ON p.ProductID = od.ProductID
INNER JOIN Orders o
    ON od.OrderID = o.OrderID
WHERE o.OrderStatus = 'Delivered'
GROUP BY p.ProductID, p.ProductName
ORDER BY Product_Revenue DESC;
-----------------------------------------------------------------------
 QUESTION 3: WHICH PRODUCT CATEGORY PERFORMS BEST?
-------------------------------------------------------------------------
SELECT
    p.Category,
    SUM(od.Quantity * od.UnitPrice) AS Category_Revenue
FROM Products p
INNER JOIN Order_Details od
    ON p.ProductID = od.ProductID
INNER JOIN Orders o
    ON od.OrderID = o.OrderID
WHERE o.OrderStatus = 'Delivered'
GROUP BY p.Category
ORDER BY Category_Revenue DESC;
------------------------------------------------------------------
QUESTION 4: WHO ARE THE TOP-SPENDING CUSTOMERS?
-------------------------------------------------------------------
SELECT
    c.CustomerName,
    SUM(od.Quantity * od.UnitPrice) AS Total_Spending
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
INNER JOIN Order_Details od
    ON o.OrderID = od.OrderID
WHERE o.OrderStatus = 'Delivered'
GROUP BY c.CustomerID, c.CustomerName
ORDER BY Total_Spending DESC;
--------------------------------------------------------------------
QUESTION 5: HOW MANY ORDERS ARE DELIVERED,
PENDING, OR CANCELLED?
---------------------------------------------------------------------
SELECT
    OrderStatus,
    COUNT(*) AS Total_Orders
FROM Orders
GROUP BY OrderStatus
ORDER BY Total_Orders DESC;


--------------------------------------------------------------------
 QUESTION 6: WHAT ARE THE SUCCESSFUL, PENDING,
AND FAILED PAYMENTS?
----------------------------------------------------------------------
SELECT
    PaymentStatus,
    COUNT(*) AS Total_Payments,
    SUM(Amount) AS Total_Amount
FROM Payments
GROUP BY PaymentStatus
ORDER BY Total_Payments DESC;
-----------------------------------------------------------------------
QUESTION 7: HOW DO SALES CHANGE MONTH BY MONTH?
-----------------------------------------------------------------------

SELECT
    MONTH(o.OrderDate) AS Sales_Month,
    SUM(od.Quantity * od.UnitPrice) AS Monthly_Revenue
FROM Orders o
INNER JOIN Order_Details od
    ON o.OrderID = od.OrderID
WHERE o.OrderStatus = 'Delivered'
GROUP BY MONTH(o.OrderDate)
ORDER BY Sales_Month;
