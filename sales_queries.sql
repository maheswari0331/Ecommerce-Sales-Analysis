CREATE DATABASE EcommerceDB;
USE EcommerceDB;
CREATE TABLE ecommercesales (Order_ID INT,Product VARCHAR(100),Category VARCHAR(100),
Quantity INT,Sales INT,Profit INT,
Region VARCHAR(50),Order_Date DATE);
INSERT INTO ecommercesales VALUES(1001,'Laptop','Technology',2,80000,12000,'South','2025-01-10');
INSERT INTO ecommercesales VALUES(1002,'Chair','Furniture',3,15000,3000,'North','2025-01-15');
INSERT INTO ecommercesales VALUES(1003,'Phone','Technology',5,50000,10000,'East','2025-01-02');
INSERT INTO ecommercesales VALUES(1004,'Table','Furniture',1,12000,2500,'West','2025-02-10');
INSERT INTO ecommercesales VALUES(1005,'Printer','Office Supplies',2,18000,4000,'South','2025-02-15');
INSERT INTO ecommercesales VALUES(1006,'Notebook','Office Supplies',10,5000,1200,'North','2025-03-01');
INSERT INTO ecommercesales VALUES(1007,'Headphones','Technology',4,8000,2000,'East','2025-03-08');
INSERT INTO ecommercesales VALUES(1008,'Sofa','Furniture',1,30000,6000,'West','2025-03-15');
INSERT INTO ecommercesales VALUES(1009,'Mouse','Technology',6,6000,1500,'South','2025-04-01');
INSERT INTO ecommercesales VALUES(1010,'PenSet','Office Supplies',12,2400,500,'North','2025-04-10');
INSERT INTO ecommercesales VALUES(1011,'Keyboard','Technology',3,9000,2000,'East','2025-04-15');
INSERT INTO ecommercesales VALUES(1012,'Bookshelf','Furniture',2,22000,4500,'South','2025-05-01');
INSERT INTO ecommercesales VALUES(1013,'Calculator','Office Supplies',5,3500,800,'West','2025-05-05');
INSERT INTO ecommercesales VALUES(1014,'Smart Watch','Technology',2,18000,5000,'North','2025-05-12');
INSERT INTO ecommercesales VALUES(1015,'Printer','Office Supplies',4,18000,4000,'South','2025-06-15');
INSERT INTO ecommercesales VALUES(1016,'Calculator','Office Supplies',2,3500,3500,'North','2025-01-06');
INSERT INTO ecommercesales VALUES(1017,'Notebook','Office Supplies',1,5000,5000,'East','2025-07-10');	
INSERT INTO ecommercesales VALUES(1018,'Mouse','Technology',3,6000,6000,'South','2025-07-15');
INSERT INTO ecommercesales VALUES(1019,'Keyboard','Technology',2,9000,9000,'West','2025-01-08');
INSERT INTO ecommercesales VALUES(1020,'Smart Watch','Technology',6,18000,18000,'North','2025-05-08');
SELECT * FROM ecommercesales;
SELECT SUM(Sales) AS Total_Sales FROM ecommercesales;

SELECT Category,SUM(Sales) AS Total_Sales FROM ecommercesales GROUP BY Category;



SELECT SUM(Profit) AS Total_Profit
FROM ecommercesales;


SELECT Region,
       SUM(Profit) AS Total_Profit
FROM ecommercesales
GROUP BY Region;

SELECT Product,
       SUM(Sales) AS Total_Sales
FROM ecommercesales
GROUP BY Product
ORDER BY Total_Sales DESC;