CREATE DATABASE SalesDB;

--1. Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50)
);

--2. Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

--3. Sales Table
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    SaleDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);


--Customers (20 Rows)
INSERT INTO Customers VALUES
(1,'Ali','Riyadh','Saudi Arabia'),
(2,'Ahmed','Jeddah','Saudi Arabia'),
(3,'John','Dubai','UAE'),
(4,'Sara','Dammam','Saudi Arabia'),
(5,'Omar','Makkah','Saudi Arabia'),
(6,'Ayesha','Medina','Saudi Arabia'),
(7,'Fatima','Riyadh','Saudi Arabia'),
(8,'Khalid','Jubail','Saudi Arabia'),
(9,'Noor','Abha','Saudi Arabia'),
(10,'Bilal','Tabuk','Saudi Arabia'),
(11,'Usman','Riyadh','Saudi Arabia'),
(12,'Mariam','Jeddah','Saudi Arabia'),
(13,'Zaid','Khobar','Saudi Arabia'),
(14,'Hassan','Yanbu','Saudi Arabia'),
(15,'Amina','Taif','Saudi Arabia'),
(16,'Hamza','Riyadh','Saudi Arabia'),
(17,'Yasir','Qassim','Saudi Arabia'),
(18,'Rania','Jazan','Saudi Arabia'),
(19,'Tariq','Najran','Saudi Arabia'),
(20,'Nadia','Hail','Saudi Arabia');


--Products (15 Rows)
INSERT INTO Products VALUES
(101,'Laptop','Electronics',3500),
(102,'Mouse','Electronics',80),
(103,'Keyboard','Electronics',120),
(104,'Monitor','Electronics',900),
(105,'Printer','Electronics',700),
(106,'Mobile','Electronics',2500),
(107,'Headphones','Electronics',300),
(108,'Tablet','Electronics',1800),
(109,'USB Drive','Accessories',50),
(110,'Power Bank','Accessories',120),
(111,'Speaker','Electronics',250),
(112,'Router','Networking',350),
(113,'Webcam','Electronics',200),
(114,'SSD','Storage',400),
(115,'Hard Disk','Storage',500);


--Sales (50+ Rows)
INSERT INTO Sales VALUES
(1,1,101,1,'2025-01-05'),
(2,2,102,3,'2025-01-06'),
(3,3,104,1,'2025-01-07'),
(4,4,106,2,'2025-01-08'),
(5,5,103,1,'2025-01-09'),
(6,6,101,1,'2025-01-10'),
(7,7,109,5,'2025-01-11'),
(8,8,115,2,'2025-01-12'),
(9,9,112,1,'2025-01-13'),
(10,10,106,1,'2025-01-14');



--Sales Data Analysis (Practice Queries)
--Total Sales Revenue
SELECT
    SUM(P.Price * S.Quantity) AS TotalRevenue
FROM Sales S
JOIN Products P
ON S.ProductID = P.ProductID;


--Top 5 Customers
SELECT TOP 5
    C.CustomerName,
    SUM(P.Price * S.Quantity) AS TotalSpent
FROM Sales S
JOIN Customers C ON S.CustomerID = C.CustomerID
JOIN Products P ON S.ProductID = P.ProductID
GROUP BY C.CustomerName
ORDER BY TotalSpent DESC;


--Best Selling Products
SELECT
    P.ProductName,
    SUM(S.Quantity) AS TotalSold
FROM Sales S
JOIN Products P ON S.ProductID = P.ProductID
GROUP BY P.ProductName
ORDER BY TotalSold DESC;


--Monthly Revenue
SELECT
    YEAR(SaleDate) AS Year,
    MONTH(SaleDate) AS Month,
    SUM(P.Price * S.Quantity) AS Revenue
FROM Sales S
JOIN Products P ON S.ProductID = P.ProductID
GROUP BY YEAR(SaleDate), MONTH(SaleDate)
ORDER BY Year, Month;


--Sales by Category
SELECT
    P.Category,
    SUM(P.Price * S.Quantity) AS Revenue
FROM Sales S
JOIN Products P ON S.ProductID = P.ProductID
GROUP BY P.Category;

