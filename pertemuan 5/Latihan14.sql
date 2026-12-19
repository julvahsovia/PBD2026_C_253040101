SELECT
    CASE
        WHEN GROUPING(YEAR(OrderDate)) = 1
        THEN 'Grand Total'
        ELSE CAST(YEAR(OrderDate) AS VARCHAR)
    END AS Year,
    SUM(TotalDue)
FROM SalesOrder
GROUP BY ROLLUP(YEAR(OrderDate));