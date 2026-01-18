CREATE DATABASE SalesDB;
USE SalesDB;

CREATE TABLE Customers (
     Customer_ID INT,
     Customer_Name VARCHAR(100),
     City VARCHAR(100),
     PhoneNumber VARCHAR(20)
); 

CREATE TABLE Products (
     Product_ID INT,
     Product_Name VARCHAR(100) NOT NULL,
     Category VARCHAR(50),
     Price DECIMAL(10,2) NOT NULL,
);

CREATE TABLE Orders (
    Order_ID INT,
    Customer_ID INT NOT NULL,
    Order_Date DATE NOT NULL,
    Total_Amount DECIMAL(10,2),

);

CREATE TABLE Order_Items (
     Order_ID INT NOT NULL,
     Product_ID INT NOT NULL,
     Quantity INT NOT NULL,
     Subtotal DECIMAL(10,2) NOT NULL
);

-- CUSTOMER TABLE VALUES

 INSERT INTO customers (customer_ID, customer_Name, city, phoneNumber) VALUES

(1, 'Akhil', 'Hyderabad', '9876543210'),
(2, 'Rahul', 'Mumbai', '9867543120'),
(3, 'Sanjay', 'Bangalore', '9123456780'),
(4, 'Kiran', 'Chennai', '9988776655'),
(5, 'Rohit', 'Pune', '9090909090');

-- PRODUCT TABLE VALUES 

INSERT INTO products (product_ID, product_Name, category, price) VALUES

(1, 'Laptop Bag', 'Accessories', 1500),
(2, 'Wireless Mouse', 'Electronics', 550),
(3, 'Keyboard', 'Electronics', 1800),
(4, 'USB Cable', 'Accessories', 250),
(5, 'Headphones', 'Electronics', 1600);


-- ORDER TABLE VALUES 

INSERT INTO Orders (Order_ID, Customer_ID, Order_Date, Total_Amount)
VALUES
(101, 1, '2024-01-10', 3500.00),
(102, 2, '2024-01-12', 5650.00),
(103, 3, '2024-01-15', 3200.00),
(104, 1, '2024-01-18', 550.00),
(105, 4, '2024-01-20', 6200.00);


-- ORDER ITEMS TABLE VALUES

INSERT INTO Order_Items (Order_ID, Product_ID, Quantity, Subtotal)
VALUES

   (101, 1, 2, 2*1500),  -- 2 Laptop Bags = 3000

   (101, 2, 1, 1*550),   -- 1 Wireless Mouse = 550

   (102, 3, 3, 3*1800),  -- 3 Keyboards = 5400

   (102, 4, 1, 1*250),   -- 1 USB Cable = 250

   (103, 5, 2, 2*1600),  -- 2 Headphones = 3200

   (104, 2, 1, 1*550),   -- 1 Wireless Mouse = 550

   (105, 1, 2, 2*1500),  -- 2 Laptop Bags = 3000

   (105, 5, 2, 2*1600);  -- 2 Headphones = 3200


  
  
   1-- Show all customers

   SELECT * FROM customers;

   2-- Show all products

   SELECT * FROM products;

   3-- Show all orders

   SELECT * FROM orders;

   4-- Show all order_items

   SELECT * FROM Order_Items;

   5--Find total sales amount

   SELECT SUM(TotalAmount) AS Total_Sales
   FROM Orders;

   6-- Find total number of orders placed by each customer

   SELECT C.Customer_Name, COUNT(O.Order_ID) AS TotalOrders
   FROM Customers C
   JOIN Orders O ON C.Customer_ID = O.Customer_ID
   GROUP BY C.Customer_Name;

  7-- List top 3 highest priced products

   SELECT TOP 3 *
   FROM Products
   ORDER BY price DESC;

  8-- Find the average price of each product category

  SELECT category, AVG(price) AS AvgPrice
  FROM Products
  GROUP BY category;


  9--Find the most selling product (highest quantity)

   SELECT TOP 1 P.Product_Name, SUM(Oi.quantity) AS TotalSold
   FROM Order_Items Oi
   JOIN Products P ON Oi.Product_ID = P.Product_ID
   GROUP BY P.Product_Name
   ORDER BY TotalSold DESC;

  10-- Which city gives more orders

  SELECT 
    C.City,
    COUNT(O.Order_ID) AS Total_Orders
  FROM Customers c
  JOIN Orders O ON C.Customer_ID = O.Customer_ID
  GROUP BY C.City
  ORDER BY Total_Orders DESC;

 11-- Monthly sales report

 SELECT 
    FORMAT(Order_Date, 'yyyy-MM') AS Month,
    SUM(Total_Amount) AS Total_Sales
FROM Orders
GROUP BY FORMAT(Order_Date, 'yyyy-MM')
ORDER BY Month;






   








   