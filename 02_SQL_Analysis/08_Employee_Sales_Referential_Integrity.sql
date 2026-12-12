
-- =====================================================
-- DIAGNOSTIC: Identify Available Database Tables
-- =====================================================

-- Check current database
SELECT DB_NAME() AS CurrentDatabase;

-- List all available tables
SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_SCHEMA, TABLE_NAME;

-- =====================================================
-- QUERY 08A: Check Sales Table Columns
-- =====================================================

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'SalesLineItems_Fixed'
ORDER BY ORDINAL_POSITION;

-- =====================================================
-- QUERY 08B: Inspect Stores Table Structure
-- =====================================================

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Stores'
ORDER BY ORDINAL_POSITION;

-- =====================================================
-- QUERY 08C: Search Database for Transaction Relationships
-- =====================================================

SELECT
    TABLE_SCHEMA,
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE
    COLUMN_NAME IN (
        'EmployeeID',
        'TransactionID',
        'StoreID'
    )
ORDER BY
    TABLE_NAME,
    COLUMN_NAME;
    
-- =====================================================
-- QUERY 08D: Employee and Store Referential Integrity
-- =====================================================

SELECT
    COUNT(*) AS TotalEmployeeRecords,

    COUNT(DISTINCT e.StoreID) AS UniqueEmployeeStores,

    COUNT(DISTINCT s.StoreID) AS MatchedStoreIDs,

    COUNT(DISTINCT CASE
        WHEN s.StoreID IS NULL THEN e.StoreID
    END) AS UnmatchedStoreIDs,

    SUM(CASE
        WHEN s.StoreID IS NULL THEN 1
        ELSE 0
    END) AS EmployeesWithInvalidStores

FROM dbo.Employees AS e

LEFT JOIN dbo.Stores AS s
    ON e.StoreID = s.StoreID;
    

