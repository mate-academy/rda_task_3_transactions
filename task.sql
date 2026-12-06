-- Use our database
USE ShopDB;

-- Some data should be created outside the transaction (here)
-- A new order is empty when created, so it can be inserted without a transaction
INSERT INTO Orders (CustomerID, Date)
    VALUES (1, '2023-01-01');

-- Start the transaction
START TRANSACTION;

-- And some data should be created inside the transaction
-- Adding an item to the order and decreasing the warehouse amount must happen together
INSERT INTO OrderItems (OrderID, ProductID, Count)
    VALUES (LAST_INSERT_ID(), 1, 1);

UPDATE Products SET WarehouseAmount = WarehouseAmount - 1 WHERE ID = 1;

COMMIT;
