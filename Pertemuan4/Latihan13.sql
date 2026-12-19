SELECT
    Gender,
    [M] AS Married,
    [S] AS Single
FROM (
    SELECT
        Gender,
        MaritalStatus,
        BusinessEntityID
    FROM HumanResources.Employee
) AS SourceTable

PIVOT (
    COUNT(BusinessEntityID)
    FOR MaritalStatus IN ([M], [S])
) AS PivotTable

ORDER BY Gender;
GO