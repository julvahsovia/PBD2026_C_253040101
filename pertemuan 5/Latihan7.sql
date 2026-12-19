WITH Sales23 AS (
    SELECT SUM(TotalDue) AS Total
    FROM SalesOrder
    WHERE YEAR(OrderDate) = 2023
),
Sales24 AS (
    SELECT SUM(TotalDue) AS Total
    FROM SalesOrder
    WHERE YEAR(OrderDate) = 2024
)
SELECT
    Sales23.Total AS Sales2023,
    Sales24.Total AS Sales2024
FROM Sales23, Sales24;