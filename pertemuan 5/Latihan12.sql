SELECT
    YEAR(OrderDate) AS Year,
    MONTH(OrderDate) AS Month,
    SUM(TotalDue) AS Total
FROM SalesOrder
GROUP BY ROLLUP(
    YEAR(OrderDate),
    MONTH(OrderDate)
);