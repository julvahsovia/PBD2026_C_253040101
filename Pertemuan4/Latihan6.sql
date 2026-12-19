SELECT
    p.Name AS ProductName,
    od.OrderQty,
    c.Category
FROM Sales.SalesOrderDetail AS od
INNER JOIN Production.Product AS p
    ON od.ProductID = p.ProductID
INNER JOIN (
    VALUES
        (1, 10, 'Small'),
        (11, 100, 'Large')
) AS c(MinQ, MaxQ, Category)
    ON od.OrderQty BETWEEN c.MinQ AND c.MaxQ
ORDER BY
    od.SalesOrderID,
    od.OrderQty;
GO