-- Retail Sales Analysis SQL Queries

-- 1️⃣ Total sales per product
SELECT P.ProductName, SUM(O.Quantity * P.Price) AS TotalSales
FROM Orders O
JOIN Products P ON O.ProductID = P.ProductID
GROUP BY P.ProductName
ORDER BY TotalSales DESC;

-- 2️⃣ Top 5 customers by revenue
SELECT C.Name, SUM(O.Quantity * P.Price) AS Revenue
FROM Orders O
JOIN Customers C ON O.CustomerID = C.CustomerID
JOIN Products P ON O.ProductID = P.ProductID
GROUP BY C.Name
ORDER BY Revenue DESC
LIMIT 5;

-- 3️⃣ Revenue by region
SELECT C.Region, SUM(O.Quantity * P.Price) AS RegionalRevenue
FROM Orders O
JOIN Customers C ON O.CustomerID = C.CustomerID
JOIN Products P ON O.ProductID = P.ProductID
GROUP BY C.Region
ORDER BY RegionalRevenue DESC;

-- 4️⃣ Products with low sales (less than 5 units)
SELECT P.ProductName, SUM(O.Quantity) AS TotalUnits
FROM Orders O
JOIN Products P ON O.ProductID = P.ProductID
GROUP BY P.ProductName
HAVING TotalUnits < 5
ORDER BY TotalUnits ASC;

-- 5️⃣ Monthly sales trend
SELECT DATE_FORMAT(OrderDate, '%Y-%m') AS Month, SUM(Quantity*Price) AS MonthlyRevenue
FROM Orders O
JOIN Products P ON O.ProductID = P.ProductID
GROUP BY Month
ORDER BY Month;

-- 6️⃣ Total quantity sold per category
SELECT P.Category, SUM(O.Quantity) AS TotalQuantity
FROM Orders O
JOIN Products P ON O.ProductID = P.ProductID
GROUP BY P.Category
ORDER BY TotalQuantity DESC;

-- 7️⃣ Average revenue per customer
SELECT C.Name, AVG(O.Quantity * P.Price) AS AvgRevenue
FROM Orders O
JOIN Customers C ON O.CustomerID = C.CustomerID
JOIN Products P ON O.ProductID = P.ProductID
GROUP BY C.Name
ORDER BY AvgRevenue DESC;

-- 8️⃣ Top 3 best-selling products
SELECT P.ProductName, SUM(O.Quantity) AS UnitsSold
FROM Orders O
JOIN Products P ON O.ProductID = P.ProductID
GROUP BY P.ProductName
ORDER BY UnitsSold DESC
LIMIT 3;

-- 9️⃣ Customers with multiple orders
SELECT C.Name, COUNT(O.OrderID) AS TotalOrders
FROM Orders O
JOIN Customers C ON O.CustomerID = C.CustomerID
GROUP BY C.Name
HAVING TotalOrders > 1
ORDER BY TotalOrders DESC;