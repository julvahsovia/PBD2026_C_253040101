SELECT
    ProductID,
    ISNULL([1], 0) AS Offer1,
    ISNULL([3], 0) AS Offer3,
    ISNULL([4], 0) AS Offer4,
    ISNULL([5], 0) AS Offer5,
    ISNULL([6], 0) AS Offer6
FROM (
    SELECT
        ProductID,
        SpecialOfferID,
        LineTotal
    FROM Sales.SalesOrderDetail
) AS SourceTable

PIVOT (
    SUM(LineTotal)
    FOR SpecialOfferID IN ([1], [3], [4], [5], [6])
) AS PivotTable

ORDER BY ProductID;
GO