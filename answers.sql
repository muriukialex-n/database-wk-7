-- ========================================
-- Assignment: Database Design and Normalization
-- ========================================

-- Question 1 🛠️ Achieving 1NF
-- Original table ProductDetail has repeating groups in the Products column.
-- Transform it into 1NF by splitting products into separate rows.

-- Example normalized table:
-- ProductDetail_1NF(OrderID, CustomerName, Product)

INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product)
VALUES
(101, 'John Doe', 'Laptop'),
(101, 'John Doe', 'Mouse'),
(102, 'Jane Smith', 'Tablet'),
(102, 'Jane Smith', 'Keyboard'),
(102, 'Jane Smith', 'Mouse'),
(103, 'Emily Clark', 'Phone');

-- ========================================

-- Question 2 🧩 Achieving 2NF
-- OrderDetails is in 1NF but has partial dependency:
-- CustomerName depends only on OrderID (not on the whole primary key).
-- To achieve 2NF, split into two tables:
--   Orders(OrderID, CustomerName)
--   OrderProducts(OrderID, Product, Quantity)

-- Create Orders table
INSERT INTO Orders (OrderID, CustomerName)
VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

-- Create OrderProducts table
INSERT INTO OrderProducts (OrderID, Product, Quantity)
VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- ========================================
-- End of Assignment
-- ========================================
