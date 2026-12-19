USE PBDModul3;
GO

ALTER TABLE HumanResources.Employee
ADD ManagerID INT NULL;
GO

UPDATE HumanResources.Employee
SET ManagerID =
    CASE
        WHEN BusinessEntityID = 1 THEN NULL
        WHEN BusinessEntityID = 2 THEN 1
        WHEN BusinessEntityID IN (3, 4) THEN 2
        WHEN BusinessEntityID BETWEEN 5 AND 10 THEN 3
        ELSE 1
    END;
GO

SELECT
    Emp.BusinessEntityID AS EmployeeID,
    Mgr.BusinessEntityID AS ManagerID
FROM HumanResources.Employee AS Emp
LEFT JOIN HumanResources.Employee AS Mgr
    ON Emp.ManagerID = Mgr.BusinessEntityID;