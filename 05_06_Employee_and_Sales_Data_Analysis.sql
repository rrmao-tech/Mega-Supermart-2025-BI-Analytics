SELECT DB_NAME() AS CurrentDatabase;
SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME = 'SalesLineItems_Staging';
SELECT DB_NAME() AS CurrentDatabase;
SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME LIKE '%SalesLineItems%';
SELECT COUNT(*) AS TotalRows
FROM dbo.SalesLineItems_Fixed;
SELECT Quantity, COUNT(*)
FROM dbo.SalesLineItems_Fixed
GROUP BY Quantity
ORDER BY Quantity;
SELECT
    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS NullQuantity,
    SUM(CASE WHEN UnitCostAtSaleCAD IS NULL THEN 1 ELSE 0 END) AS NullUnitCost
FROM dbo.SalesLineItems_Fixed;

USE Mega_Supermart_Task2;

SELECT
    TABLE_NAME,
    TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES
ORDER BY TABLE_NAME;
SELECT
    t.name AS TableName,
    SUM(p.rows) AS TotalRows
FROM sys.tables t
JOIN sys.partitions p
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY t.name
ORDER BY t.name;
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    NUMERIC_PRECISION,
    NUMERIC_SCALE
FROM INFORMATION_SCHEMA.COLUMNS
ORDER BY TABLE_NAME, ORDINAL_POSITION;
SELECT
    MIN(Quantity) AS MinimumQuantity,
    MAX(Quantity) AS MaximumQuantity,
    COUNT(*) AS TotalRecords
FROM dbo.SalesLineItems_Fixed;
SELECT TOP 10 *
FROM dbo.SalesLineItems_Fixed;
SELECT
    COUNT(*) AS TotalSalesLines,
    COUNT(DISTINCT TransactionID) AS DistinctTransactions,
    COUNT(DISTINCT ProductID) AS DistinctProducts,
    COUNT(DISTINCT SalesLineID) AS DistinctSalesLineIDs,
    SUM(CASE WHEN OriginalSalesLineID IS NOT NULL THEN 1 ELSE 0 END) AS ReturnReferenceRecords,
    SUM(CASE WHEN Quantity < 0 THEN 1 ELSE 0 END) AS NegativeQuantityRecords,
    SUM(CASE WHEN Quantity = 0 THEN 1 ELSE 0 END) AS ZeroQuantityRecords
FROM dbo.SalesLineItems_Fixed;
SELECT
    COUNT(DISTINCT s.ProductID) AS SalesProductIDs,
    COUNT(DISTINCT p.ProductID) AS MatchedProductIDs,
    COUNT(DISTINCT CASE
        WHEN p.ProductID IS NULL THEN s.ProductID
    END) AS UnmatchedProductIDs
FROM dbo.SalesLineItems_Fixed s
LEFT JOIN dbo.Products p
    ON s.ProductID = p.ProductID;
    SELECT DISTINCT
    s.ProductID
FROM dbo.SalesLineItems_Fixed s
LEFT JOIN dbo.Products p
    ON s.ProductID = p.ProductID
WHERE p.ProductID IS NULL;
SELECT
    ProductID,
    COUNT(*) AS AffectedSalesLines,
    COUNT(DISTINCT TransactionID) AS AffectedTransactions,
    SUM(Quantity) AS TotalQuantity,
    SUM(Quantity * UnitPriceCAD - DiscountAmountCAD) AS AffectedNetSales,
    SUM(Quantity * UnitCostAtSaleCAD) AS AffectedCOGS
FROM dbo.SalesLineItems_Fixed
WHERE ProductID = 'PR9999'
GROUP BY ProductID;
SELECT
    COUNT(*) AS TotalEmployees,
    SUM(Task2ScheduledHours2025) AS TotalScheduledHours,
    SUM(Task2AbsentHours2025) AS TotalAbsentHours,
    SUM(CASE WHEN HourlyRateCAD IS NULL THEN 1 ELSE 0 END) AS MissingHourlyRates
FROM dbo.Employees;
SELECT
    SUM(CASE WHEN Task2ScheduledHours2025 IS NULL THEN 1 ELSE 0 END) AS MissingScheduledHours,
    SUM(CASE WHEN Task2AbsentHours2025 IS NULL THEN 1 ELSE 0 END) AS MissingAbsentHours,
    SUM(CASE WHEN Task2ScheduledHours2025 < 0 THEN 1 ELSE 0 END) AS NegativeScheduledHours,
    SUM(CASE WHEN Task2AbsentHours2025 < 0 THEN 1 ELSE 0 END) AS NegativeAbsentHours,
    SUM(CASE WHEN Task2AbsentHours2025 > Task2ScheduledHours2025 THEN 1 ELSE 0 END) AS AbsenceExceedsScheduled,
    SUM(CASE WHEN HourlyRateCAD <= 0 THEN 1 ELSE 0 END) AS InvalidHourlyRates,
    SUM(CASE WHEN HireDate IS NULL THEN 1 ELSE 0 END) AS MissingHireDates
FROM dbo.Employees;
