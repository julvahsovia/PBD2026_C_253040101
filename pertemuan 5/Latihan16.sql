SELECT
    SalesOrderID,
    OrderDate,
    ROW_NUMBER() OVER (
        ORDER BY OrderDate DESC
    ) AS Urutan
FROM dbo.SalesOrder;