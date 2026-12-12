
-- =====================================================
-- QUERY 7: Employee Data Integrity Checks
-- =====================================================

SELECT
    COUNT(*) AS TotalEmployeeRecords,
    COUNT(DISTINCT EmployeeID) AS UniqueEmployeeIDs,
    COUNT(*) - COUNT(DISTINCT EmployeeID) AS DuplicateEmployeeIDs,
    SUM(
        CASE
            WHEN HireDate > '2025-12-31' THEN 1
            ELSE 0
        END
    ) AS FutureHireDates
FROM dbo.Employees;
