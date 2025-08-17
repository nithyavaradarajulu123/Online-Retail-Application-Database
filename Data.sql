--Inserting values
-- Insert Users
INSERT INTO Users VALUES
(1, 'Alice', 'alice@example.com', 'alice123'),
(2, 'Bob', 'bob@example.com', 'bob123'),
(3, 'mouni', 'mouni87@gmail.com', 'mouni3'),
(4, 'roopa', 'roopa23@gmail.com', 'roopa24'),
(5, 'hritika', 'hritika@gmail.com', 'suri98');

-- Insert Products
INSERT INTO Products VALUES
(101, 'Laptop', 1000.00, 10),
(102, 'Phone', 500.00, 20),
(103, 'Keyboard', 50.00, 50),
(104, 'Mouse', 1200.00, 30),
(105, 'CPU', 2000.00, 50),
(106, 'Cable', 400.00, 60);

-- Insert Carts
INSERT INTO Cart VALUES
(1, 1, '2025-08-01'),
(2, 2, '2025-08-02'),
(3, 4, '2025-06-01'),
(4, 3, '2025-07-04');

-- Insert Cart Items
INSERT INTO CartItems VALUES
(1, 101, 1), -- Alice adds 1 Laptop
(1, 103, 2), -- Alice adds 2 Keyboards
(2, 102, 1), -- bob adds 1 phone
(3, 106, 1), -- mouni adds 1 Laptop
(4, 105, 2), -- roopa adds 2 Keyboards
(1, 104, 1); -- alice adds 1 Phone

-- Insert Orders
INSERT INTO Orders VALUES
(1001, 1, '2025-08-03'),
(1002, 2, '2025-08-04'),
(1003, 3, '2025-07-04'),
(1004, 4, '2025-07-08');

-- Insert Order Items
INSERT INTO OrderItems VALUES
(1001, 101, 1, 1000.00), -- Alice bought 1 Laptop
(1001, 103, 2, 50.00),   -- Alice bought 2 Keyboards
(1002, 102, 1, 500.00),  -- Bob bought 1 Phone
(1003, 106, 1, 400.00), -- mouni bought 1 cable
(1004, 105, 2, 4000.00),   -- roopa bought 2 CPU
(1005, 104, 1, 1200.00);  -- Alice bought 1 Mouse

