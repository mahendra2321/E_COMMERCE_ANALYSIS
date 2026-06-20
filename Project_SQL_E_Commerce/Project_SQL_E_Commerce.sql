/* =====================================
   E-COMMERCE SALES ANALYSIS PROJECT
   Author: Mahendra

   Description:
   This project analyzes e-commerce sales,
   customer behavior, product performance,
   monthly trends, and revenue insights
   using SQL.

   Concepts Used:
   - Joins
   - Aggregate Functions
   - Group By
   - Window Functions
   - CASE Statements
   - CTEs
   - Views
   - Subqueries
   - Indexes
===================================== */
DROP DATABASE IF EXISTS e_commerce_analysis;
/* 1.DATABASE CREATION*/
create database e_commerce_analysis;
use e_commerce_analysis;
/* 2. TABLE CREATION */
-- create tables
create table customers
(customer_id int primary key,
customer_name varchar(100),
city varchar(50),
signup_date date);
-- create product table
create table products(
product_id int primary key,
product_name varchar(100),
category varchar(50),
price decimal(10,2));
-- orders table creation
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);
-- create order items table
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);
/* 3. DATA INSERTION */
-- INSERTING CUSTOMER TABLE VALUES
INSERT INTO customers VALUES
(1,'Mahendra','Bangalore','2025-01-10'),
(2,'Rahul','Hyderabad','2025-01-12'),
(3,'Anjali','Chennai','2025-01-15'),
(4,'Sneha','Mumbai','2025-01-18'),
(5,'Arjun','Delhi','2025-01-20'),
(6,'Priya','Pune','2025-01-22'),
(7,'Kiran','Kolkata','2025-01-25'),
(8,'Neha','Bangalore','2025-01-27'),
(9,'Ravi','Hyderabad','2025-01-29'),
(10,'Pooja','Chennai','2025-02-01'),
(11,'Amit','Delhi','2025-02-03'),
(12,'Divya','Mumbai','2025-02-05'),
(13,'Vikram','Pune','2025-02-07'),
(14,'Suresh','Kolkata','2025-02-10'),
(15,'Kavya','Bangalore','2025-02-12'),
(16,'Harsha','Hyderabad','2025-02-14'),
(17,'Deepika','Chennai','2025-02-16'),
(18,'Nikhil','Mumbai','2025-02-18'),
(19,'Meera','Delhi','2025-02-20'),
(20,'Rohan','Pune','2025-02-22');
INSERT INTO customers VALUES
(21,'Akash','Bangalore','2025-02-24'),
(22,'Varun','Hyderabad','2025-02-25'),
(23,'Swathi','Chennai','2025-02-26'),
(24,'Manoj','Mumbai','2025-02-27'),
(25,'Keerthi','Delhi','2025-02-28');
INSERT INTO customers VALUES
(26,'Sanjay','Bangalore','2025-02-24'),
(27,'Bhavana','Hyderabad','2025-02-25'),
(28,'Tarun','Chennai','2025-02-26'),
(29,'Lavanya','Mumbai','2025-02-27'),
(30,'Naveen','Delhi','2025-02-28'),
(31,'Ishita','Pune','2025-03-01'),
(32,'Prakash','Kolkata','2025-03-02'),
(33,'Asha','Ahmedabad','2025-03-03'),
(34,'Karthik','Jaipur','2025-03-04'),
(35,'Rekha','Lucknow','2025-03-05'),
(36,'Gopal','Bangalore','2025-03-06'),
(37,'Anusha','Hyderabad','2025-03-07'),
(38,'Vinay','Chennai','2025-03-08'),
(39,'Tejas','Mumbai','2025-03-09'),
(40,'Shruthi','Delhi','2025-03-10'),
(41,'Madhu','Pune','2025-03-11'),
(42,'Ajay','Kolkata','2025-03-12'),
(43,'Preethi','Ahmedabad','2025-03-13'),
(44,'Charan','Jaipur','2025-03-14'),
(45,'Nikita','Lucknow','2025-03-15'),
(46,'Surya','Bangalore','2025-03-16'),
(47,'Bhargavi','Hyderabad','2025-03-17'),
(48,'Rohit','Chennai','2025-03-18'),
(49,'Pallavi','Mumbai','2025-03-19'),
(50,'Abhinav','Delhi','2025-03-20');
-- inserting product table values
INSERT INTO products VALUES
(101,'Laptop','Electronics',55000),
(102,'Smartphone','Electronics',25000),
(103,'Headphones','Accessories',2000),
(104,'Keyboard','Accessories',1500),
(105,'Mouse','Accessories',800),
(106,'Monitor','Electronics',12000),
(107,'Tablet','Electronics',18000),
(108,'Smartwatch','Wearables',7000),
(109,'Printer','Office',9000),
(110,'Speaker','Accessories',3500),
(111,'Webcam','Accessories',2500),
(112,'Hard Disk','Storage',5000),
(113,'SSD','Storage',7000),
(114,'Router','Networking',3000),
(115,'Microphone','Accessories',4000),
(116,'Projector','Office',22000),
(117,'Gaming Chair','Furniture',15000),
(118,'USB Cable','Accessories',500),
(119,'Power Bank','Electronics',1800),
(120,'Desk Lamp','Furniture',1200),
(121,'Office Desk','Furniture',10000),
(122,'Cooling Pad','Accessories',1500),
(123,'Graphics Card','Electronics',45000),
(124,'RAM 16GB','Electronics',6000),
(125,'CPU Processor','Electronics',28000),
(126,'WiFi Adapter','Networking',1200),
(127,'Bluetooth Speaker','Accessories',2500),
(128,'External SSD','Storage',8500),
(129,'Stylus Pen','Accessories',1000),
(130,'Smart TV','Electronics',40000),
(131,'Tripod','Accessories',1800),
(132,'Digital Camera','Electronics',65000),
(133,'VR Headset','Electronics',30000),
(134,'Scanner','Office',8000),
(135,'Extension Board','Accessories',700);
-- INSERTING ORDERS TABLE VALUES
INSERT INTO orders VALUES
(1001,1,'2025-01-05',55000),
(1002,2,'2025-01-06',25000),
(1003,3,'2025-01-07',2000),
(1004,4,'2025-01-08',12000),
(1005,5,'2025-01-09',7000),
(1006,6,'2025-01-10',18000),
(1007,7,'2025-01-11',9000),
(1008,8,'2025-01-12',3500),
(1009,9,'2025-01-13',5000),
(1010,10,'2025-01-14',22000),
(1011,11,'2025-01-15',15000),
(1012,12,'2025-01-16',40000),
(1013,13,'2025-01-17',3000),
(1014,14,'2025-01-18',800),
(1015,15,'2025-01-19',45000),
(1016,16,'2025-01-20',6000),
(1017,17,'2025-01-21',28000),
(1018,18,'2025-01-22',2500),
(1019,19,'2025-01-23',65000),
(1020,20,'2025-01-24',700);
INSERT INTO orders VALUES
(1021,21,'2025-01-25',1200),
(1022,22,'2025-01-26',8500),
(1023,23,'2025-01-27',10000),
(1024,24,'2025-01-28',1500),
(1025,25,'2025-01-29',45000),
(1026,26,'2025-01-30',2500),
(1027,27,'2025-02-01',1800),
(1028,28,'2025-02-02',22000),
(1029,29,'2025-02-03',30000),
(1030,30,'2025-02-04',8000),
(1031,31,'2025-02-05',7000),
(1032,32,'2025-02-06',25000),
(1033,33,'2025-02-07',500),
(1034,34,'2025-02-08',65000),
(1035,35,'2025-02-09',55000),
(1036,36,'2025-02-10',4000),
(1037,37,'2025-02-11',28000),
(1038,38,'2025-02-12',18000),
(1039,39,'2025-02-13',3500),
(1040,40,'2025-02-14',5000),
(1041,41,'2025-02-15',12000),
(1042,42,'2025-02-16',9000),
(1043,43,'2025-02-17',700),
(1044,44,'2025-02-18',40000),
(1045,45,'2025-02-19',6000),
(1046,46,'2025-02-20',3000),
(1047,47,'2025-02-21',2000),
(1048,48,'2025-02-22',15000),
(1049,49,'2025-02-23',22000),
(1050,50,'2025-02-24',2500);
INSERT INTO orders VALUES
(1051,1,'2025-02-25',5500),
(1052,2,'2025-02-26',32000),
(1053,3,'2025-02-27',1800),
(1054,4,'2025-02-28',7000),
(1055,5,'2025-03-01',4500),
(1056,6,'2025-03-02',12000),
(1057,7,'2025-03-03',25000),
(1058,8,'2025-03-04',9000),
(1059,9,'2025-03-05',1500),
(1060,10,'2025-03-06',22000),
(1061,11,'2025-03-07',40000),
(1062,12,'2025-03-08',6500),
(1063,13,'2025-03-09',3000),
(1064,14,'2025-03-10',800),
(1065,15,'2025-03-11',55000),
(1066,16,'2025-03-12',6000),
(1067,17,'2025-03-13',18000),
(1068,18,'2025-03-14',2500),
(1069,19,'2025-03-15',30000),
(1070,20,'2025-03-16',7000),
(1071,21,'2025-03-17',1200),
(1072,22,'2025-03-18',8500),
(1073,23,'2025-03-19',10000),
(1074,24,'2025-03-20',1500),
(1075,25,'2025-03-21',45000),
(1076,26,'2025-03-22',2500),
(1077,27,'2025-03-23',1800),
(1078,28,'2025-03-24',22000),
(1079,29,'2025-03-25',30000),
(1080,30,'2025-03-26',8000),
(1081,31,'2025-03-27',7000),
(1082,32,'2025-03-28',25000),
(1083,33,'2025-03-29',500),
(1084,34,'2025-03-30',65000),
(1085,35,'2025-03-31',55000),
(1086,36,'2025-04-01',4000),
(1087,37,'2025-04-02',28000),
(1088,38,'2025-04-03',18000),
(1089,39,'2025-04-04',3500),
(1090,40,'2025-04-05',5000),
(1091,41,'2025-04-06',12000),
(1092,42,'2025-04-07',9000),
(1093,43,'2025-04-08',700),
(1094,44,'2025-04-09',40000),
(1095,45,'2025-04-10',6000),
(1096,46,'2025-04-11',3000),
(1097,47,'2025-04-12',2000),
(1098,48,'2025-04-13',15000),
(1099,49,'2025-04-14',22000),
(1100,50,'2025-04-15',2500);
INSERT INTO orders VALUES
(1101,1,'2025-04-16',55000),
(1102,2,'2025-04-17',25000),
(1103,3,'2025-04-18',2000),
(1104,4,'2025-04-19',12000),
(1105,5,'2025-04-20',7000),
(1106,6,'2025-04-21',18000),
(1107,7,'2025-04-22',9000),
(1108,8,'2025-04-23',3500),
(1109,9,'2025-04-24',5000),
(1110,10,'2025-04-25',22000),
(1111,11,'2025-04-26',15000),
(1112,12,'2025-04-27',40000),
(1113,13,'2025-04-28',3000),
(1114,14,'2025-04-29',800),
(1115,15,'2025-04-30',45000),
(1116,16,'2025-05-01',6000),
(1117,17,'2025-05-02',28000),
(1118,18,'2025-05-03',2500),
(1119,19,'2025-05-04',65000),
(1120,20,'2025-05-05',700),
(1121,21,'2025-05-06',1200),
(1122,22,'2025-05-07',8500),
(1123,23,'2025-05-08',10000),
(1124,24,'2025-05-09',1500),
(1125,25,'2025-05-10',45000),
(1126,26,'2025-05-11',2500),
(1127,27,'2025-05-12',1800),
(1128,28,'2025-05-13',22000),
(1129,29,'2025-05-14',30000),
(1130,30,'2025-05-15',8000),
(1131,31,'2025-05-16',7000),
(1132,32,'2025-05-17',25000),
(1133,33,'2025-05-18',500),
(1134,34,'2025-05-19',65000),
(1135,35,'2025-05-20',55000),
(1136,36,'2025-05-21',4000),
(1137,37,'2025-05-22',28000),
(1138,38,'2025-05-23',18000),
(1139,39,'2025-05-24',3500),
(1140,40,'2025-05-25',5000),
(1141,41,'2025-05-26',12000),
(1142,42,'2025-05-27',9000),
(1143,43,'2025-05-28',700),
(1144,44,'2025-05-29',40000),
(1145,45,'2025-05-30',6000),
(1146,46,'2025-05-31',3000),
(1147,47,'2025-06-01',2000),
(1148,48,'2025-06-02',15000),
(1149,49,'2025-06-03',22000),
(1150,50,'2025-06-04',2500);

-- inserting order_items table values
INSERT INTO order_items VALUES
(1,1001,101,1),
(2,1002,102,1),
(3,1003,103,2),
(4,1004,106,1),
(5,1005,108,1),
(6,1006,107,1),
(7,1007,109,1),
(8,1008,110,1),
(9,1009,112,1),
(10,1010,116,1),
(11,1011,117,1),
(12,1012,130,1),
(13,1013,114,1),
(14,1014,118,1),
(15,1015,123,1),
(16,1016,124,1),
(17,1017,125,1),
(18,1018,111,1),
(19,1019,132,1),
(20,1020,135,1),
(21,1021,120,1),
(22,1022,128,1),
(23,1023,121,1),
(24,1024,104,1),
(25,1025,123,1),
(26,1026,127,1),
(27,1027,119,1),
(28,1028,116,1),
(29,1029,133,1),
(30,1030,134,1),
(31,1031,108,1),
(32,1032,102,1),
(33,1033,118,1),
(34,1034,132,1),
(35,1035,101,1),
(36,1036,115,1),
(37,1037,125,1),
(38,1038,107,1),
(39,1039,110,1),
(40,1040,112,1),
(41,1041,106,1),
(42,1042,109,1),
(43,1043,135,1),
(44,1044,130,1),
(45,1045,124,1),
(46,1046,114,1),
(47,1047,103,1),
(48,1048,117,1),
(49,1049,116,1),
(50,1050,127,1);
INSERT INTO order_items VALUES
(51,1051,119,2),
(52,1052,125,1),
(53,1053,118,2),
(54,1054,108,1),
(55,1055,127,1),
(56,1056,106,1),
(57,1057,102,1),
(58,1058,109,1),
(59,1059,104,1),
(60,1060,116,1),
(61,1061,130,1),
(62,1062,124,1),
(63,1063,114,1),
(64,1064,135,1),
(65,1065,101,1),
(66,1066,115,1),
(67,1067,107,1),
(68,1068,111,1),
(69,1069,133,1),
(70,1070,108,1),
(71,1071,120,1),
(72,1072,128,1),
(73,1073,121,1),
(74,1074,104,1),
(75,1075,123,1),
(76,1076,127,1),
(77,1077,119,1),
(78,1078,116,1),
(79,1079,133,1),
(80,1080,134,1),
(81,1081,108,1),
(82,1082,102,1),
(83,1083,118,1),
(84,1084,132,1),
(85,1085,101,1),
(86,1086,115,1),
(87,1087,125,1),
(88,1088,107,1),
(89,1089,110,1),
(90,1090,112,1),
(91,1091,106,1),
(92,1092,109,1),
(93,1093,135,1),
(94,1094,130,1),
(95,1095,124,1),
(96,1096,114,1),
(97,1097,103,1),
(98,1098,117,1),
(99,1099,116,1),
(100,1100,127,1);
INSERT INTO order_items VALUES
(101,1101,101,1),
(102,1102,102,1),
(103,1103,103,2),
(104,1104,106,1),
(105,1105,108,1),
(106,1106,107,1),
(107,1107,109,1),
(108,1108,110,1),
(109,1109,112,1),
(110,1110,116,1),
(111,1111,117,1),
(112,1112,130,1),
(113,1113,114,1),
(114,1114,118,1),
(115,1115,123,1),
(116,1116,124,1),
(117,1117,125,1),
(118,1118,111,1),
(119,1119,132,1),
(120,1120,135,1),
(121,1121,120,1),
(122,1122,128,1),
(123,1123,121,1),
(124,1124,104,1),
(125,1125,123,1),
(126,1126,127,1),
(127,1127,119,1),
(128,1128,116,1),
(129,1129,133,1),
(130,1130,134,1),
(131,1131,108,1),
(132,1132,102,1),
(133,1133,118,1),
(134,1134,132,1),
(135,1135,101,1),
(136,1136,115,1),
(137,1137,125,1),
(138,1138,107,1),
(139,1139,110,1),
(140,1140,112,1),
(141,1141,106,1),
(142,1142,109,1),
(143,1143,135,1),
(144,1144,130,1),
(145,1145,124,1),
(146,1146,114,1),
(147,1147,103,1),
(148,1148,117,1),
(149,1149,116,1),
(150,1150,127,1);
/* 4. SALES ANALYSIS */
-- total revenue analysis
SELECT 
    SUM(total_amount) AS total_revenue
FROM orders;

-- Avg order values
SELECT 
    AVG(total_amount) AS average_order_value
FROM orders;

-- Highest Order
SELECT 
    MAX(total_amount) AS highest_order
FROM orders;

-- Lowest Order
SELECT 
    MIN(total_amount) AS lowest_order
FROM orders;

-- Total Orders
SELECT 
    COUNT(*) AS total_orders
FROM orders;

-- 
SELECT 
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC;

SELECT 
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;

SELECT 
    p.product_name,
    SUM(p.price * oi.quantity) AS product_revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY product_revenue DESC;


SELECT 
    p.category,
    SUM(p.price * oi.quantity) AS category_revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

SELECT 
    MONTH(order_date) AS month_number,
    SUM(total_amount) AS monthly_sales
FROM orders
GROUP BY MONTH(order_date)
ORDER BY month_number;


SELECT 
    MONTH(order_date) AS month_number,
    SUM(total_amount) AS monthly_sales
FROM orders
GROUP BY MONTH(order_date)
ORDER BY monthly_sales DESC
LIMIT 1;

SELECT 
    MONTH(order_date) AS month_number,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY MONTH(order_date)
ORDER BY month_number;
/* 5. CUSTOMER ANALYSIS */
SELECT 
    c.customer_name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

SELECT 
    c.customer_name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 5;

SELECT 
    customer_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 1;

SELECT 
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;
/* 6. WINDOW FUNCTIONS */
SELECT 
    c.customer_name,
    SUM(o.total_amount) AS total_spent,

    RANK() OVER(
        ORDER BY SUM(o.total_amount) DESC
    ) AS customer_rank

FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id

GROUP BY c.customer_name;

-- dense rank
SELECT 
    c.customer_name,
    SUM(o.total_amount) AS total_spent,

    DENSE_RANK() OVER(
        ORDER BY SUM(o.total_amount) DESC
    ) AS customer_dense_rank

FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id

GROUP BY c.customer_name;

-- customer segmentation using case
/* 7. CASE STATEMENTS */
SELECT 
    c.customer_name,
    SUM(o.total_amount) AS total_spent,

    CASE
        WHEN SUM(o.total_amount) >= 100000 THEN 'High Value'
        WHEN SUM(o.total_amount) >= 50000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment

FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id

GROUP BY c.customer_name
ORDER BY total_spent DESC;

/* 8. CTE */
-- Customer Sales CTE
WITH customer_sales AS (

    SELECT 
        customer_id,
        SUM(total_amount) AS total_spent

    FROM orders

    GROUP BY customer_id
)

SELECT *
FROM customer_sales
WHERE total_spent > (

    SELECT AVG(total_spent)
    FROM customer_sales
);

/* 9. VIEWS */
CREATE VIEW top_customers AS

SELECT 
    c.customer_name,
    SUM(o.total_amount) AS total_spent

FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id

GROUP BY c.customer_name;

SELECT * FROM top_customers;

CREATE VIEW monthly_sales_summary AS

SELECT 
    MONTH(order_date) AS month_number,
    SUM(total_amount) AS monthly_sales

FROM orders

GROUP BY MONTH(order_date);

-- View Output
SELECT * FROM monthly_sales_summary;

/* 10. SUBQUERIES */
SELECT 
    product_name,
    price

FROM products

WHERE price > (

    SELECT AVG(price)
    FROM products
);

-- Customers Spending Above Average
SELECT 
    c.customer_name,
    SUM(o.total_amount) AS total_spent

FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id

GROUP BY c.customer_name

HAVING SUM(o.total_amount) > (

    SELECT AVG(total_spent)
    FROM (

        SELECT 
            customer_id,
            SUM(total_amount) AS total_spent

        FROM orders

        GROUP BY customer_id

    ) AS customer_avg
);

/* 11. INDEXES */
CREATE INDEX idx_customer_id
ON orders(customer_id);

CREATE INDEX idx_product_id
ON order_items(product_id);
/* =====================================
   END OF PROJECT
===================================== */








