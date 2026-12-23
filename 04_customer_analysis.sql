USE ecommerce_analysis;

-- 1. Total Sales
SELECT SUM(quantity * price) AS Total_Sales
FROM sales;

-- 2. Total Profit
SELECT SUM(profit) AS Total_Profit
FROM sales;

-- 3. Total Products Sold
SELECT SUM(quantity) AS Total_Products_Sold
FROM sales;

-- 4. City Wise Sales
SELECT city, SUM(quantity * price) AS Total_Sales
FROM sales
GROUP BY city
ORDER BY Total_Sales DESC;

-- 5. Top 5 Selling Products
SELECT product_name, SUM(quantity) AS Total_Quantity_Sold
FROM sales
GROUP BY product_name
ORDER BY Total_Quantity_Sold DESC
LIMIT 5;

-- 6. Category Wise Profit
SELECT category, SUM(profit) AS Total_Profit
FROM sales
GROUP BY category
ORDER BY Total_Profit DESC;

-- 7. Monthly Sales
SELECT MONTHNAME(order_date) AS Month_Name,
SUM(quantity * price) AS Monthly_Sales
FROM sales
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY MONTH(order_date);

-- 8. Average Order Value
SELECT AVG(quantity * price) AS Average_Order_Value
FROM sales;

-- 9. Highest Profit Order
SELECT order_id, customer_name, product_name, profit
FROM sales
ORDER BY profit DESC
LIMIT 1;