
-- =====================================================
-- TASK 2 | QUERY 19
-- Store-Level Profitability
-- Step 1: Verify table structures and relationships
-- =====================================================

-- Check relevant table columns
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME IN
      ('SalesTransactions', 'Stores', 'SalesLineItems_Fixed')
ORDER BY
    TABLE_NAME,
    ORDINAL_POSITION;


-- Check existing foreign key relationships
SELECT
    OBJECT_NAME(fkc.parent_object_id) AS ParentTable,
    COL_NAME(
        fkc.parent_object_id,
        fkc.parent_column_id
    ) AS ParentColumn,
    OBJECT_NAME(fkc.referenced_object_id) AS ReferencedTable,
    COL_NAME(
        fkc.referenced_object_id,
        fkc.referenced_column_id
    ) AS ReferencedColumn
FROM sys.foreign_key_columns fkc
WHERE OBJECT_NAME(fkc.parent_object_id)
      IN ('SalesTransactions', 'SalesLineItems_Fixed')
ORDER BY ParentTable, ParentColumn;


-- QUERY 19 | STEP 2
-- Identify transaction and store relationship tables

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND (
      COLUMN_NAME LIKE '%Transaction%'
      OR COLUMN_NAME LIKE '%Store%'
  )
ORDER BY
    TABLE_NAME,
    ORDINAL_POSITION;

    
-- QUERY 19 | STEP 3
-- List all database tables

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_SCHEMA, TABLE_NAME;


-- QUERY 19 | STEP 4
-- Inspect employee table structure

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'Employees'
ORDER BY ORDINAL_POSITION;


-- QUERY 19 | STEP 5
-- Inspect product table structure

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'Products'
ORDER BY ORDINAL_POSITION;



