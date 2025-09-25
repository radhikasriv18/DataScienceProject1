-- Top 5 most frequently ordered products
SELECT p.productName, COUNT(*) AS orderCount
FROM OrderDetails od
JOIN Products p ON od.productID = p.productID
GROUP BY p.productName
ORDER BY orderCount DESC
LIMIT 5;

-- Highest Revenue Order
SELECT o.orderID, SUM(od.unitPrice * od.quantity * (1 - od.discount)) AS revenue
FROM Orders o
JOIN OrderDetails od ON o.orderID = od.orderID
GROUP BY o.orderID
ORDER BY revenue DESC
LIMIT 1;

-- Products that appear together in the same order

SELECT od1.orderID, p1.productName AS productA, p2.productName AS productB
FROM OrderDetails od1
JOIN OrderDetails od2 
    ON od1.orderID = od2.orderID AND od1.productID < od2.productID
JOIN Products p1 ON od1.productID = p1.productID
JOIN Products p2 ON od2.productID = p2.productID
ORDER BY od1.orderID
LIMIT 10; 

-- Find orders with more than 3 products
SELECT o.orderID, COUNT(od.productID) AS productCount
FROM Orders o
JOIN OrderDetails od ON o.orderID = od.orderID
GROUP BY o.orderID
HAVING productCount > 3;

-- Average unit price of all products

SELECT AVG(unitPrice) AS avgPrice
FROM Products;

-- Total revenue per product
SELECT p.productName, SUM(od.unitPrice * od.quantity * (1 - od.discount)) AS totalRevenue
FROM OrderDetails od
JOIN Products p ON od.productID = p.productID
GROUP BY p.productName
ORDER BY totalRevenue DESC;

-- Orders that contain a specific product 
SELECT DISTINCT o.orderID
FROM Orders o
JOIN OrderDetails od ON o.orderID = od.orderID
WHERE od.productID = 11;

-- Find all products in a specific order
SELECT o.orderID, p.productName, od.unitPrice, od.quantity, od.discount
FROM Orders o
JOIN OrderDetails od ON o.orderID = od.orderID
JOIN Products p ON od.productID = p.productID
WHERE o.orderID = 10248;

-- Top 5 most expensive products
SELECT productName, unitPrice
FROM Products
ORDER BY unitPrice DESC
LIMIT 5;

-- For order 10248, what products were ordered, in what quantity, at what price, and with what discount?
SELECT o.orderID, p.productID, p.productName, od.unitPrice, od.quantity, od.discount
FROM Orders o
JOIN OrderDetails od ON o.orderID = od.orderID
JOIN Products p ON od.productID = p.productID
WHERE o.orderID = 10248;