-- SQL E-Commerce Sales Analytics Project
CREATE DATABASE SQL_Project;
USE SQL_Project;

-- CREATE TABLE -- 

CREATE TABLE Customers1 (
CustomerID INT PRIMARY KEY,
CustomerName VARCHAR(100),
Gender VARCHAR(20),
Age INT,
Email VARCHAR(100),
Phone VARCHAR(20),
City VARCHAR(50),
State VARCHAR(50),
Country VARCHAR(50),
CustomerTier VARCHAR(20),
RegistrationDate DATE);


CREATE TABLE Products1 (
ProductID INT PRIMARY KEY,
ProductName VARCHAR(150),
Category VARCHAR(50),
SubCategory VARCHAR(50),
Brand VARCHAR(50),
UnitPrice DECIMAL(10,2),
StockQuantity INT,
Supplier VARCHAR(100));


CREATE TABLE Orders1 (
OrderID INT PRIMARY KEY,
CustomerID INT,
OrderDate DATE,
SalesChannel VARCHAR(50),
OrderStatus VARCHAR(30),
ShipingCharge DECIMAL(10,2),
DiscountPercentage DECIMAL(5,2),
TaxAmount DECIMAL(10,2),
OrderTOtal DECIMAL(12,2),
FOREIGN KEY (CustomerID) REFERENCES Customers1(CustomerID));


CREATE TABLE OrderDetails1 (
OrderDetailID INT PRIMARY KEY,
OrderID INT,
ProductID INT,
Quantity INT,
UnitPrice DECIMAL(10,2),
GrossAmount DECIMAL(12,2),
DiscountAmount DECIMAL(12,2),
LineTotal DECIMAL(12,2),
FOREIGN KEY (OrderID) REFERENCES Orders1(OrderID),
FOREIGN KEY (ProductID) REFERENCES Products1(ProductID));


CREATE TABLE Payments1 (
PaymentID INT PRIMARY KEY,
OrderID INT,
PaymentDate DATE,
PaymentMethod VARCHAR(50),
PaymentStatus VARCHAR(30),
Amount DECIMAL(12,2),
TransactionReference VARCHAR(50),
FOREIGN KEY (OrderID) REFERENCES Orders1(OrderID));


CREATE TABLE Shipments1 (
ShipmentID INT PRIMARY KEY,
OrderID INT,
Courier VARCHAR(50),
ShipDate DATE,
DeliveryDate DATE,
TrackingStatus VARCHAR(30),
DeliveryCity VARCHAR(50),
DeliveryState VARCHAR(50),
FOREIGN KEY (OrderID) REFERENCES Orders1(OrderID));

-- Check Whether Data is Save.

SELECT * FROM Customers1;
SELECT * FROM Products1;
SELECT * FROM Orders1;
SELECT * FROM OrderDetails1;
SELECT * FROM Payments1;
SELECT * FROM Shipments1;

-- Check the total records.
SELECT COUNT(*) FROM Customers1;
SELECT COUNT(*) FROM Products1;
SELECT COUNT(*) FROM Orders1;
SELECT COUNT(*) FROM OrderDetails1;
SELECT COUNT(*) FROM Payments1;
SELECT COUNT(*) FROM Shipments1;

-- 01. Display CustomerName, Age, Email, City, Country.
SELECT CustomerName, Age, Email, City, Country
FROM Customers1;

-- 02. Display OrderID, OrderStatus, DiscountPercent.
SELECT OrderID, OrderStatus, DiscountPercent
FROM Orders1;

-- 03. Display ShipmentID, Courier, Tracking Status.
SELECT ShipmentID, Courier, TrackingStatus
FROM Shipments1;

-- 04. Find all products belonging to the Beauty Cateory.
SELECT *
FROM Products1
WHERE Category = 'Beauty';

-- 05. Display products sorted by  Unitprice in ascending order.
SELECT * FROM Products1
ORDER BY UnitPrice ASC;
 
-- 06. Find Order Placed during 2026.
SELECT * FROM Orders1
WHERE YEAR(OrderDate) = 2026;

-- 07. Find orderdetails with price greater than 2000Rs.
SELECT OrderDetailID, UnitPrice
FROM OrderDetails1
WHERE UnitPrice > 2000
Order BY UnitPrice DESC;

-- 08. Find the payment Method belonging to the Cash.
SELECT PaymentID, PaymentMethod
FROM Payments1
WHERE PaymentMethod = 'Cash';

-- 09. Find Unique Brand from the products table.
SELECT DISTINCT Brand
FROM Products1;

-- 10. Display Customers who belongs to Maharashtra state.
SELECT * FROM Customers1
WHERE State = 'Maharashtra';

-- 11. Display the top 5 most expensive products.
SELECT * FROM Products1
ORDER BY UnitPrice DESC
LIMIT 5;

-- 12. Find products whose name starts with 'A'.
SELECT * FROM Products1
WHERE ProductName LIKE 'A%';

-- 13. Find customers whose name ends with 'N'.
SELECT * FROM Customers1
WHERE CustomerName LIKE '%N';

-- 14. Display orderdetails with unitprices  between 2000 and 5000.
SELECT * FROM OrderDetails1
WHERE UnitPrice BETWEEN 2000 AND 5000;

-- 15. Display payments whose amount is not between 3000 and 5000.
SELECT * FROM Payments1
WHERE Amount NOT BETWEEN 3000 AND 5000;

-- 16. Find products whose subcategory is either accessories or Home decor.
SELECT * FROM Products1
WHERE Subcategory IN ('Accessories','Home Decor');

-- 17. Display orderdetail where Discount amount is null.
SELECT * FROM OrderDetails1
WHERE DiscountAmount IS NULL;

-- Aggregate Function Query.

-- 18. Find the total sales amount in payments.
SELECT SUM(Amount) AS Total_Sales
FROM Payments1;

-- 19. Find the average product unitprice.
SELECT AVG(UnitPrice) AS 
Average_Product_UnitPrice
FROM Products1;

-- 20. Find the total number of category in products.
SELECT COUNT(*) AS Total_category
FROM Products1;

-- 21. Find the highest order in payment.
SELECT MAX(Amount) AS Highest_Order
FROM Payments1;

-- 22. Find the lowest order amount in payment.
SELECT MIN(Amount) AS Lowest_Order
FROM Payments1;

-- GROUP BY FUNCTION-- 
-- 23. Find total sales for each category.
SELECT CustomerID, SUM(TaxAmount) AS Total_Sales
FROM orders1
GROUP BY CustomerID;

-- 24. Find total revenue for each order.
SELECT OrderID, SUM(Amount) AS Total_Revenue
FROM payments1
GROUP BY OrderID;

-- 25. Find the number of orders placed by each customer.
SELECT CustomerID,
COUNT(OrderID) AS Total_Orders
FROM Orders1
GROUP BY CustomerID;

-- 26. Find the total revenue generated by each sales channel.
SELECT SalesChannel,
SUM(OrderTotal) AS Total_Revenue
FROM Orders1
GROUP BY SalesChannel;

-- Aggregate Fuctions with Having Function.-- 

-- 27. Find customers who placed more than one order.
SELECT CustomerID,
COUNT(OrderID) AS Total_Orders
FROM Orders1
GROUP BY CustomerID
Having COUNT(OrderID) > 1;

-- 28. Display categories having more than 3 products.
SELECT Category, COUNT(*) AS
Total_Products
FROM products1
GROUP BY Category
Having COUNT(*) > 3;

-- JOIN QUERY-- 
-- 29. Display customer names with their order details.
SELECT
C.CustomerName,
O.OrderID,
O.OrderDate,
O.OrderTotal
FROM Customers1 C
INNER JOIN Orders1 O 
ON C.CustomerID = O.CustomerID;

-- 30. Find customers who have never placed an order.
SELECT 
C.CustomerID,
C.CustomerName
FROM Customers1 C
LEFT JOIN Orders1 O
ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;

-- 31. Display all orders,even if the customers doesnot exist.
SELECT
C.CustomerName,
O.CustomerID,
O.TaxAmount
FROM Customers1 C
RIGHT JOIN Orders1 O
ON C.CustomerID = O.CustomerID;

-- 32. Display product names with quantity sold.
SELECT
P.ProductName,
SUM(OD.Quantity) AS Total_Quantity
FROM Products1 P
INNER JOIN OrderDetails1 OD
ON P.ProductID = OD.ProductID
GROUP BY P.ProductName;

-- 33. Find products that have never been ordered.
SELECT
P.ProductID,
P.ProductName
FROM Products1 P 
LEFT JOIN OrderDetails1 OD
ON P.ProductID = OD.ProductID
WHERE OD.OrderDetailID IS NULL;

-- 34. Display customer names with their payment methods and payment status.
SELECT
C.CustomerName,
O.OrderID,
P.PaymentMethod,
P.PaymentStatus,
P.Amount
FROM Customers1 C
LEFT JOIN Orders1 O
ON C.CustomerID = O.CustomerID
JOIN Payments1 P
ON O.OrderID = P.OrderID;

-- 35. Display order details with courier and delivery status.
SELECT
O.OrderID,
O.OrderDate,
O.OrderTotal,
S.Courier,
S.TrackingStatus,
S.DeliveryCity
FROM Orders1 O
LEFT JOIN Shipments1 S
ON O.OrderID = S.OrderID;

-- SUBQUERY QUESTION-- 
-- 36. Find products whose price is greater than the average product price.
SELECT * FROM Products1
WHERE UnitPrice > (
SELECT AVG(UnitPrice)
FROM Products1);

-- 37. Find the second highest orderdetail price.
SELECT MAX(UnitPrice) AS Second_Highest_Price
FROM OrderDetails1
WHERE UnitPrice < (
SELECT MAX(UnitPrice)
FROM OrderDetails1);

-- 38. Find Order having an amount greater than the average order amount.
SELECT * FROM Orders1
WHERE OrderTotal > (
SELECT AVG(OrderTotal)
FROM Orders1);

-- 39. Find the cheapest product.
SELECT * FROM Products1
WHERE UnitPrice = (
SELECT MIN(UnitPrice)
FROM Products1);

-- 40. Find orders placed by customers from Mumbai.
SELECT * FROM Orders1
WHERE CustomerID IN (
SELECT CustomerID
FROM Customers1
WHERE City = 'Mumbai');

-- 41. Find products belonging to categories represented by products supplied by a particular supplier.
SELECT * FROM Products1
WHERE Category IN (
SELECT Category 
FROM Products1
WHERE Supplier = 'Prime Traders');

-- 42. Find products whose price is greater than ALL product prices in the furniture category.
SELECT * FROM Products1
WHERE UnitPrice > ALL (
SELECT UnitPrice
FROM Products1
WHERE Category = 'Furniture');

-- 43. Find products whose price is greater than ANY product price in the furniture category.
SELECT * FROM Products1
WHERE UnitPrice > ANY (
SELECT UnitPrice
FROM Products1
WHERE Category = 'Furniture');

-- WINDOW FUNCTION -- 
-- 44. Calculate running total of amount.
SELECT OrderID,
OrderDate,
TaxAmount,
SUM(TaxAmount) OVER (
ORDER BY OrderDate, OrderID
) AS Running_Total
FROM Orders1;

-- 45. Assign a row number to each order based on ordertotal in descending order.
SELECT 
OrderID,
OrderTotal,
ROW_Number() 
OVER (ORDER BY OrderTotal DESC
) AS RowNum
FROM Orders1;

-- 46. Rank products based on their unit price.
SELECT 
ProductName,
UnitPrice,
RANK() 
OVER (ORDER BY UnitPrice DESC) AS Product_Rank
FROM Products1;

-- 47. Rank products within each category based on price.
SELECT
ProductName,
Category,
UnitPrice,
DENSE_RANK()
OVER (PARTITION BY Category
ORDER BY UnitPrice DESC)
AS Category_Rank
FROM Products1;

-- 48. Calculate average order value for each customer.
SELECT
CustomerID,
OrderID,
OrderTotal,
AVG(OrderTotal) 
OVER (PARTITION BY CustomerID) 
AS Average_Order_Value
FROM Orders1;

-- 49. Find the highest order amount for each customer.
SELECT
CustomerID,
OrderID,
OrderTotal,
MAX(OrderTotal) 
OVER (PARTITION BY CustomerID)
AS Highest_Order
FROM Orders1;

-- 50. Find the lowest product price in each category.
SELECT
ProductName,
Category,
UnitPrice,
MIN(UnitPrice)
OVER (PARTITION BY Category)
AS Lowest_Category_Price
FROM Products1;

-- 51. Find the previous amount for each customer using LAG().
SELECT
CustomerID,
OrderID,
OrderDate,
OrderTotal,
LAG(OrderTotal) 
OVER (PARTITION BY CustomerID
ORDER BY OrderDate, OrderID)
AS Previous_Order
FROM Orders1;

-- 52. Find the next order amount for each customer using LEAD().
SELECT
CustomerID,
OrderID,
OrderDate,
OrderTotal,
LEAD(OrderTotal) 
OVER (PARTITION BY CustomerID
ORDER BY OrderDate, OrderID)
AS Next_Order
FROM Orders1;

-- 53. Divide customers into 4 groups based on total spending using NTILE().
WITH CustomerSales AS (
SELECT 
CustomerID,
SUM(OrderTotal) AS Total_Spent
FROM Orders1
GROUP BY CustomerID)
SELECT
CustomerID,
Total_Spent,
NTILE(4) 
OVER (ORDER BY Total_Spent DESC
) AS Spending_Group
FROM CustomerSales;

-- 54. Find the most expensive product in each category using First_Value.
SELECT
ProductName,
Category,
UnitPrice,
FIRST_VALUE (ProductName)
OVER (PARTITION BY Category
ORDER BY UnitPrice DESC)
AS Most_Expensive_Product
FROM Products1;

-- CTE QUESTION -- 
-- 55.Find customers from Nagpur using CTE.
WITH NagpurCustomers AS (
SELECT * FROM Customers1
WHERE City = 'Nagpur')
SELECT * FROM NagpurCustomers;

-- 56. Find products whose price is greater than 5000Rs.
WITH ProductData AS (
SELECT * FROM Products1
)
SELECT * FROM ProductData
WHERE UnitPrice > 5000;

-- 57. Calculate total spending by each customer.
WITH CustomerSales AS (
SELECT 
CustomerID,
SUM(OrderTotal) AS Total_Spent
FROM Orders1
GROUP BY CustomerID)
SELECT * FROM CustomerSales;

-- 58. Find the average order value.
WITH AverageSales AS (
SELECT AVG(OrderTotal) AS Average_Order
FROM Orders1)
SELECT * FROM AverageSales;

-- 59. Display product names with their total revenue.
WITH ProductSales AS (
SELECT
ProductID,
SUM(LineTotal) AS Total_Revenue
FROM OrderDetails1
GROUP BY ProductID)
SELECT 
P.ProductName,
PS.Total_Revenue
FROM Products1 P
JOIN ProductSales PS
ON P.ProductID = PS.ProductID;

-- 60. Find customer names with their order count. 
WITH OrderCount AS (
SELECT 
CustomerID,
COUNT(OrderID) AS Total_Orders
FROM Orders1
GROUP BY CustomerID)
SELECT 
C.CustomerName,
OC.Total_Orders
FROM Customers C
JOIN OrderCOUNT OC
ON C.CustomerID = OC.CustomerID;

-------------- END OF PROJECT -------------------- 
