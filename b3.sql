-- Cột orderId,  orderDate, 
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE DEFAULT (current_date),
    totalAmount DECIMAL(10,2) CHECK (TotalAmount >= 0),
    customer_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);