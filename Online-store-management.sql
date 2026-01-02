-- Online Store Management System (SQL Project)
-- Author: Abha Soni
-- Description: Relational database design and sales analysis



CREATE DATABASE ONLINE_STORE_MANAGEMENT_SYSTEM_SQL ;
GO

USE ONLINE_STORE_MANAGEMENT_SYSTEM_SQL;
GO
CREATE TABLE Customer (
    Customer_id INT PRIMARY KEY,
    Customer_name VARCHAR(100),
    City VARCHAR(100)
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price INT
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    Customer_id INT,
    product_id INT,
    order_date INT,
    Quantity INT,
    FOREIGN KEY (Customer_id) REFERENCES Customer(Customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
INSERT INTO Customer VALUES
(1,'Aarav Sharma','Delhi'),
(2,'Priya Singh','Mumbai'),
(3,'Rohan Mehta','Bangalore'),
(4,'Ananya Gupta','Hyderabad'),
(5,'Karan Patel','Ahmedabad'),
(6,'Neha Verma','Pune'),
(7,'Aditya Rao','Chennai'),
(8,'Simran Kaur','Chandigarh'),
(9,'Ishaan Kapoor','Jaipur'),
(10,'Meera Joshi','Kolkata');


INSERT INTO Products VALUES
(1,'Laptop',55000),
(2,'Smartphone',25000),
(3,'Headphones',2000),
(4,'Bluetooth Speaker',3500),
(5,'Keyboard',1200),
(6,'Mouse',700),
(7,'Smartwatch',5000),
(8,'Monitor',11000),
(9,'USB Cable',250),
(10,'Tablet',18000);


INSERT INTO Orders VALUES
(1,1,3,20250101,2),
(2,2,1,20250103,1),
(3,3,6,20250105,3),
(4,4,2,20250107,1),
(5,5,8,20250110,2),
(6,6,4,20250112,1),
(7,7,7,20250115,1),
(8,8,5,20250116,4),
(9,9,10,20250118,1),
(10,10,9,20250120,5);



-- View all orders with customer & product
SELECT 
    o.order_id,
    c.Customer_name,
    p.product_name,
    o.Quantity,
    o.order_date
FROM Orders o
JOIN Customer c ON o.Customer_id = c.Customer_id
JOIN Products p ON o.product_id = p.product_id;


-- Total revenue per order
SELECT 
    o.order_id,
    SUM(p.price * o.Quantity) AS total_revenue
FROM Orders o
JOIN Products p ON o.product_id = p.product_id
GROUP BY o.order_id;



-- Customer-wise total spending
SELECT 
    c.Customer_name,
    SUM(p.price * o.Quantity) AS total_spent
FROM Orders o
JOIN Customer c ON o.Customer_id = c.Customer_id
JOIN Products p ON o.product_id = p.product_id
GROUP BY c.Customer_name;


-- Cumulative Revenue
SELECT 
    order_date,
    SUM(p.price * Quantity) AS daily_revenue,
    SUM(SUM(p.price * Quantity)) 
        OVER (ORDER BY order_date) AS cumulative_revenue
FROM Orders o
JOIN Products p ON o.product_id = p.product_id
GROUP BY order_date;

