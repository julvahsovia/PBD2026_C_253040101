SELECT
    ProductID,
    [1] AS Offer1,
    [3] AS Offer3,
    [4] AS Offer4,
    [5] AS Offer5,
    [6] AS Offer6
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