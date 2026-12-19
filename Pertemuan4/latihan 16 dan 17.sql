SELECT
    ProductID,
    [1] AS Offer1,
    [3] AS Offer3,
    [4] AS Offer4,
    [5] AS Offer5,
    [6] AS Offer6
INTO #SalesSummary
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
) AS PivotTable;
-- Menampilkan tabel sementara
SELECT *
FROM #SalesSummary
ORDER BY ProductID;
GO


SELECT
    ProductID,
    OfferName,
    SalesAmount
FROM #SalesSummary
UNPIVOT (
    SalesAmount
    FOR OfferName IN (
        Offer1,
        Offer3,
        Offer4,
        Offer5,
        Offer6
    )
) AS UnpivotTable
ORDER BY ProductID, OfferName;
GO