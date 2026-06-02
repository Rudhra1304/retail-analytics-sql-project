CREATE DATABASE RetailAnalytics;
USE RetailAnalytics;
CREATE TABLE States (
    StateID INT PRIMARY KEY,
    StateName VARCHAR(100)
);
CREATE TABLE Cities (
    CityID INT PRIMARY KEY,
    CityName VARCHAR(100),
    StateID INT,
    FOREIGN KEY (StateID) REFERENCES States(StateID)
);
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    CityID INT,
    JoinDate DATE,
    FOREIGN KEY (CityID) REFERENCES Cities(CityID)
);
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100)
);
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    CategoryID INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE Order_Details (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    OrderID INT,
    PaymentDate DATE,
    Amount DECIMAL(10,2),
    PaymentMethod VARCHAR(50),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

CREATE TABLE Reviews (
    ReviewID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Rating INT,
    ReviewText VARCHAR(255),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
CREATE TABLE Returns (
    ReturnID INT PRIMARY KEY,
    OrderID INT,
    Reason VARCHAR(255),
    ReturnDate DATE,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);
CREATE TABLE Customer_Segments (
    SegmentID INT PRIMARY KEY,
    CustomerID INT,
    SegmentType VARCHAR(50),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(100),
    CityID INT,
    FOREIGN KEY (CityID) REFERENCES Cities(CityID)
);
CREATE TABLE Inventory (
    InventoryID INT PRIMARY KEY,
    ProductID INT,
    StockQty INT,
    WarehouseLocation VARCHAR(100),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
CREATE TABLE Discounts (
    DiscountID INT PRIMARY KEY,
    ProductID INT,
    DiscountPercent DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(100),
    Role VARCHAR(50),
    CityID INT,
    FOREIGN KEY (CityID) REFERENCES Cities(CityID)
);
CREATE TABLE Invoices (
    InvoiceID INT PRIMARY KEY,
    OrderID INT,
    InvoiceDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);
CREATE TABLE Warehouses (
    WarehouseID INT PRIMARY KEY,
    WarehouseLocation VARCHAR(100),
    CityID INT,
    FOREIGN KEY (CityID) REFERENCES Cities(CityID)
);
CREATE TABLE Delivery_Partners (
    PartnerID INT PRIMARY KEY,
    PartnerName VARCHAR(100),
    Phone VARCHAR(15)
);
CREATE TABLE Stock_Movement (
    MovementID INT PRIMARY KEY,
    ProductID INT,
    WarehouseID INT,
    Quantity INT,
    MovementType VARCHAR(10),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (WarehouseID) REFERENCES Warehouses(WarehouseID)
);
INSERT INTO States VALUES
(1,'Tamil Nadu'),
(2,'Karnataka'),
(3,'Kerala'),
(4,'Andhra Pradesh'),
(5,'Telangana'),
(6,'Maharashtra'),
(7,'Delhi'),
(8,'Gujarat'),
(9,'Rajasthan'),
(10,'UP'),
(11,'MP'),
(12,'Bihar'),
(13,'Punjab'),
(14,'Haryana'),
(15,'West Bengal');
INSERT INTO Cities VALUES
(1,'Chennai',1),
(2,'Coimbatore',1),
(3,'Madurai',1),
(4,'Bangalore',2),
(5,'Mysore',2),
(6,'Kochi',3),
(7,'Hyderabad',5),
(8,'Mumbai',6),
(9,'Pune',6),
(10,'Delhi',7),
(11,'Ahmedabad',8),
(12,'Jaipur',9),
(13,'Lucknow',10),
(14,'Bhopal',11),
(15,'Kolkata',15);
INSERT INTO Customers VALUES
(1,'Laxmi','l1@gmail.com','90001',1,'2024-01-01'),
(2,'Arun','a1@gmail.com','90002',2,'2024-01-02'),
(3,'Meena','m1@gmail.com','90003',3,'2024-01-03'),
(4,'Karthik','k1@gmail.com','90004',4,'2024-01-04'),
(5,'Divya','d1@gmail.com','90005',5,'2024-01-05'),
(6,'Ravi','r1@gmail.com','90006',6,'2024-01-06'),
(7,'Priya','p1@gmail.com','90007',7,'2024-01-07'),
(8,'Vikram','v1@gmail.com','90008',8,'2024-01-08'),
(9,'Anjali','an1@gmail.com','90009',9,'2024-01-09'),
(10,'Suresh','s1@gmail.com','90010',10,'2024-01-10'),
(11,'Nisha','n1@gmail.com','90011',11,'2024-01-11'),
(12,'Manoj','ma1@gmail.com','90012',12,'2024-01-12'),
(13,'Keerthi','ke1@gmail.com','90013',13,'2024-01-13'),
(14,'Rahul','ra1@gmail.com','90014',14,'2024-01-14'),
(15,'Deepa','de1@gmail.com','90015',15,'2024-01-15');
INSERT INTO Categories VALUES
(1,'Electronics'),
(2,'Accessories'),
(3,'Home Appliances'),
(4,'Fashion'),
(5,'Books'),
(6,'Sports'),
(7,'Beauty'),
(8,'Gaming'),
(9,'Mobile Accessories'),
(10,'Furniture'),
(11,'Grocery'),
(12,'Automobile'),
(13,'Healthcare'),
(14,'Stationery'),
(15,'Luxury');
INSERT INTO Products VALUES
(1,'Laptop',1,55000),
(2,'Mobile',1,20000),
(3,'Headphones',2,3000),
(4,'Keyboard',2,1500),
(5,'Mouse',2,800),
(6,'TV',3,40000),
(7,'Shoes',4,2500),
(8,'Book',5,500),
(9,'Cricket Kit',6,7000),
(10,'Perfume',7,1200),
(11,'Gaming Console',8,30000),
(12,'Router',9,3500),
(13,'Sofa',10,15000),
(14,'Medicine Kit',13,900),
(15,'Luxury Watch',15,80000);
INSERT INTO Orders VALUES
(101,1,'2025-01-01',55000),
(102,2,'2025-01-02',20000),
(103,3,'2025-01-03',3000),
(104,4,'2025-01-04',1500),
(105,5,'2025-01-05',800),
(106,6,'2025-01-06',40000),
(107,7,'2025-01-07',2500),
(108,8,'2025-01-08',500),
(109,9,'2025-01-09',7000),
(110,10,'2025-01-10',1200),
(111,11,'2025-01-11',30000),
(112,12,'2025-01-12',3500),
(113,13,'2025-01-13',15000),
(114,14,'2025-01-14',900),
(115,15,'2025-01-15',80000);

INSERT INTO Payments VALUES
(1,101,'2025-01-01',55000,'UPI'),
(2,102,'2025-01-02',20000,'Card'),
(3,103,'2025-01-03',3000,'UPI'),
(4,104,'2025-01-04',1500,'Cash'),
(5,105,'2025-01-05',800,'UPI'),
(6,106,'2025-01-06',40000,'Card'),
(7,107,'2025-01-07',2500,'UPI'),
(8,108,'2025-01-08',500,'Cash'),
(9,109,'2025-01-09',7000,'UPI'),
(10,110,'2025-01-10',1200,'Card'),
(11,111,'2025-01-11',30000,'UPI'),
(12,112,'2025-01-12',3500,'Card'),
(13,113,'2025-01-13',15000,'UPI'),
(14,114,'2025-01-14',900,'Cash'),
(15,115,'2025-01-15',80000,'Card');
INSERT INTO Shipping VALUES
(1,101,'2025-01-02','2025-01-05','Delivered'),
(2,102,'2025-01-03','2025-01-06','Delivered'),
(3,103,'2025-01-04','2025-01-07','Delivered'),
(4,104,'2025-01-05',NULL,'Pending'),
(5,105,'2025-01-06','2025-01-09','Delivered'),
(6,106,'2025-01-07','2025-01-10','Delivered'),
(7,107,'2025-01-08','2025-01-11','Delivered'),
(8,108,'2025-01-09','2025-01-12','Delivered'),
(9,109,'2025-01-10','2025-01-13','Delivered'),
(10,110,'2025-01-11','2025-01-14','Delivered'),
(11,111,'2025-01-12','2025-01-15','Delivered'),
(12,112,'2025-01-13','2025-01-16','Delivered'),
(13,113,'2025-01-14','2025-01-17','Delivered'),
(14,114,'2025-01-15',NULL,'Pending'),
(15,115,'2025-01-16','2025-01-19','Delivered');
INSERT INTO Reviews VALUES
(1,1,1,5,'Excellent product'),
(2,2,2,4,'Good quality'),
(3,3,3,3,'Average product'),
(4,4,4,4,'Nice and useful'),
(5,5,5,5,'Very good'),
(6,6,6,4,'Satisfied'),
(7,7,7,5,'Excellent'),
(8,8,8,3,'Okay product'),
(9,9,9,4,'Good experience'),
(10,10,10,5,'Perfect'),
(11,11,11,5,'Amazing quality'),
(12,12,12,4,'Good service'),
(13,13,13,3,'Average'),
(14,14,14,4,'Nice product'),
(15,15,15,5,'Excellent experience');
INSERT INTO Returns VALUES
(1,104,'Damaged product','2025-01-10'),
(2,108,'Not satisfied','2025-01-11'),
(3,110,'Wrong item','2025-01-12'),
(4,114,'Late delivery','2025-01-13'),
(5,103,'Defective','2025-01-14'),
(6,102,'Size issue','2025-01-15'),
(7,109,'Broken','2025-01-16'),
(8,107,'Changed mind','2025-01-17'),
(9,111,'Faulty','2025-01-18'),
(10,112,'Duplicate order','2025-01-19'),
(11,115,'Packaging issue','2025-01-20'),
(12,106,'Wrong product','2025-01-21'),
(13,105,'Not needed','2025-01-22'),
(14,101,'Late delivery','2025-01-23'),
(15,113,'Minor defect','2025-01-24');
INSERT INTO Customer_Segments VALUES
(1,1,'Platinum'),
(2,2,'Gold'),
(3,3,'Silver'),
(4,4,'Gold'),
(5,5,'Bronze'),
(6,6,'Platinum'),
(7,7,'Gold'),
(8,8,'Silver'),
(9,9,'Bronze'),
(10,10,'Silver'),
(11,11,'Platinum'),
(12,12,'Gold'),
(13,13,'Bronze'),
(14,14,'Silver'),
(15,15,'Platinum');
INSERT INTO Suppliers VALUES
(1,'Dell',1),
(2,'Samsung',2),
(3,'HP',3),
(4,'Apple',4),
(5,'Sony',5),
(6,'LG',6),
(7,'Boat',7),
(8,'Nike',8),
(9,'Adidas',9),
(10,'Lenovo',10),
(11,'Asus',11),
(12,'Bata',12),
(13,'Philips',13),
(14,'Godrej',14),
(15,'Canon',15
INSERT INTO Inventory VALUES
(1,1,50,'Chennai Warehouse'),
(2,2,60,'Coimbatore Warehouse'),
(3,3,70,'Madurai Warehouse'),
(4,4,80,'Bangalore Warehouse'),
(5,5,90,'Mysore Warehouse'),
(6,6,100,'Kochi Warehouse'),
(7,7,110,'Hyderabad Warehouse'),
(8,8,120,'Mumbai Warehouse'),
(9,9,130,'Pune Warehouse'),
(10,10,140,'Delhi Warehouse'),
(11,11,150,'Ahmedabad Warehouse'),
(12,12,160,'Jaipur Warehouse'),
(13,13,170,'Lucknow Warehouse'),
(14,14,180,'Bhopal Warehouse'),
(15,15,190,'Kolkata Warehouse');
INSERT INTO Discounts VALUES
(1,1,10,'2025-01-01','2025-06-01'),
(2,2,5,'2025-01-01','2025-06-01'),
(3,3,15,'2025-01-01','2025-06-01'),
(4,4,20,'2025-01-01','2025-06-01'),
(5,5,25,'2025-01-01','2025-06-01'),
(6,6,10,'2025-01-01','2025-06-01'),
(7,7,30,'2025-01-01','2025-06-01'),
(8,8,5,'2025-01-01','2025-06-01'),
(9,9,12,'2025-01-01','2025-06-01'),
(10,10,18,'2025-01-01','2025-06-01'),
(11,11,22,'2025-01-01','2025-06-01'),
(12,12,8,'2025-01-01','2025-06-01'),
(13,13,10,'2025-01-01','2025-06-01'),
(14,14,7,'2025-01-01','2025-06-01'),
(15,15,20,'2025-01-01','2025-06-01');
INSERT INTO Employees VALUES
(1,'Ravi','Manager',1),
(2,'Priya','Sales',2),
(3,'Arjun','Analyst',3),
(4,'Kiran','Support',4),
(5,'Megha','HR',5),
(6,'Suresh','Manager',6),
(7,'Anita','Sales',7),
(8,'Vijay','Analyst',8),
(9,'Nisha','Support',9),
(10,'Rahul','HR',10),
(11,'Deepa','Manager',11),
(12,'Manoj','Sales',12),
(13,'Keerthi','Analyst',13),
(14,'Ramesh','Support',14),
(15,'Divya','HR',15);
INSERT INTO Invoices VALUES
(1,101,'2025-01-01',55000),
(2,102,'2025-01-02',20000),
(3,103,'2025-01-03',3000),
(4,104,'2025-01-04',1500),
(5,105,'2025-01-05',800),
(6,106,'2025-01-06',40000),
(7,107,'2025-01-07',2500),
(8,108,'2025-01-08',500),
(9,109,'2025-01-09',7000),
(10,110,'2025-01-10',1200),
(11,111,'2025-01-11',30000),
(12,112,'2025-01-12',3500),
(13,113,'2025-01-13',15000),
(14,114,'2025-01-14',900),
(15,115,'2025-01-15',80000);
INSERT INTO Warehouses VALUES
(1,'Chennai Warehouse',1),
(2,'Coimbatore Warehouse',2),
(3,'Madurai Warehouse',3),
(4,'Bangalore Warehouse',4),
(5,'Mysore Warehouse',5),
(6,'Kochi Warehouse',6),
(7,'Hyderabad Warehouse',7),
(8,'Mumbai Warehouse',8),
(9,'Pune Warehouse',9),
(10,'Delhi Warehouse',10),
(11,'Ahmedabad Warehouse',11),
(12,'Jaipur Warehouse',12),
(13,'Lucknow Warehouse',13),
(14,'Bhopal Warehouse',14),
(15,'Kolkata Warehouse',15);
INSERT INTO Delivery_Partners VALUES
(1,'BlueDart','90001'),
(2,'Delhivery','90002'),
(3,'DTDC','90003'),
(4,'Amazon Logistics','90004'),
(5,'Ekart','90005'),
(6,'Shadowfax','90006'),
(7,'XpressBees','90007'),
(8,'FedEx','90008'),
(9,'DHL','90009'),
(10,'India Post','90010'),
(11,'GATI','90011'),
(12,'SafeExpress','90012'),
(13,'Ecom Express','90013'),
(14,'FastTrack','90014'),
(15,'QuickShip','90015');
INSERT INTO Stock_Movement VALUES
(1,1,1,10,'IN'),
(2,2,2,15,'OUT'),
(3,3,3,20,'IN'),
(4,4,4,25,'IN'),
(5,5,5,30,'OUT'),
(6,6,6,40,'IN'),
(7,7,7,35,'OUT'),
(8,8,8,50,'IN'),
(9,9,9,60,'IN'),
(10,10,10,70,'OUT'),
(11,11,11,80,'IN'),
(12,12,12,90,'OUT'),
(13,13,13,100,'IN'),
(14,14,14,110,'OUT'),
(15,15,15,120,'IN');
-- queries
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT Name, Email FROM Customers;
SELECT ProductName, Price FROM Products;
SELECT * FROM Customers
WHERE CityID = 1;
SELECT * FROM Products
WHERE Price > 10000;
SELECT * FROM Orders
WHERE TotalAmount > 20000;
SELECT * FROM Reviews
WHERE Rating = 5;
SELECT DISTINCT PaymentMethod
FROM Payments;
SELECT * FROM Shipping
WHERE Status='Delivered';
SELECT * FROM Customers
ORDER BY Name;
SELECT * FROM Products
ORDER BY Price DESC;
SELECT COUNT(*) AS TotalCustomers
FROM Customers;
SELECT COUNT(*) AS TotalProducts
FROM Products;
SELECT MAX(Price) FROM Products;
SELECT MIN(Price) FROM Products;
SELECT AVG(Price) FROM Products;
SELECT SUM(TotalAmount) FROM Orders;
SELECT * FROM Orders
LIMIT 5;
SELECT ProductName
FROM Products
WHERE ProductName LIKE 'M%';
SELECT CityID,COUNT(*) AS CustomerCount
FROM Customers
GROUP BY CityID;
SELECT CategoryID,COUNT(*) AS ProductCount
FROM Products
GROUP BY CategoryID;
SELECT PaymentMethod,SUM(Amount)
FROM Payments
GROUP BY PaymentMethod;
SELECT Status,COUNT(*)
FROM Shipping
GROUP BY Status;
SELECT CustomerID,SUM(TotalAmount)
FROM Orders
GROUP BY CustomerID;
SELECT ProductID,SUM(Quantity)
FROM Order_Details
GROUP BY ProductID;
SELECT CustomerID,COUNT(OrderID)
FROM Orders
GROUP BY CustomerID;
SELECT CategoryID,AVG(Price)
FROM Products
GROUP BY CategoryID;
SELECT ProductID,AVG(Rating)
FROM Reviews
GROUP BY ProductID;
SELECT ProductID,COUNT(*)
FROM Reviews
GROUP BY ProductID;
SELECT CustomerID,SUM(TotalAmount)
FROM Orders
GROUP BY CustomerID
HAVING SUM(TotalAmount)>50000;
SELECT PaymentMethod,COUNT(*)
FROM Payments
GROUP BY PaymentMethod;
SELECT SegmentType,COUNT(*)
FROM Customer_Segments
GROUP BY SegmentType;
SELECT WarehouseLocation,COUNT(*)
FROM Inventory
GROUP BY WarehouseLocation;
SELECT SupplierName
FROM Suppliers
ORDER BY SupplierName;
SELECT *
FROM Discounts
WHERE DiscountPercent > 15;
SELECT *
FROM Employees
WHERE Role='Manager';
SELECT *
FROM Inventory
WHERE StockQty < 100;
SELECT *
FROM Products
WHERE Price BETWEEN 1000 AND 10000;
SELECT *
FROM Customers
WHERE JoinDate > '2024-01-10';
SELECT c.Name,o.OrderID
FROM Customers c
JOIN Orders o
ON c.CustomerID=o.CustomerID;
SELECT p.ProductName,od.Quantity
FROM Products p
JOIN Order_Details od
ON p.ProductID=od.ProductID;
SELECT c.Name,o.TotalAmount
FROM Customers c
JOIN Orders o
ON c.CustomerID=o.CustomerID;
SELECT p.ProductName,r.Rating
FROM Products p
JOIN Reviews r
ON p.ProductID=r.ProductID;
SELECT o.OrderID,p.Amount
FROM Orders o
JOIN Payments p
ON o.OrderID=p.OrderID;
SELECT c.Name,s.SegmentType
FROM Customers c
JOIN Customer_Segments s
ON c.CustomerID=s.CustomerID;
SELECT p.ProductName,d.DiscountPercent
FROM Products p
JOIN Discounts d
ON p.ProductID=d.ProductID;
SELECT c.Name,ct.CityName
FROM Customers c
JOIN Cities ct
ON c.CityID=ct.CityID;
SELECT ct.CityName,st.StateName
FROM Cities ct
JOIN States st
ON ct.StateID=st.StateID;
SELECT p.ProductName,i.StockQty
FROM Products p
JOIN Inventory i
ON p.ProductID=i.ProductID;
SELECT c.Name,o.OrderID,p.Amount
FROM Customers c
JOIN Orders o ON c.CustomerID=o.CustomerID
JOIN Payments p ON o.OrderID=p.OrderID;
SELECT c.Name,p.ProductName
FROM Customers c
JOIN Orders o ON c.CustomerID=o.CustomerID
JOIN Order_Details od ON o.OrderID=od.OrderID
JOIN Products p ON od.ProductID=p.ProductID;
SELECT c.Name,r.ReviewText
FROM Customers c
JOIN Reviews r
ON c.CustomerID=r.CustomerID;
SELECT o.OrderID,s.Status
FROM Orders o
JOIN Shipping s
ON o.OrderID=s.OrderID;
SELECT p.ProductName,s.SupplierName
FROM Products p
JOIN Suppliers s
ON p.ProductID=s.SupplierID;
-- Top Spending Customer
SELECT CustomerID,SUM(TotalAmount) Revenue
FROM Orders
GROUP BY CustomerID
ORDER BY Revenue DESC
LIMIT 1;
--Top Selling Product
SELECT ProductID,SUM(Quantity)
FROM Order_Details
GROUP BY ProductID
ORDER BY SUM(Quantity) DESC;

--Customer Lifetime Value
SELECT CustomerID,SUM(TotalAmount) CLV
FROM Orders
GROUP BY CustomerID;
--  Customer Churn
SELECT *
FROM Customers
WHERE CustomerID NOT IN
(
SELECT DISTINCT CustomerID
FROM Orders
);
-- Highest Rated Product
SELECT ProductID,AVG(Rating)
FROM Reviews
GROUP BY ProductID
ORDER BY AVG(Rating) DESC;
SELECT ProductName
FROM Products
WHERE Price >
(
SELECT AVG(Price)
FROM Products
);
SELECT *
FROM Orders
WHERE TotalAmount=
(
SELECT MAX(TotalAmount)
FROM Orders
);
SELECT *
FROM Customers
WHERE CustomerID IN
(
SELECT CustomerID
FROM Orders
GROUP BY CustomerID
HAVING COUNT(*)>1
);
SELECT ProductName
FROM Products
WHERE ProductID NOT IN
(
SELECT ProductID
FROM Order_Details
);
SELECT Name
FROM Customers
WHERE CustomerID=
(
SELECT CustomerID
FROM Orders
GROUP BY CustomerID
ORDER BY SUM(TotalAmount) DESC
LIMIT 1
);
SELECT AVG(TotalAmount)
FROM Orders;
SELECT COUNT(*)
FROM Returns;
SELECT ProductID,COUNT(*)
FROM Returns r
JOIN Order_Details od
ON r.OrderID=od.OrderID
GROUP BY ProductID;
SELECT SegmentType,COUNT(*)
FROM Customer_Segments
GROUP BY SegmentType;
SELECT ProductID,SUM(Quantity*Price)
FROM Order_Details
GROUP BY ProductID;
DELIMITER //

CREATE PROCEDURE GetCustomerOrders(IN cid INT)
BEGIN
SELECT *
FROM Orders
WHERE CustomerID=cid;
END//

DELIMITER ;
CALL GetCustomerOrders(1);
DELIMITER //

CREATE PROCEDURE GetProductStock()
BEGIN
SELECT ProductID,StockQty
FROM Inventory;
END//

DELIMITER ;
CREATE VIEW CustomerRevenue AS
SELECT CustomerID,
SUM(TotalAmount) Revenue
FROM Orders
GROUP BY CustomerID;
SELECT * FROM CustomerRevenue;
CREATE TABLE Customer_Log
(
LogID INT AUTO_INCREMENT PRIMARY KEY,
Message VARCHAR(255)
);
DELIMITER //

CREATE TRIGGER AfterCustomerInsert
AFTER INSERT
ON Customers
FOR EACH ROW
BEGIN
INSERT INTO Customer_Log(Message)
VALUES
(CONCAT('New Customer Added: ',NEW.Name));
END//

DELIMITER ;
show tables