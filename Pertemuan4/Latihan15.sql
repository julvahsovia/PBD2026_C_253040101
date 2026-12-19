SELECT *
FROM Sales.SalesOrderDetail
PIVOT (
    SUM(LineTotal)
    FOR SpecialOfferID IN ([1], [3], [4], [5], [6])
) AS PivotTable;
GO