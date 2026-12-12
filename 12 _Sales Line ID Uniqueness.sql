
-- =====================================================
-- QUERY 12: Sales Line ID Uniqueness Check
-- =====================================================

SELECT
    COUNT(*) AS TotalSalesLines,

    COUNT(DISTINCT SalesLineID) AS UniqueSalesLineIDs,

    COUNT(*) - COUNT(DISTINCT SalesLineID)
        AS DuplicateSalesLineIDs

FROM dbo.SalesLineItems_Fixed;
