SELECT
    od.SalesOrderID,
    od.SalesOrderDetailID,
    od.ProductID,
    od.OrderQty,
    calc.NetUnitPrice,
    calc.TotalPrice,
    calc.Status
FROM Sales.SalesOrderDetail AS od

CROSS APPLY (
    SELECT
        od.UnitPrice * (1 - od.UnitPriceDiscount) AS NetUnitPrice,
        od.UnitPrice * (1 - od.UnitPriceDiscount)
            * od.OrderQty AS TotalPrice,
        CASE
            WHEN od.OrderQty > 10 THEN 'Jumlah Besar'
            ELSE 'Jumlah Kecil'
        END AS Status
) AS calc

ORDER BY od.SalesOrderID;
GO