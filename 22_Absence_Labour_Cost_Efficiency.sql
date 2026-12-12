SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_SCHEMA, TABLE_NAME;

SELECT
    AbsenceValueBasis,
    COUNT(*) AS EmployeeCount,
    SUM(Task2ScheduledHours2025) AS TotalScheduledHours,
    SUM(Task2AbsentHours2025) AS TotalAbsentHours
FROM dbo.Employees
GROUP BY AbsenceValueBasis
ORDER BY EmployeeCount DESC;

SELECT
    AbsenceValueBasis,

    COUNT(*) AS EmployeeCount,

    SUM(CASE
        WHEN Task2ScheduledHours2025 IS NULL
        THEN 1 ELSE 0
    END) AS MissingScheduledHours,

    SUM(CASE
        WHEN Task2AbsentHours2025 IS NULL
        THEN 1 ELSE 0
    END) AS MissingAbsentHours,

    SUM(CASE
        WHEN HourlyRateCAD IS NULL
        THEN 1 ELSE 0
    END) AS MissingHourlyRates,

    SUM(CASE
        WHEN Task2ScheduledHours2025 <= 0
        THEN 1 ELSE 0
    END) AS NonPositiveScheduledHours,

    SUM(CASE
        WHEN Task2AbsentHours2025 < 0
        THEN 1 ELSE 0
    END) AS NegativeAbsentHours,

    SUM(CASE
        WHEN Task2AbsentHours2025 >
             Task2ScheduledHours2025
        THEN 1 ELSE 0
    END) AS AbsenceExceedsScheduledHours

FROM dbo.Employees

GROUP BY AbsenceValueBasis

ORDER BY EmployeeCount DESC;

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'Employees'
ORDER BY ORDINAL_POSITION;

SELECT
    AbsenceValueBasis,

    COUNT(*) AS EmployeeCount,

    MIN(HireDate) AS EarliestHireDate,
    MAX(HireDate) AS LatestHireDate,

    SUM(CASE
        WHEN HireDate >= '2025-01-01'
         AND HireDate < '2026-01-01'
        THEN 1 ELSE 0
    END) AS EmployeesHiredIn2025,

    SUM(Task1ScheduledHours2025)
        AS Task1ScheduledHours,

    SUM(Task2ScheduledHours2025)
        AS Task2ScheduledHours,

    SUM(Task1AbsentHours)
        AS Task1AbsentHours,

    SUM(Task2AbsentHours2025)
        AS Task2AbsentHours,

    SUM(Task2ScheduledHours2025)
        - SUM(Task1ScheduledHours2025)
        AS ScheduledHoursDifference,

    SUM(Task2AbsentHours2025)
        - SUM(Task1AbsentHours)
        AS AbsentHoursDifference

FROM dbo.Employees

GROUP BY AbsenceValueBasis

ORDER BY EmployeeCount DESC;

WITH ProrationCheck AS
(
    SELECT
        EmployeeID,
        HireDate,
        AbsenceValueBasis,

        Task1ScheduledHours2025,
        Task2ScheduledHours2025,

        Task1AbsentHours,
        Task2AbsentHours2025,

        CAST(
            DATEDIFF(
                DAY,
                HireDate,
                '2026-01-01'
            ) AS FLOAT
        ) / 365.0 AS CalendarProrationFactor,

        Task2ScheduledHours2025 /
        NULLIF(
            CAST(Task1ScheduledHours2025 AS FLOAT),
            0
        ) AS ActualScheduledProrationFactor

    FROM dbo.Employees

    WHERE AbsenceValueBasis IN
    (
        'Prorated Task 1 absence',
        'Synthetic estimate for missing Task 1 absence'
    )
)

SELECT
    AbsenceValueBasis,

    COUNT(*) AS EmployeeCount,

    AVG(CalendarProrationFactor)
        AS AverageCalendarProrationFactor,

    AVG(ActualScheduledProrationFactor)
        AS AverageActualProrationFactor,

    MIN(ActualScheduledProrationFactor)
        AS MinimumActualProrationFactor,

    MAX(ActualScheduledProrationFactor)
        AS MaximumActualProrationFactor,

    SUM(CASE
        WHEN ABS(
            ActualScheduledProrationFactor -
            CalendarProrationFactor
        ) < 0.000001
        THEN 1 ELSE 0
    END) AS MatchingProrationRecords

FROM ProrationCheck

GROUP BY AbsenceValueBasis

ORDER BY EmployeeCount DESC;

WITH ProrationCheck AS
(
    SELECT
        EmployeeID,
        AbsenceValueBasis,

        Task1ScheduledHours2025,
        Task2ScheduledHours2025,

        CAST(
            DATEDIFF(
                DAY,
                HireDate,
                '2026-01-01'
            ) AS FLOAT
        ) / 365.0 AS CalendarFactor,

        Task2ScheduledHours2025 /
        NULLIF(
            CAST(Task1ScheduledHours2025 AS FLOAT),
            0
        ) AS ActualFactor

    FROM dbo.Employees

    WHERE AbsenceValueBasis IN
    (
        'Prorated Task 1 absence',
        'Synthetic estimate for missing Task 1 absence'
    )
)

SELECT
    AbsenceValueBasis,
    COUNT(*) AS EmployeeCount,

    AVG(ABS(ActualFactor - CalendarFactor))
        AS AverageAbsoluteDifference,

    MAX(ABS(ActualFactor - CalendarFactor))
        AS MaximumAbsoluteDifference,

    SUM(CASE
        WHEN ABS(ActualFactor - CalendarFactor) <= 0.0001
        THEN 1 ELSE 0
    END) AS MatchingWithin0001,

    SUM(CASE
        WHEN ABS(ActualFactor - CalendarFactor) <= 0.001
        THEN 1 ELSE 0
    END) AS MatchingWithin001,

    SUM(CASE
        WHEN ABS(ActualFactor - CalendarFactor) <= 0.01
        THEN 1 ELSE 0
    END) AS MatchingWithin001

FROM ProrationCheck

GROUP BY AbsenceValueBasis;

WITH AbsenceProrationCheck AS
(
    SELECT
        EmployeeID,
        Task1AbsentHours,
        Task2AbsentHours2025,

        CAST(
            DATEDIFF(
                DAY,
                HireDate,
                '2026-01-01'
            ) AS FLOAT
        ) / 365.0 AS CalendarFactor,

        Task2AbsentHours2025 /
        NULLIF(
            CAST(Task1AbsentHours AS FLOAT),
            0
        ) AS ActualAbsenceFactor

    FROM dbo.Employees

    WHERE AbsenceValueBasis = 'Prorated Task 1 absence'
)

SELECT
    COUNT(*) AS TotalEmployees,

    SUM(CASE
        WHEN Task1AbsentHours IS NULL
        THEN 1 ELSE 0
    END) AS MissingTask1Absence,

    SUM(CASE
        WHEN Task1AbsentHours = 0
        THEN 1 ELSE 0
    END) AS ZeroTask1Absence,

    SUM(CASE
        WHEN Task1AbsentHours > 0
        THEN 1 ELSE 0
    END) AS EmployeesWithPositiveTask1Absence,

    AVG(ABS(
        ActualAbsenceFactor - CalendarFactor
    )) AS AverageAbsoluteDifference,

    MAX(ABS(
        ActualAbsenceFactor - CalendarFactor
    )) AS MaximumAbsoluteDifference,

    SUM(CASE
        WHEN ABS(
            ActualAbsenceFactor - CalendarFactor
        ) <= 0.001
        THEN 1 ELSE 0
    END) AS MatchingWithin001

FROM AbsenceProrationCheck;

SELECT
    CASE
        WHEN Task1AbsentHours = 0
            THEN 'Zero Task 1 absence'
        WHEN Task1AbsentHours > 0
            THEN 'Positive Task 1 absence'
    END AS AbsenceCategory,

    COUNT(*) AS EmployeeCount,

    SUM(Task1AbsentHours) AS Task1AbsentHours,

    SUM(Task2AbsentHours2025) AS Task2AbsentHours,

    AVG(Task2AbsentHours2025)
        AS AverageTask2AbsentHours,

    MIN(Task2AbsentHours2025)
        AS MinimumTask2AbsentHours,

    MAX(Task2AbsentHours2025)
        AS MaximumTask2AbsentHours

FROM dbo.Employees

WHERE AbsenceValueBasis =
    'Prorated Task 1 absence'

GROUP BY
    CASE
        WHEN Task1AbsentHours = 0
            THEN 'Zero Task 1 absence'
        WHEN Task1AbsentHours > 0
            THEN 'Positive Task 1 absence'
    END

ORDER BY AbsenceCategory;

SELECT
    CASE
        WHEN Task1AbsentHours = 0
            THEN 'Zero Task 1 absence'
        WHEN Task1AbsentHours > 0
            THEN 'Positive Task 1 absence'
    END AS AbsenceCategory,

    COUNT(*) AS EmployeeCount,

    SUM(Task1AbsentHours) AS Task1AbsentHours,

    SUM(Task2AbsentHours2025) AS Task2AbsentHours,

    AVG(Task2AbsentHours2025)
        AS AverageTask2AbsentHours,

    MIN(Task2AbsentHours2025)
        AS MinimumTask2AbsentHours,

    MAX(Task2AbsentHours2025)
        AS MaximumTask2AbsentHours

FROM dbo.Employees

WHERE AbsenceValueBasis =
    'Prorated Task 1 absence'

GROUP BY
    CASE
        WHEN Task1AbsentHours = 0
            THEN 'Zero Task 1 absence'
        WHEN Task1AbsentHours > 0
            THEN 'Positive Task 1 absence'
    END

ORDER BY AbsenceCategory;


-- ============================================================
-- Query 22A: Absence-Related Labour Cost Exposure
--             and Operational Efficiency
-- Database: Mega Supermart
-- Table: dbo.Employees
-- Analysis: Department and Employment Type
-- ============================================================

WITH EmployeeLevel AS
(
    SELECT
        EmployeeID,
        Department,
        EmploymentType,
        AbsenceValueBasis,

        CAST(Task2ScheduledHours2025 AS DECIMAL(19,4))
            AS ScheduledHours,

        CAST(Task2AbsentHours2025 AS DECIMAL(19,4))
            AS AbsentHours,

        CAST(HourlyRateCAD AS DECIMAL(19,4))
            AS HourlyRateCAD,

        CAST(Task2ScheduledHours2025 AS DECIMAL(19,4))
        * CAST(HourlyRateCAD AS DECIMAL(19,4))
            AS ScheduledLabourCostCAD,

        CAST(Task2AbsentHours2025 AS DECIMAL(19,4))
        * CAST(HourlyRateCAD AS DECIMAL(19,4))
            AS AbsenceCostExposureCAD

    FROM dbo.Employees
)

SELECT
    Department,
    EmploymentType,

    COUNT(*) AS EmployeeCount,

    SUM(CASE
        WHEN AbsenceValueBasis = 'Full-year Task 1 absence'
        THEN 1 ELSE 0
    END) AS FullYearEmployees,

    SUM(CASE
        WHEN AbsenceValueBasis = 'Prorated Task 1 absence'
        THEN 1 ELSE 0
    END) AS ProratedEmployees,

    SUM(CASE
        WHEN AbsenceValueBasis =
        'Synthetic estimate for missing Task 1 absence'
        THEN 1 ELSE 0
    END) AS SyntheticEstimateEmployees,

    SUM(ScheduledHours)
        AS TotalScheduledHours,

    SUM(AbsentHours)
        AS TotalAbsentHours,

    SUM(ScheduledHours - AbsentHours)
        AS EffectiveScheduledHours,

    ROUND(
        100.0 * SUM(AbsentHours)
        / NULLIF(SUM(ScheduledHours), 0),
        2
    ) AS WeightedAbsenceRatePct,

    SUM(ScheduledLabourCostCAD)
        AS EstimatedScheduledLabourCostCAD,

    SUM(AbsenceCostExposureCAD)
        AS EstimatedAbsenceCostExposureCAD,

    ROUND(
        SUM(ScheduledLabourCostCAD)
        / NULLIF(
            SUM(ScheduledHours - AbsentHours), 0
        ),
        2
    ) AS EstimatedCostPerEffectiveHourCAD,

    ROUND(
        100.0 * SUM(AbsenceCostExposureCAD)
        / NULLIF(SUM(ScheduledLabourCostCAD), 0),
        2
    ) AS AbsenceCostExposurePct

FROM EmployeeLevel

GROUP BY
    Department,
    EmploymentType

ORDER BY
    Department,
    EmploymentType;

    
-- ============================================================
-- Query 22B: Synthetic Absence Estimate Sensitivity Analysis
-- Compare results including vs excluding synthetic estimates
-- ============================================================

WITH EmployeeLevel AS
(
    SELECT
        EmployeeID,
        Department,
        EmploymentType,
        AbsenceValueBasis,

        CAST(Task2ScheduledHours2025 AS DECIMAL(19,4))
            AS ScheduledHours,

        CAST(Task2AbsentHours2025 AS DECIMAL(19,4))
            AS AbsentHours,

        CAST(HourlyRateCAD AS DECIMAL(19,4))
            AS HourlyRateCAD

    FROM dbo.Employees
),

CostData AS
(
    SELECT
        *,
        ScheduledHours * HourlyRateCAD
            AS ScheduledLabourCostCAD,

        AbsentHours * HourlyRateCAD
            AS AbsenceCostExposureCAD,

        CASE
            WHEN AbsenceValueBasis =
            'Synthetic estimate for missing Task 1 absence'
            THEN 1 ELSE 0
        END AS IsSynthetic

    FROM EmployeeLevel
),

Aggregated AS
(
    SELECT
        CASE
            WHEN GROUPING(Department) = 1
            THEN 'ALL DEPARTMENTS'
            ELSE Department
        END AS Department,

        CASE
            WHEN GROUPING(EmploymentType) = 1
            THEN 'ALL EMPLOYMENT TYPES'
            ELSE EmploymentType
        END AS EmploymentType,

        GROUPING(Department) AS IsTotalRow,

        COUNT(*) AS EmployeeCountIncludingSynthetic,

        SUM(IsSynthetic) AS SyntheticEmployeeCount,

        SUM(ScheduledHours)
            AS ScheduledHoursIncludingSynthetic,

        SUM(AbsentHours)
            AS AbsentHoursIncludingSynthetic,

        SUM(ScheduledLabourCostCAD)
            AS LabourCostIncludingSynthetic,

        SUM(AbsenceCostExposureCAD)
            AS AbsenceExposureIncludingSynthetic,

        SUM(CASE WHEN IsSynthetic = 0
            THEN ScheduledHours ELSE 0 END)
            AS ScheduledHoursExcludingSynthetic,

        SUM(CASE WHEN IsSynthetic = 0
            THEN AbsentHours ELSE 0 END)
            AS AbsentHoursExcludingSynthetic,

        SUM(CASE WHEN IsSynthetic = 0
            THEN ScheduledLabourCostCAD ELSE 0 END)
            AS LabourCostExcludingSynthetic,

        SUM(CASE WHEN IsSynthetic = 0
            THEN AbsenceCostExposureCAD ELSE 0 END)
            AS AbsenceExposureExcludingSynthetic,

        SUM(CASE WHEN IsSynthetic = 0
            THEN 1 ELSE 0 END)
            AS EmployeeCountExcludingSynthetic

    FROM CostData

    GROUP BY GROUPING SETS
    (
        (Department, EmploymentType),
        ()
    )
)

SELECT
    Department,
    EmploymentType,

    EmployeeCountIncludingSynthetic,
    EmployeeCountExcludingSynthetic,
    SyntheticEmployeeCount,

    ROUND(
        100.0 * AbsentHoursIncludingSynthetic
        / NULLIF(ScheduledHoursIncludingSynthetic, 0),
        3
    ) AS AbsenceRateIncludingSyntheticPct,

    ROUND(
        100.0 * AbsentHoursExcludingSynthetic
        / NULLIF(ScheduledHoursExcludingSynthetic, 0),
        3
    ) AS AbsenceRateExcludingSyntheticPct,

    ROUND(
        AbsenceExposureIncludingSynthetic, 2
    ) AS AbsenceExposureIncludingCAD,

    ROUND(
        AbsenceExposureExcludingSynthetic, 2
    ) AS AbsenceExposureExcludingCAD,

    ROUND(
        AbsenceExposureIncludingSynthetic
        - AbsenceExposureExcludingSynthetic, 2
    ) AS SyntheticAbsenceExposureCAD,

    ROUND(
        LabourCostIncludingSynthetic
        / NULLIF(
            ScheduledHoursIncludingSynthetic
            - AbsentHoursIncludingSynthetic, 0
        ), 2
    ) AS CostPerEffectiveHourIncludingCAD,

    ROUND(
        LabourCostExcludingSynthetic
        / NULLIF(
            ScheduledHoursExcludingSynthetic
            - AbsentHoursExcludingSynthetic, 0
        ), 2
    ) AS CostPerEffectiveHourExcludingCAD

FROM Aggregated

ORDER BY
    IsTotalRow DESC,
    Department,
    EmploymentType;

    
-- ============================================================
-- Query 22C: Department-Level Management Prioritisation
-- Database: Mega Supermart
-- Analysis: Absence Rate and Labour Cost Exposure
-- ============================================================

WITH DepartmentMetrics AS
(
    SELECT
        Department,

        COUNT(*) AS EmployeeCount,

        SUM(Task2ScheduledHours2025)
            AS TotalScheduledHours,

        SUM(Task2AbsentHours2025)
            AS TotalAbsentHours,

        SUM(
            Task2ScheduledHours2025
            * HourlyRateCAD
        ) AS EstimatedScheduledLabourCostCAD,

        SUM(
            Task2AbsentHours2025
            * HourlyRateCAD
        ) AS EstimatedAbsenceCostExposureCAD

    FROM dbo.Employees

    GROUP BY Department
),

CalculatedMetrics AS
(
    SELECT
        *,

        100.0 * TotalAbsentHours
        / NULLIF(TotalScheduledHours, 0)
            AS WeightedAbsenceRatePct,

        100.0 * EstimatedAbsenceCostExposureCAD
        / NULLIF(
            SUM(EstimatedAbsenceCostExposureCAD) OVER (),
            0
        ) AS ShareOfTotalAbsenceExposurePct,

        100.0 * TotalScheduledHours
        / NULLIF(
            SUM(TotalScheduledHours) OVER (),
            0
        ) AS ShareOfScheduledHoursPct

    FROM DepartmentMetrics
),

RankedMetrics AS
(
    SELECT
        *,

        RANK() OVER (
            ORDER BY WeightedAbsenceRatePct DESC
        ) AS AbsenceRateRank,

        RANK() OVER (
            ORDER BY EstimatedAbsenceCostExposureCAD DESC
        ) AS AbsenceCostExposureRank

    FROM CalculatedMetrics
)

SELECT
    Department,

    EmployeeCount,

    ROUND(TotalScheduledHours, 2)
        AS TotalScheduledHours,

    ROUND(TotalAbsentHours, 2)
        AS TotalAbsentHours,

    ROUND(WeightedAbsenceRatePct, 2)
        AS WeightedAbsenceRatePct,

    ROUND(EstimatedScheduledLabourCostCAD, 2)
        AS EstimatedScheduledLabourCostCAD,

    ROUND(EstimatedAbsenceCostExposureCAD, 2)
        AS EstimatedAbsenceCostExposureCAD,

    ROUND(ShareOfTotalAbsenceExposurePct, 2)
        AS ShareOfTotalAbsenceExposurePct,

    ROUND(ShareOfScheduledHoursPct, 2)
        AS ShareOfScheduledHoursPct,

    AbsenceRateRank,

    AbsenceCostExposureRank,

    CASE
        WHEN AbsenceRateRank <= 2
             AND AbsenceCostExposureRank <= 3
            THEN 'Priority 1 - High absence and high exposure'

        WHEN AbsenceRateRank <= 2
            THEN 'Priority 2 - High absence rate'

        WHEN AbsenceCostExposureRank <= 3
            THEN 'Priority 2 - High financial exposure'

        ELSE 'Priority 3 - Routine monitoring'
    END AS ManagementPriority

FROM RankedMetrics

ORDER BY
    AbsenceRateRank,
    AbsenceCostExposureRank;

    
-- ============================================================
-- Query 22D: Store-Level Absence Cost Exposure
-- and Operational Risk
-- Database: Mega Supermart
-- Table: dbo.Employees
-- ============================================================

WITH StoreMetrics AS
(
    SELECT
        StoreID,

        COUNT(*) AS EmployeeCount,

        SUM(
            CAST(Task2ScheduledHours2025 AS DECIMAL(19,4))
        ) AS TotalScheduledHours,

        SUM(
            CAST(Task2AbsentHours2025 AS DECIMAL(19,4))
        ) AS TotalAbsentHours,

        SUM(
            CAST(Task2ScheduledHours2025 AS DECIMAL(19,4))
            * CAST(HourlyRateCAD AS DECIMAL(19,4))
        ) AS EstimatedScheduledLabourCostCAD,

        SUM(
            CAST(Task2AbsentHours2025 AS DECIMAL(19,4))
            * CAST(HourlyRateCAD AS DECIMAL(19,4))
        ) AS EstimatedAbsenceCostExposureCAD

    FROM dbo.Employees

    GROUP BY StoreID
),

CalculatedMetrics AS
(
    SELECT
        *,

        100.0 * TotalAbsentHours
        / NULLIF(TotalScheduledHours, 0)
            AS WeightedAbsenceRatePct,

        100.0 * EstimatedAbsenceCostExposureCAD
        / NULLIF(
            SUM(EstimatedAbsenceCostExposureCAD) OVER (),
            0
        ) AS ShareOfTotalAbsenceExposurePct,

        100.0 * TotalScheduledHours
        / NULLIF(
            SUM(TotalScheduledHours) OVER (),
            0
        ) AS ShareOfScheduledHoursPct,

        100.0 * SUM(TotalAbsentHours) OVER ()
        / NULLIF(
            SUM(TotalScheduledHours) OVER (),
            0
        ) AS OverallWeightedAbsenceRatePct

    FROM StoreMetrics
),

RankedMetrics AS
(
    SELECT
        *,

        ShareOfTotalAbsenceExposurePct
        / NULLIF(ShareOfScheduledHoursPct, 0)
            AS AbsenceExposureIndex,

        RANK() OVER (
            ORDER BY WeightedAbsenceRatePct DESC
        ) AS AbsenceRateRank,

        RANK() OVER (
            ORDER BY EstimatedAbsenceCostExposureCAD DESC
        ) AS AbsenceCostExposureRank

    FROM CalculatedMetrics
)

SELECT
    StoreID,

    EmployeeCount,

    ROUND(TotalScheduledHours, 2)
        AS TotalScheduledHours,

    ROUND(TotalAbsentHours, 2)
        AS TotalAbsentHours,

    ROUND(WeightedAbsenceRatePct, 2)
        AS WeightedAbsenceRatePct,

    ROUND(OverallWeightedAbsenceRatePct, 2)
        AS OverallWeightedAbsenceRatePct,

    ROUND(EstimatedScheduledLabourCostCAD, 2)
        AS EstimatedScheduledLabourCostCAD,

    ROUND(EstimatedAbsenceCostExposureCAD, 2)
        AS EstimatedAbsenceCostExposureCAD,

    ROUND(ShareOfTotalAbsenceExposurePct, 2)
        AS ShareOfTotalAbsenceExposurePct,

    ROUND(ShareOfScheduledHoursPct, 2)
        AS ShareOfScheduledHoursPct,

    ROUND(AbsenceExposureIndex, 3)
        AS AbsenceExposureIndex,

    AbsenceRateRank,

    AbsenceCostExposureRank,

    CASE
        WHEN WeightedAbsenceRatePct
             > OverallWeightedAbsenceRatePct
         AND AbsenceExposureIndex > 1
            THEN 'Priority 1 - High absence and disproportionate exposure'

        WHEN WeightedAbsenceRatePct
             > OverallWeightedAbsenceRatePct
            THEN 'Priority 2 - Above-average absence rate'

        WHEN AbsenceExposureIndex > 1
            THEN 'Priority 2 - Disproportionate financial exposure'

        ELSE 'Priority 3 - Routine monitoring'
    END AS ManagementPriority

FROM RankedMetrics

ORDER BY
    CASE
        WHEN WeightedAbsenceRatePct
             > OverallWeightedAbsenceRatePct
         AND AbsenceExposureIndex > 1
            THEN 1
        WHEN WeightedAbsenceRatePct
             > OverallWeightedAbsenceRatePct
            THEN 2
        WHEN AbsenceExposureIndex > 1
            THEN 3
        ELSE 4
    END,

    EstimatedAbsenceCostExposureCAD DESC;

    
/* ============================================================
   Query 22E
   Store x Department x Employment Type Absence Analysis

   Business question:
   Within the five priority stores, which departments and
   employment types contribute most to elevated absence rates
   and estimated absence-cost exposure?

   Scope:
   ST08, ST06, ST10, ST09, ST11

   Method:
   - Use Task 2 scheduled and absent hours.
   - Estimate scheduled labour cost using hourly rates.
   - Estimate absence cost exposure using absent hours
     multiplied by hourly rates.
   - Calculate weighted absence rates.
   - Calculate each segment's share of its store's
     estimated absence-cost exposure.
   ============================================================ */

WITH PriorityStores AS (
    SELECT StoreID
    FROM (VALUES
        ('ST08'),
        ('ST06'),
        ('ST10'),
        ('ST09'),
        ('ST11')
    ) AS S(StoreID)
),

SegmentAnalysis AS (
    SELECT
        E.StoreID,
        E.Department,
        E.EmploymentType,

        COUNT(*) AS EmployeeCount,

        SUM(CAST(E.Task2ScheduledHours2025 AS decimal(18,2)))
            AS TotalScheduledHours,

        SUM(CAST(E.Task2AbsentHours2025 AS decimal(18,2)))
            AS TotalAbsentHours,

        SUM(
            CAST(E.Task2ScheduledHours2025 AS decimal(18,2))
            * CAST(E.HourlyRateCAD AS decimal(18,4))
        ) AS EstimatedScheduledLabourCostCAD,

        SUM(
            CAST(E.Task2AbsentHours2025 AS decimal(18,2))
            * CAST(E.HourlyRateCAD AS decimal(18,4))
        ) AS EstimatedAbsenceCostExposureCAD

    FROM dbo.Employees AS E

    INNER JOIN PriorityStores AS P
        ON E.StoreID = P.StoreID

    WHERE
        E.Task2ScheduledHours2025 IS NOT NULL
        AND E.Task2AbsentHours2025 IS NOT NULL
        AND E.HourlyRateCAD IS NOT NULL
        AND E.Task2ScheduledHours2025 > 0

    GROUP BY
        E.StoreID,
        E.Department,
        E.EmploymentType
),

StoreTotals AS (
    SELECT
        StoreID,

        SUM(EmployeeCount) AS StoreEmployeeCount,

        SUM(TotalScheduledHours) AS StoreScheduledHours,

        SUM(TotalAbsentHours) AS StoreAbsentHours,

        SUM(EstimatedScheduledLabourCostCAD)
            AS StoreScheduledLabourCostCAD,

        SUM(EstimatedAbsenceCostExposureCAD)
            AS StoreAbsenceCostExposureCAD

    FROM SegmentAnalysis

    GROUP BY StoreID
),

RankedSegments AS (
    SELECT
        A.*,

        T.StoreEmployeeCount,
        T.StoreScheduledHours,
        T.StoreAbsentHours,
        T.StoreScheduledLabourCostCAD,
        T.StoreAbsenceCostExposureCAD,

        100.0 * A.TotalAbsentHours
            / NULLIF(A.TotalScheduledHours, 0)
            AS WeightedAbsenceRatePct,

        100.0 * A.EstimatedAbsenceCostExposureCAD
            / NULLIF(T.StoreAbsenceCostExposureCAD, 0)
            AS StoreAbsenceExposureSharePct,

        100.0 * A.TotalScheduledHours
            / NULLIF(T.StoreScheduledHours, 0)
            AS StoreScheduledHoursSharePct,

        100.0 * T.StoreAbsentHours
            / NULLIF(T.StoreScheduledHours, 0)
            AS StoreWeightedAbsenceRatePct,

        RANK() OVER (
            PARTITION BY A.StoreID
            ORDER BY
                100.0 * A.TotalAbsentHours
                / NULLIF(A.TotalScheduledHours, 0) DESC
        ) AS AbsenceRateRankWithinStore,

        RANK() OVER (
            PARTITION BY A.StoreID
            ORDER BY
                A.EstimatedAbsenceCostExposureCAD DESC
        ) AS ExposureRankWithinStore

    FROM SegmentAnalysis AS A

    INNER JOIN StoreTotals AS T
        ON A.StoreID = T.StoreID
)

SELECT
    StoreID,
    Department,
    EmploymentType,

    EmployeeCount,
    TotalScheduledHours,
    TotalAbsentHours,

    CAST(WeightedAbsenceRatePct AS decimal(10,3))
        AS WeightedAbsenceRatePct,

    CAST(StoreWeightedAbsenceRatePct AS decimal(10,3))
        AS StoreWeightedAbsenceRatePct,

    CAST(
        EstimatedScheduledLabourCostCAD
        AS decimal(18,2)
    ) AS EstimatedScheduledLabourCostCAD,

    CAST(
        EstimatedAbsenceCostExposureCAD
        AS decimal(18,2)
    ) AS EstimatedAbsenceCostExposureCAD,

    CAST(
        StoreAbsenceExposureSharePct
        AS decimal(10,2)
    ) AS StoreAbsenceExposureSharePct,

    CAST(
        StoreScheduledHoursSharePct
        AS decimal(10,2)
    ) AS StoreScheduledHoursSharePct,

    AbsenceRateRankWithinStore,
    ExposureRankWithinStore,

    CASE
        WHEN WeightedAbsenceRatePct >
             StoreWeightedAbsenceRatePct
         AND StoreAbsenceExposureSharePct >
             StoreScheduledHoursSharePct
            THEN 'Elevated Rate and Exposure'

        WHEN WeightedAbsenceRatePct >
             StoreWeightedAbsenceRatePct
            THEN 'Elevated Absence Rate'

        WHEN StoreAbsenceExposureSharePct >
             StoreScheduledHoursSharePct
            THEN 'Disproportionate Cost Exposure'

        ELSE 'Routine Monitoring'
    END AS SegmentManagementSignal

FROM RankedSegments

ORDER BY
    StoreID,
    ExposureRankWithinStore,
    AbsenceRateRankWithinStore,
    Department,
    EmploymentType;



