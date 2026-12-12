
SELECT
    DB_NAME() AS CurrentDatabase;
    
-- Verify tables in Mega_Supermart_Task2

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;


SELECT
    DB_NAME() AS CurrentDatabase,
    OBJECT_ID('dbo.Employees') AS EmployeesObjectID,
    OBJECT_ID('dbo.Products') AS ProductsObjectID,
    OBJECT_ID('dbo.SalesLineItems_Fixed') AS SalesObjectID,
    OBJECT_ID('dbo.Stores') AS StoresObjectID;



