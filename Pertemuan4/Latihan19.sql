SELECT
    ProductID,
    PriceType,
    Amount
FROM (
    SELECT
        ProductID,
        ISNULL(StandardCost, 0) AS StandardCost,
        ISNULL(ListPrice, 0) AS ListPrice
    FROM Production.Product
) AS SourceTable

UNPIVOT (
    Amount
    FOR PriceType IN (
        StandardCost,
        ListPrice
    )
) AS UnpivotTable

ORDER BY ProductID, PriceType;
GO