CREATE DATABASE InventoryManagement;
USE InventoryManagement;

CREATE TABLE Suppliers
(
    Supplier_ID INT PRIMARY KEY,
    Supplier_Name VARCHAR(100),
    Phone VARCHAR(15),
    Email VARCHAR(100),
    City VARCHAR(50)
);

INSERT INTO Suppliers VALUES
(1,'ABC Traders','9876543210','abc@gmail.com','Indore'),
(2,'Global Suppliers','9876501234','global@gmail.com','Bhopal');

select*from Suppliers;

CREATE TABLE Warehouses
(
    Warehouse_ID INT PRIMARY KEY,
    Warehouse_Name VARCHAR(100),
    Location VARCHAR(100)
);

INSERT INTO Warehouses VALUES
(101,'Central Warehouse','Indore'),
(102,'North Warehouse','Dewas');

select*from Warehouses;

CREATE TABLE Products
(
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT,
    Supplier_ID INT,
    FOREIGN KEY (Supplier_ID)
    REFERENCES Suppliers(Supplier_ID)
);
INSERT INTO Products VALUES
(1001,'Laptop','Electronics',55000,25,1),
(1002,'Mouse','Electronics',500,150,1),
(1003,'Keyboard','Electronics',800,80,2),
(1004,'Monitor','Electronics',12000,15,2);

select*from Products;

CREATE TABLE Warehouse_Stock
(
    Warehouse_ID INT,
    Product_ID INT,
    Quantity INT,

    PRIMARY KEY(Warehouse_ID, Product_ID),

    FOREIGN KEY(Warehouse_ID)
    REFERENCES Warehouses(Warehouse_ID),

    FOREIGN KEY(Product_ID)
    REFERENCES Products(Product_ID)
);

INSERT INTO Warehouse_Stock VALUES
(101,1001,15),
(101,1002,100),
(102,1001,10),
(102,1003,80),
(102,1004,15);

select*from Warehouse_Stock;

CREATE TABLE Customers
(
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100),
    Phone VARCHAR(15),
    Email VARCHAR(100),
    City VARCHAR(50)
);

INSERT INTO Customers VALUES
(201,'Rahul','9874563210','rahul@gmail.com','Indore'),
(202,'Mayur','9988776655','mayur@gmail.com','Dewas');

select*from Customers;

CREATE TABLE Orders
(
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Order_Date DATE,
    Status VARCHAR(30),

    FOREIGN KEY(Customer_ID)
    REFERENCES Customers(Customer_ID)
);

INSERT INTO Orders VALUES
(301,201,'2026-07-18','Delivered'),
(302,202,'2026-07-19','Pending');

select*from Orders;

CREATE TABLE Order_Details
(
    Order_ID INT,
    Product_ID INT,
    Quantity INT,
    Price DECIMAL(10,2),

    PRIMARY KEY(Order_ID, Product_ID),

    FOREIGN KEY(Order_ID)
    REFERENCES Orders(Order_ID),

    FOREIGN KEY(Product_ID)
    REFERENCES Products(Product_ID)
);

INSERT INTO Order_Details VALUES
(301,1002,2,500),
(301,1003,1,800),
(302,1001,1,55000);

select*from Order_Details;

CREATE TABLE Purchase_Orders
(
    Purchase_ID INT PRIMARY KEY,
    Supplier_ID INT,
    Purchase_Date DATE,
    Status VARCHAR(30),

    FOREIGN KEY(Supplier_ID)
    REFERENCES Suppliers(Supplier_ID)
);

INSERT INTO Purchase_Orders VALUES
(401,1,'2026-07-10','Received'),
(402,2,'2026-07-15','Pending');

select*from Purchase_Orders;

CREATE TABLE Purchase_Details
(
    Purchase_ID INT,
    Product_ID INT,
    Quantity INT,
    Cost DECIMAL(10,2),

    PRIMARY KEY(Purchase_ID, Product_ID),

    FOREIGN KEY(Purchase_ID)
    REFERENCES Purchase_Orders(Purchase_ID),

    FOREIGN KEY(Product_ID)
    REFERENCES Products(Product_ID)
);

INSERT INTO Purchase_Details VALUES
(401,1002,100,400),
(401,1003,50,650),
(402,1004,30,10000);

select*from Purchase_Details;

SELECT Product_Name, Stock
FROM Products;

SELECT *
FROM Products
WHERE Stock < 20;

SELECT O.Order_ID,
C.Customer_Name,
O.Order_Date,
O.Status
FROM Orders O
INNER JOIN Customers C
ON O.Customer_ID=C.Customer_ID;

SELECT P.Purchase_ID,
S.Supplier_Name,
P.Purchase_Date
FROM Purchase_Orders P
INNER JOIN Suppliers S
ON P.Supplier_ID=S.Supplier_ID;

SELECT Product_ID,
SUM(Quantity) AS Total_Sold
FROM Order_Details
GROUP BY Product_ID;

SELECT SUM(Quantity*Price) AS Total_Revenue
FROM Order_Details;

SELECT Supplier_Name,
Product_Name
FROM Suppliers
INNER JOIN Products
ON Suppliers.Supplier_ID=Products.Supplier_ID; 

SELECT W.Warehouse_Name,
P.Product_Name,
WS.Quantity
FROM Warehouse_Stock WS
INNER JOIN Warehouses W
ON WS.Warehouse_ID=W.Warehouse_ID
INNER JOIN Products P
ON WS.Product_ID=P.Product_ID;

SELECT Product_ID,
SUM(Quantity) AS Sold
FROM Order_Details
GROUP BY Product_ID
ORDER BY Sold DESC
LIMIT 1;

START TRANSACTION;

UPDATE Products
SET Stock = Stock - 1
WHERE Product_ID = 1001;

INSERT INTO Orders
VALUES (303,201,'2026-07-20','Pending');

INSERT INTO Order_Details
VALUES (303,1001,1,55000);

COMMIT;

ROLLBACK;