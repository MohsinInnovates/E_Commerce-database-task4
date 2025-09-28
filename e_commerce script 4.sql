-- Task 4 Objective: Use Aggregate Functions (SUM, COUNT, AVG) and GROUP BY.
-- Using the e_commerce database structure provided in e_commerce script 2.sql.

-- 1. Select the Database
USE e_commerce;
-- 2. COUNT and GROUP BY: Total Orders by Status
-- Maqsad: Har Order Status (Shipped, Delivered, Processing) ke mutabiq Orders ki tadaad ginna.
SELECT
    Status,
    COUNT(OrderID) AS Total_Orders_Count -- COUNT(*) is also valid here
FROM
    Orders
GROUP BY
    Status;
-- Output will show how many orders are 'Shipped', 'Delivered', etc.
-- 3. SUM and GROUP BY: Total Revenue by Customer
-- Maqsad: Har CustomerID ne kitni total khareedari ki hai (Total Revenue).
SELECT
    CustomerID,
    SUM(TotalAmount) AS Total_Revenue_Spent
FROM
    Orders
GROUP BY
    CustomerID;
-- This query shows which customer contributed how much to the total sales.

-- ------------------------------------------------------------------------------------------------
-- 4. AVG and GROUP BY (with ROUND): Average Quantity Sold per Product
-- Maqsad: Har ProductID ki average quantity kitni bikti hai. (AVG function ka istemal)
SELECT
    ProductID,
    -- Using ROUND to make the average value easier to read (2 decimal places)
    ROUND(AVG(Quantity), 2) AS Average_Quantity_Per_Order
FROM
    OderDetails
GROUP BY
    ProductID;

-- 5. HAVING Clause Example: Products with High Average Quantity
-- Maqsad: Sirf woh products dikhana jin ki average quantity 1 se zyada ho (groups par filtering).
SELECT
    ProductID,
    AVG(Quantity) AS Average_Quantity
FROM
    OderDetails
GROUP BY
    ProductID
HAVING
    AVG(Quantity) > 1;
-- Note: WHERE cannot be used here because we are filtering the result of the AVG function.

-- 6. Overall Aggregates (No GROUP BY): Overall Total Sales and Average Order Value
-- Maqsad: Poore business ki total sales aur average order value nikalna.
SELECT
    SUM(TotalAmount) AS Overall_Total_Sales,
    AVG(TotalAmount) AS Overall_Average_Order_Value,
    COUNT(OrderID) AS Total_Number_of_Orders
FROM
    Orders;

