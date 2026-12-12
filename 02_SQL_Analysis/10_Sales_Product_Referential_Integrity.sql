
-- =====================================================
-- QUERY 10: Sales and Product Referential Integrity
-- =====================================================

SELECT
    COUNT(*) AS TotalSalesLines,

    COUNT(DISTINCT s.ProductID) AS UniqueSalesProducts,

    COUNT(DISTINCT p.ProductID) AS MatchedProductIDs,

    COUNT(DISTINCT CASE
        WHEN p.ProductID IS NULL THEN s.ProductID
    END) AS UnmatchedProductIDs,

    SUM(CASE
        WHEN p.ProductID IS NULL THEN 1
        ELSE 0
    END) AS SalesLinesWithoutMatchingProducts

FROM dbo.SalesLineItems_Fixed AS s

LEFT JOIN dbo.Products AS p
    ON s.ProductID = p.ProductID;
