SELECT
    Name,
    ListPrice,
    NTILE(4) OVER (
        ORDER BY ListPrice
    ) AS PriceQuartile
FROM dbo.Product
WHERE ListPrice > 0;