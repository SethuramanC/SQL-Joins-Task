use tempdb
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);
go
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
go
INSERT INTO Customers (customer_id, customer_name, email, city) VALUES
(1, 'John Smith', 'john@email.com', 'New York'),
(2, 'Sarah Johnson', 'sarah@email.com', 'Los Angeles'),
(3, 'Mike Brown', 'mike@email.com', 'Chicago'),
(4, 'Emily Davis', 'emily@email.com', 'Houston'),
(5, 'David Wilson', 'david@email.com', 'Phoenix');
go
INSERT INTO Orders (order_id, customer_id, order_date, amount) VALUES
(101, 1, '2024-01-15', 250.00),
(102, 1, '2024-02-20', 150.00),
(103, 2, '2024-01-18', 300.00),
(104, 3, '2024-03-10', 450.00),
(105, 5, '2024-03-15', 200.00);  
go

-- 1. INNER JOIN
SELECT 
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date,
    o.amount
FROM Customers c
INNER JOIN Orders o ON c.customer_id = o.customer_id;
go

-- 2. LEFT JOIN (LEFT OUTER JOIN)
SELECT 
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date,
    o.amount
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id;
go

-- 3. RIGHT JOIN (RIGHT OUTER JOIN)
SELECT 
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date,
    o.amount
FROM Customers c
RIGHT JOIN Orders o ON c.customer_id = o.customer_id;
go

-- 4. FULL JOIN (FULL OUTER JOIN)
SELECT 
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date,
    o.amount
FROM Customers c
FULL OUTER JOIN Orders o ON c.customer_id = o.customer_id;
go