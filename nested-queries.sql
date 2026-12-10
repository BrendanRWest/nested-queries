-- Question 1

SELECT ProductName FROM  Products
WHERE UnitPrice = (
  SELECT MAX(UnitPrice)
  FROM Products
);

-- Question 2

SELECT Orders.OrderID, Orders.ShipName, Orders.ShipAddress FROM Orders
WHERE Orders.ShipVia =(
  SELECT ShipperID FROM Shippers WHERE CompanyName = 'Federal Shipping'
);

-- Question 3

SELECT OrderID FROM `Order Details`
WHERE ProductID = (
  SELECT ProductID FROM Products
  WHERE ProductName = 'Sasquatch Ale'
);

