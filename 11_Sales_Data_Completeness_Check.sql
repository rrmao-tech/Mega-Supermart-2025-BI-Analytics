
-- =====================================================
-- QUERY 11: Sales Data Completeness Check
-- =====================================================

SELECT
    COUNT(*) AS TotalRows,

    COUNT(SalesLineID) AS NonNullSalesLineIDs,

    COUNT(TransactionID) AS NonNullTransactionIDs,

    COUNT(ProductID) AS NonNullProductIDs,

    COUNT(Quantity) AS NonNullQuantities,

    COUNT(UnitPriceCAD) AS NonNullUnitPrices,

    COUNT(UnitCostAtSaleCAD) AS NonNullUnitCosts,

    SUM(CASE
        WHEN SalesLineID IS NULL
         AND TransactionID IS NULL
         AND ProductID IS NULL
         AND Quantity IS NULL
        THEN 1 ELSE 0
    END) AS CompletelyBlankKeyRows

FROM dbo.SalesLineItems_Fixed;
