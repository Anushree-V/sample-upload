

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







































