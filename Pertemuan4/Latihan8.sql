SELECT
    c.Color,
    top_products.Name AS ProductName,
    top_products.ListPrice
FROM (
    SELECT DISTINCT Color
    FROM Production.Product
    WHERE Color IS NOT NULL
) AS c

CROSS APPLY (
    SELECT TOP (3)
        Name,
        ListPrice
    FROM Production.Product
    WHERE Color = c.Color
    ORDER BY ListPrice DESC
) AS top_products

ORDER BY
    c.Color,
    top_products.ListPrice DESC;
GO