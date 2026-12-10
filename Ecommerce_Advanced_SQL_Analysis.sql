SHOW TABLES FROM ecommerce_analysis;
SHOW TABLES FROM ecommerce_analysis;
CREATE TABLE ecommerce_analysis.customers (
    Customer_ID VARCHAR(10) PRIMARY KEY,
    Customer_Name VARCHAR(50),
    City VARCHAR(50),
    Customer_Segment VARCHAR(20),
    Signup_Date DATE
);
INSERT INTO ecommerce_analysis.customers
VALUES
('C001','Aarav','Hyderabad','Premium','2025-10-10'),
('C002','Diya','Warangal','Regular','2025-11-15'),
('C003','Rohan','Karimnagar','Regular','2025-12-01'),
('C004','Sneha','Hyderabad','Premium','2025-09-20'),
('C005','Arjun','Nizamabad','New','2026-01-02'),
('C006','Meera','Hyderabad','Regular','2025-08-12'),
('C007','Kiran','Khammam','New','2026-01-05'),
('C008','Priya','Siddipet','Regular','2025-12-18');
SELECT * FROM ecommerce_analysis.customers;
CREATE TABLE ecommerce_analysis.products (
    Product_ID VARCHAR(10) PRIMARY KEY,
    Product_Name VARCHAR(50),
    Category VARCHAR(50),
    Product_Cost DECIMAL(10,2)
);
INSERT INTO ecommerce_analysis.products
VALUES
('P001','Running Shoes','Footwear',900),
('P002','Smart Watch','Electronics',700),
('P003','Backpack','Accessories',400),
('P004','Headphones','Electronics',1500),
('P005','T-Shirt','Clothing',250),
('P006','Water Bottle','Accessories',150),
('P007','Sports Jacket','Clothing',1800),
('P008','Fitness Band','Electronics',1000);
SELECT * FROM ecommerce_analysis.products;
SELECT o.Order_ID,
       c.Customer_Name,
       c.City,
       o.Order_Value
FROM ecommerce_analysis.orders AS o
INNER JOIN ecommerce_analysis.customers AS c
ON o.Customer_ID = c.Customer_ID;
SELECT o.Order_ID,
       c.Customer_Name,
       p.Product_Name,
       p.Category,
       o.Order_Value
FROM ecommerce_analysis.orders AS o
INNER JOIN ecommerce_analysis.customers AS c
ON o.Customer_ID = c.Customer_ID
INNER JOIN ecommerce_analysis.products AS p
ON o.Product_ID = p.Product_ID;
SELECT c.Customer_ID,
       c.Customer_Name,
       COUNT(o.Order_ID) AS Total_Orders
FROM ecommerce_analysis.customers AS c
LEFT JOIN ecommerce_analysis.orders AS o
ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Customer_Name
ORDER BY Total_Orders DESC;
SELECT c.Customer_Name,
       SUM(o.Order_Value) AS Total_Revenue
FROM ecommerce_analysis.orders AS o
INNER JOIN ecommerce_analysis.customers AS c
ON o.Customer_ID = c.Customer_ID
WHERE o.Order_Status = 'Delivered'
GROUP BY c.Customer_ID, c.Customer_Name
ORDER BY Total_Revenue DESC;
SELECT c.City,
       SUM(o.Order_Value) AS Total_Revenue
FROM ecommerce_analysis.orders AS o
INNER JOIN ecommerce_analysis.customers AS c
ON o.Customer_ID = c.Customer_ID
WHERE o.Order_Status = 'Delivered'
GROUP BY c.City
ORDER BY Total_Revenue DESC;
SELECT p.Category,
       SUM(o.Order_Value) AS Total_Revenue
FROM ecommerce_analysis.orders AS o
INNER JOIN ecommerce_analysis.products AS p
ON o.Product_ID = p.Product_ID
WHERE o.Order_Status = 'Delivered'
GROUP BY p.Category
ORDER BY Total_Revenue DESC;
SELECT p.Product_Name,
       SUM(o.Order_Value) AS Total_Revenue,
       SUM(o.Quantity * p.Product_Cost) AS Total_Cost,
       SUM(o.Order_Value - 
           (o.Quantity * p.Product_Cost)) AS Gross_Profit
FROM ecommerce_analysis.orders AS o
INNER JOIN ecommerce_analysis.products AS p
ON o.Product_ID = p.Product_ID
WHERE o.Order_Status = 'Delivered'
GROUP BY p.Product_ID, p.Product_Name
ORDER BY Gross_Profit DESC;
SELECT COUNT(*) AS Total_Orders,
       COUNT(DISTINCT Customer_ID) AS Total_Customers,
       SUM(Order_Value) AS Total_Order_Value,
       SUM(CASE WHEN Order_Status = 'Delivered'
           THEN Order_Value ELSE 0 END) AS Delivered_Revenue
FROM ecommerce_analysis.orders;
SELECT SUM(o.Order_Value) AS Total_Revenue,
       SUM(o.Quantity * p.Product_Cost) AS Total_Cost,
       SUM(o.Order_Value - o.Quantity * p.Product_Cost)
           AS Gross_Profit
FROM ecommerce_analysis.orders AS o
INNER JOIN ecommerce_analysis.products AS p
ON o.Product_ID = p.Product_ID
WHERE o.Order_Status = 'Delivered';
