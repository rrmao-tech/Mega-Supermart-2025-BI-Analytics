
-- =====================================================
-- TASK 2 | QUERY 21
-- Estimated Labour Cost Analysis
-- By Department and Employment Type
-- =====================================================

WITH EmployeeLabourCost AS
(
    SELECT
        EmployeeID,
        Department,
        EmploymentType,
        Task2ScheduledHours2025 AS ScheduledHours,
        HourlyRateCAD,

        CASE
            WHEN Task2ScheduledHours2025 IS NOT NULL
             AND HourlyRateCAD IS NOT NULL
            THEN
                CAST(Task2ScheduledHours2025 AS DECIMAL(18,2))
                * CAST(HourlyRateCAD AS DECIMAL(18,2))
            ELSE NULL
        END AS EstimatedLabourCostCAD

    FROM dbo.Employees
),

DepartmentCost AS
(
    SELECT
        Department,
        EmploymentType,

        COUNT(DISTINCT EmployeeID) AS EmployeeCount,

        COUNT(DISTINCT
            CASE
                WHEN EstimatedLabourCostCAD IS NOT NULL
                THEN EmployeeID
            END
        ) AS EmployeesWithCompleteCostInputs,

        COUNT(DISTINCT
            CASE
                WHEN EstimatedLabourCostCAD IS NULL
                THEN EmployeeID
            END
        ) AS EmployeesWithMissingCostInputs,

        SUM(ScheduledHours) AS TotalScheduledHours,

        SUM(EstimatedLabourCostCAD)
            AS EstimatedLabourCostCAD

    FROM EmployeeLabourCost

    GROUP BY
        Department,
        EmploymentType
)

SELECT
    Department,
    EmploymentType,
    EmployeeCount,
    EmployeesWithCompleteCostInputs,
    EmployeesWithMissingCostInputs,

    CAST(
        TotalScheduledHours AS DECIMAL(18,2)
    ) AS TotalScheduledHours,

    CAST(
        EstimatedLabourCostCAD AS DECIMAL(18,2)
    ) AS EstimatedLabourCostCAD,

    CAST(
        EstimatedLabourCostCAD
        / NULLIF(EmployeesWithCompleteCostInputs, 0)
        AS DECIMAL(18,2)
    ) AS AverageLabourCostPerEmployeeCAD,

    CAST(
        EstimatedLabourCostCAD * 100.0
        / NULLIF(
            SUM(EstimatedLabourCostCAD) OVER (),
            0
        )
        AS DECIMAL(10,2)
    ) AS LabourCostContributionPct

FROM DepartmentCost

ORDER BY
    EstimatedLabourCostCAD DESC;
