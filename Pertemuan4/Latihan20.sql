WITH CategoryList AS (
    SELECT DISTINCT Color
    FROM Production.Product
),
CategoryStats AS (
    SELECT
        p.Color,
        SUM(od.LineTotal) AS GrandTotalSales
    FROM Production.Product AS p
    INNER JOIN Sales.SalesOrderDetail AS od
        ON p.ProductID = od.ProductID
    GROUP BY p.Color
)

SELECT
    ISNULL(c.Color, 'Tanpa Warna') AS CategoryName,
    TopProds.ProductName,
    TopProds.TotalQty,
    CatStats.GrandTotalSales

FROM CategoryList AS c

INNER JOIN CategoryStats AS CatStats
    ON c.Color = CatStats.Color
    OR (c.Color IS NULL AND CatStats.Color IS NULL)

CROSS APPLY (
    SELECT TOP (2)
        p.Name AS ProductName,
        SUM(od.OrderQty) AS TotalQty
    FROM Production.Product AS p
    INNER JOIN Sales.SalesOrderDetail AS od
        ON p.ProductID = od.ProductID
    WHERE
        p.Color = c.Color
        OR (p.Color IS NULL AND c.Color IS NULL)
    GROUP BY
        p.ProductID,
        p.Name
    ORDER BY
        SUM(od.OrderQty) DESC
) AS TopProds

ORDER BY
    CategoryName,
    TopProds.TotalQty DESC;
GO