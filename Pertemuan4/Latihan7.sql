SELECT
    od.SalesOrderID,
    od.ProductID,
    od.SpecialOfferID,
    od.OrderQty,
    sop.OfferLabel
FROM Sales.SalesOrderDetail AS od
INNER JOIN (
    VALUES
        (17, 4, 'Offer 4'),
        (24, 5, 'Offer 5'),
        (24, 6, 'Offer 6'),
        (25, 5, 'Offer 5'),
        (25, 6, 'Offer 6')
) AS sop(ProductID, SpecialOfferID, OfferLabel)
    ON od.ProductID = sop.ProductID
    AND od.SpecialOfferID = sop.SpecialOfferID
ORDER BY
    od.SalesOrderID;
GO