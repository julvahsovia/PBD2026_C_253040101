SELECT
    YEAR(OrderDate),
    CustomerID,
    SUM(TotalDue)
FROM SalesOrder
WHERE YEAR(OrderDate) = 2023
GROUP BY GROUPING SETS (
    (YEAR(OrderDate)),
    (CustomerID)
);