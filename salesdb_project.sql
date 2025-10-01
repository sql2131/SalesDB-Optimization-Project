-- ======================================
-- DATABASE CREATION
-- ======================================
CREATE DATABASE IF NOT EXISTS SalesDB;
USE SalesDB;

-- ======================================
-- TABLE CREATION
-- ======================================

-- Customers Table
CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    Region VARCHAR(50)
);

-- Products Table
CREATE TABLE IF NOT EXISTS Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    StockQuantity INT
);

-- Suppliers Table
CREATE TABLE IF NOT EXISTS Suppliers (
    SupplierID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Contact VARCHAR(50)
);

-- Orders Table
CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- OrderDetails Table
CREATE TABLE IF NOT EXISTS OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- ======================================
-- SAMPLE DATA INSERTION
-- ======================================

-- Customers (20 sample rows)
INSERT INTO Customers (Name, Email, Phone, Region) VALUES
('Alice Smith','alice@example.com','1234567890','North'),
('Bob Johnson','bob@example.com','9876543210','South'),
('Charlie Brown','charlie@example.com','1112223333','East'),
('Diana Prince','diana@example.com','4445556666','West'),
('Ethan Hunt','ethan@example.com','7778889999','North'),
('Fiona Glenanne','fiona@example.com','1012023030','South'),
('George Michael','george@example.com','1213141516','East'),
('Hannah Baker','hannah@example.com','1718192021','West'),
('Ian Fleming','ian@example.com','2223334445','North'),
('Jane Doe','jane@example.com','5556667778','South'),
('Kevin Hart','kevin@example.com','8889990001','East'),
('Laura Croft','laura@example.com','3334445556','West'),
('Mike Tyson','mike@example.com','9990001112','North'),
('Nina Simone','nina@example.com','1212121212','South'),
('Oscar Wilde','oscar@example.com','1313131313','East'),
('Paula Abdul','paula@example.com','1414141414','West'),
('Quincy Jones','quincy@example.com','1515151515','North'),
('Rachel Green','rachel@example.com','1616161616','South'),
('Steve Rogers','steve@example.com','1717171717','East'),
('Tina Turner','tina@example.com','1818181818','West');

-- Products (10 sample rows)
INSERT INTO Products (Name, Category, Price, StockQuantity) VALUES
('Laptop','Electronics',800.00,50),
('Mouse','Electronics',20.00,200),
('Keyboard','Electronics',30.00,150),
('Monitor','Electronics',150.00,70),
('Chair','Furniture',120.00,60),
('Desk','Furniture',200.00,40),
('Pen','Stationery',2.00,500),
('Notebook','Stationery',5.00,300),
('Backpack','Accessories',50.00,80),
('Headphones','Electronics',60.00,90);

-- Suppliers (5 sample rows)
INSERT INTO Suppliers (Name, Contact) VALUES
('TechSupplier','tech@example.com'),
('FurniWorld','furni@example.com'),
('StationeryHub','stationery@example.com'),
('AccessoryMart','accessory@example.com'),
('GadgetPro','gadget@example.com');

-- Orders (20 sample rows)
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1,'2025-09-01',820.00),
(2,'2025-09-02',20.00),
(3,'2025-09-03',150.00),
(4,'2025-09-04',120.00),
(5,'2025-09-05',1020.00),
(6,'2025-09-06',60.00),
(7,'2025-09-07',30.00),
(8,'2025-09-08',200.00),
(9,'2025-09-09',800.00),
(10,'2025-09-10',50.00),
(11,'2025-09-11',150.00),
(12,'2025-09-12',500.00),
(13,'2025-09-13',70.00),
(14,'2025-09-14',300.00),
(15,'2025-09-15',900.00),
(16,'2025-09-16',20.00),
(17,'2025-09-17',60.00),
(18,'2025-09-18',150.00),
(19,'2025-09-19',100.00),
(20,'2025-09-20',400.00);

-- OrderDetails (40 sample rows)
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice) VALUES
(1,1,1,800.00),
(1,2,1,20.00),
(2,2,1,20.00),
(3,4,1,150.00),
(4,5,1,120.00),
(5,1,1,800.00),
(5,4,1,150.00),
(6,10,1,60.00),
(7,3,1,30.00),
(8,6,1,200.00),
(9,1,1,800.00),
(10,9,1,50.00),
(11,4,1,150.00),
(12,6,2,200.00),
(13,10,1,70.00),
(14,2,4,20.00),
(14,3,2,30.00),
(15,1,1,800.00),
(15,5,1,120.00),
(16,7,10,2.00),
(17,8,5,5.00),
(18,3,5,30.00),
(19,9,2,50.00),
(20,6,2,200.00),
(2,7,5,2.00),
(3,8,2,5.00),
(4,9,1,50.00),
(5,10,3,60.00),
(6,1,1,800.00),
(7,2,2,20.00),
(8,3,1,30.00),
(9,4,1,150.00),
(10,5,1,120.00),
(11,6,1,200.00),
(12,7,5,2.00),
(13,8,3,5.00),
(14,9,2,50.00),
(15,10,1,60.00),
(16,1,1,800.00),
(17,2,1,20.00),
(18,3,2,30.00),
(19,4,1,150.00),
(20,5,1,120.00);

-- ======================================
-- INDEXES FOR OPTIMIZATION
-- ======================================
CREATE INDEX idx_order_customer ON Orders(CustomerID);
CREATE INDEX idx_order_date ON Orders(OrderDate);
CREATE INDEX idx_orderdetail_product ON OrderDetails(ProductID);

-- ======================================
-- ADVANCED REPORTING QUERIES
-- ======================================

-- 1. Total Sales per Month
SELECT YEAR(OrderDate) AS Year, MONTH(OrderDate) AS Month, SUM(TotalAmount) AS TotalSales
FROM Orders
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY Year, Month;

-- 2. Top 5 Customers by Total Spend
SELECT c.Name, SUM(o.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.Name
ORDER BY TotalSpent DESC
LIMIT 5;

-- 3. Products with Low Stock (<50)
SELECT Name, StockQuantity
FROM Products
WHERE StockQuantity < 50;

-- 4. Monthly Sales by Region
SELECT c.Region, YEAR(o.OrderDate) AS Year, MONTH(o.OrderDate) AS Month, SUM(o.TotalAmount) AS TotalSales
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.Region, YEAR(o.OrderDate), MONTH(o.OrderDate)
ORDER BY c.Region, Year, Month;

-- 5. Products Never Sold
SELECT p.Name
FROM Products p
LEFT JOIN OrderDetails od ON p.ProductID = od.ProductID
WHERE od.ProductID IS NULL;
