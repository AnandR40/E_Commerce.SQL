create database ecommerce;
use ecommerce;
-- Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Country VARCHAR(50)
);

-- Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10, 2),
    Category VARCHAR(50)
);

-- Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- OrderDetails Table
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
-- Select customers from India, ordered by name
SELECT * FROM Customers
WHERE Country = 'India'
ORDER BY Name;

-- Total quantity sold for each product
SELECT p.ProductName, SUM(od.Quantity) AS TotalSold
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalSold DESC;
-- INNER JOIN: List of orders with customer names
SELECT o.OrderID, c.Name, o.OrderDate
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;

-- LEFT JOIN: List all customers and their orders (if any)
SELECT c.Name, o.OrderID
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- RIGHT JOIN: Products ordered with their quantities (only showing ordered products)
SELECT p.ProductName, od.Quantity
FROM OrderDetails od
RIGHT JOIN Products p ON od.ProductID = p.ProductID;
-- Customers who made more than 3 orders
SELECT Name FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    GROUP BY CustomerID
    HAVING COUNT(*) > 3
);
-- Total sales revenue
SELECT SUM(p.Price * od.Quantity) AS TotalRevenue
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID;

-- Average order value
SELECT AVG(OrderTotal) AS AvgOrderValue
FROM (
    SELECT o.OrderID, SUM(p.Price * od.Quantity) AS OrderTotal
    FROM Orders o
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    JOIN Products p ON od.ProductID = p.ProductID
    GROUP BY o.OrderID
) AS OrderSummary;
-- View to see order summary
CREATE VIEW OrderSummary AS
SELECT o.OrderID, c.Name AS CustomerName, o.OrderDate, 
       SUM(p.Price * od.Quantity) AS TotalAmount
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY o.OrderID, c.Name, o.OrderDate;
-- Index for faster join on foreign keys
CREATE INDEX idx_orders_customer ON Orders(CustomerID);
CREATE INDEX idx_orderdetails_order ON OrderDetails(OrderID);
CREATE INDEX idx_orderdetails_product ON OrderDetails(ProductID);

-- Index on frequently searched fields
CREATE INDEX idx_customers_country ON Customers(Country);
CREATE INDEX idx_products_category ON Products(Category);






