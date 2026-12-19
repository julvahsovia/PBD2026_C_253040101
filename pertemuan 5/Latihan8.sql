WITH CategoryTree AS (
    SELECT ID, ParentID, Name, 0 AS Level
    FROM Category
    WHERE ParentID IS NULL

    UNION ALL

    SELECT c.ID, c.ParentID, c.Name, ct.Level + 1
    FROM Category c
    JOIN CategoryTree ct
        ON c.ParentID = ct.ID
)
SELECT *
FROM CategoryTree;