SELECT
    ProductID,
    LocationID,
    SUM(Quantity)
FROM ProductInventory
GROUP BY CUBE(ProductID, LocationID);