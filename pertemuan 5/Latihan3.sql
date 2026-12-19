SELECT Name, ListPrice, ProductCategoryID
FROM Product p1
WHERE ListPrice = (
    SELECT MAX(ListPrice)
    FROM Product p2
    WHERE p2.ProductCategoryID = p1.ProductCategoryID
);