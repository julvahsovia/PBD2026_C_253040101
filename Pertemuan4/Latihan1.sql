SELECT
    d.Name AS DepartmentName,
    s.Name AS ShiftName
FROM HumanResources.Department AS d
CROSS JOIN HumanResources.Shift AS s;

SELECT * FROM HumanResources.Department;
SELECT * FROM HumanResources.Shift AS s;