DROP TABLE IF EXISTS Order_Details;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Details (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Customers VALUES
(1, 'Alice', 'alice@example.com', 'Delhi', 'India'),
(2, 'Bob', 'bob@example.com', 'Mumbai', 'India'),
(3, 'Charlie', 'charlie@example.com', 'London', 'UK'),
(4, 'Diana', 'diana@example.com', 'New York', 'USA');

INSERT INTO Products VALUES
(1, 'Laptop', 'Electronics', 70000.00),
(2, 'Phone', 'Electronics', 30000.00),
(3, 'Shoes', 'Fashion', 5000.00),
(4, 'Watch', 'Accessories', 8000.00);

INSERT INTO Orders VALUES
(1, 1, '2025-09-01', 'Completed'),
(2, 2, '2025-09-02', 'Pending'),
(3, 1, '2025-09-03', 'Completed'),
(4, 3, '2025-09-04', 'Completed');

INSERT INTO Order_Details VALUES
(1, 1, 1, 1),
(2, 1, 3, 2),
(3, 2, 2, 1),
(4, 3, 4, 1),
(5, 4, 1, 2),
(6, 4, 2, 1);

SELECT customer_id, name, city
FROM Customers
WHERE country = 'India'
ORDER BY name ASC;

SELECT status, COUNT(*) AS total_orders
FROM Orders
GROUP BY status;

SELECT o.order_id, c.name, o.order_date, o.status
FROM Orders o
INNER JOIN Customers c ON o.customer_id = c.customer_id;

SELECT c.name, o.order_id, o.status
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id;

SELECT c.name, o.order_id, o.status
FROM Customers c
RIGHT JOIN Orders o ON c.customer_id = o.customer_id;

SELECT name, customer_id
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders
    GROUP BY customer_id
    HAVING COUNT(order_id) > 1
);

SELECT p.product_name, SUM(od.quantity * p.price) AS total_sales
FROM Order_Details od
JOIN Products p ON od.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC;

SELECT AVG(order_total) AS avg_order_value
FROM (
    SELECT SUM(od.quantity * p.price) AS order_total
    FROM Order_Details od
    JOIN Products p ON od.product_id = p.product_id
    GROUP BY od.order_id
) AS sub;

CREATE VIEW Customer_Sales AS
SELECT c.customer_id, c.name,
       SUM(od.quantity * p.price) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Details od ON o.order_id = od.order_id
JOIN Products p ON od.product_id = p.product_id
GROUP BY c.customer_id, c.name;

CREATE INDEX idx_orders_customer ON Orders(customer_id);
CREATE INDEX idx_orderdetails_order ON Order_Details(order_id);
CREATE INDEX idx_orderdetails_product ON Order_Details(product_id);
