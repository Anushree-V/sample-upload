

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50)
);

INSERT INTO Customers VALUES
(1, 'Arun', 'arun@gmail.com', 'Chennai');
INSERT INTO Customers VALUES
(2, 'Priya', 'priya@gmail.com', 'Madurai');
INSERT INTO Customers VALUES
(3, 'Karthik', 'karthik@gmail.com', 'Coimbatore');
INSERT INTO Customers VALUES
(4, 'Divya', 'divya@gmail.com', 'Chennai');
INSERT INTO Customers VALUES
(5, 'Rahul', 'rahul@gmail.com', 'Theni');

select * from Customers;

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 50000, 10);

INSERT INTO Products VALUES
(102, 'Mobile', 'Electronics', 20000, 20);

INSERT INTO Products VALUES
(103, 'Headphones', 'Accessories', 1500, 30);

INSERT INTO Products VALUES
(104, 'Shoes', 'Fashion', 2500, 15);

INSERT INTO Products VALUES
(105, 'Watch', 'Fashion', 3000, 25);

select * from Products;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);

INSERT INTO Orders VALUES
(1001, 1, '01-09-2026', 'Delivered');
INSERT INTO Orders VALUES
(1002, 2, '02-09-2026', 'Shipped');
INSERT INTO Orders VALUES
(1003, 3, '03-09-2026', 'Delivered');
INSERT INTO Orders VALUES
(1004, 1, '05-09-2026', 'Pending');
INSERT INTO Orders VALUES
(1005, 4, '06-09-2026', 'Delivered');

select *  from Orders;

CREATE TABLE Payments_det(
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(30),
    payment_amount DECIMAL(10,2),
    payment_status VARCHAR(30)
);
INSERT INTO Payments_det VALUES
(501, 1001, 'UPI', 50000, 'Paid');
INSERT INTO Payments_det VALUES
(502, 1002, 'Card', 20000, 'Paid');
INSERT INTO Payments_det VALUES
(503, 1003, 'Cash', 5000, 'Paid');
INSERT INTO Payments_det VALUES
(504, 1004, 'UPI', 3000, 'Pending');
INSERT INTO Payments_det VALUES
(505, 1005, 'Card', 4500, 'Paid');

CREATE TABLE Order_Details (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2)
);


INSERT INTO Order_Details VALUES
(1, 1001, 101, 1, 50000);
INSERT INTO Order_Details VALUES
(2, 1002, 102, 1, 20000);
INSERT INTO Order_Details VALUES
(3, 1003, 104, 2, 2500);
INSERT INTO Order_Details VALUES
(4, 1004, 105, 1, 3000);
INSERT INTO Order_Details VALUES
(5, 1005, 103, 3, 1500);

select * from Order_Details;

select * from Payments_Det;

SELECT product_name, category, price
FROM Products
WHERE price > 3000;

SELECT product_name, price, stock
FROM Products
WHERE category = 'Electronics';

SELECT product_name, price
FROM Products
ORDER BY price DESC;

SELECT DISTINCT category
FROM Products;

SELECT COUNT(*) AS total_customers
FROM Customers;

SELECT MAX(price) AS highest_price
FROM Products;

SELECT COUNT(*) AS total_orders
FROM Orders;

SELECT MIN(price) AS lowest_price
FROM Products;

SELECT ROUND(AVG(price), 2) AS average_price
FROM Products;

SELECT SUM(stock) AS total_stock
FROM Products;

SELECT SUM(payment_amount) AS total_sales
FROM Payments
WHERE payment_status = 'Paid';

SELECT ROUND(AVG(payment_amount), 2) AS average_payment
FROM Payments;

SELECT category, COUNT(*) AS total_products
FROM Products
GROUP BY category;

SELECT category, ROUND(AVG(price), 2) AS average_price
FROM Products
GROUP BY category;

SELECT order_status, COUNT(*) AS total_orders
FROM Orders
GROUP BY order_status;

SELECT payment_method, SUM(payment_amount) AS total_amount
FROM Payments
GROUP BY payment_method;

SELECT category, COUNT(*) AS total_products
FROM Products
GROUP BY category
HAVING COUNT(*) > 1;

SELECT product_name, price
FROM Products
WHERE price BETWEEN 2000 AND 30000;

SELECT product_name, price
FROM Products
WHERE product_name LIKE '%o%';

SELECT c.customer_name, COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

SELECT c.customer_name,
       o.order_id,
       o.order_date,
       o.order_status
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id;

SELECT p.product_name,
       od.quantity,
       od.unit_price
FROM Products p
JOIN Order_Details od
ON p.product_id = od.product_id;

SELECT c.customer_name,
       COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

SELECT p.product_name,
       SUM(od.quantity) AS total_quantity_sold
FROM Products p
JOIN Order_Details od
ON p.product_id = od.product_id
GROUP BY p.product_name;

SELECT product_name,
       stock
FROM Products
WHERE stock < 20;

SELECT *
FROM Orders
WHERE order_date > '02-09-2026';

SELECT payment_id,
       order_id,
       payment_amount
FROM Payments
WHERE payment_amount >
      (SELECT AVG(payment_amount)
       FROM Payments);
       
       SELECT product_name,
       price
FROM Products
WHERE price >
      (SELECT AVG(price)
       FROM Products);
       
       SELECT product_name,
       price,
       CASE
           WHEN price >= 30000 THEN 'High Price'
           WHEN price >= 10000 THEN 'Medium Price'
           ELSE 'Low Price'
       END AS price_category
FROM Products;

SELECT c.customer_name,
       COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
HAVING COUNT(o.order_id) > 1;

SELECT c.customer_name,
       c.city,
       o.order_status
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered';

SELECT p.product_name,
       o.order_date,
       od.quantity
FROM Products p
JOIN Order_Details od
ON p.product_id = od.product_id
JOIN Orders o
ON od.order_id = o.order_id;


SELECT payment_method,
       SUM(payment_amount) AS total_amount
FROM Payments
GROUP BY payment_method;

SELECT payment_method,
       SUM(payment_amount) AS total_amount
FROM Payments
GROUP BY payment_method
HAVING SUM(payment_amount) > 10000;

SELECT MAX(price) AS second_highest_price
FROM Products
WHERE price < (
    SELECT MAX(price)
    FROM Products
);

SELECT product_name,
       price
FROM Products
WHERE price = (
    SELECT MAX(price)
    FROM Products
);

SELECT DISTINCT c.customer_name
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id;

SELECT p.product_name,
       SUM(od.quantity * od.unit_price) AS total_value
FROM Products p
JOIN Order_Details od
ON p.product_id = od.product_id
GROUP BY p.product_name;


SELECT UPPER(customer_name) AS customer_name
FROM Customers;






































