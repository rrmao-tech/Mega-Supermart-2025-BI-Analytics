
-- =====================================================
-- TASK 2 | QUERY 18
-- Transaction-Level Sales Performance
-- =====================================================

WITH TransactionSummary AS
(
    SELECT
        TransactionID,

        SUM(Quantity) AS TotalUnits,

        SUM(
            Quantity * UnitPriceCAD
            - DiscountAmountCAD
        ) AS NetRevenueCAD,

        SUM(
            Quantity * UnitCostAtSaleCAD
        ) AS COGSCAD,

        SUM(
            Quantity * UnitPriceCAD
            - DiscountAmountCAD
            - Quantity * UnitCostAtSaleCAD
        ) AS GrossProfitCAD

    FROM dbo.SalesLineItems_Fixed

    GROUP BY TransactionID
)

SELECT
    COUNT(*) AS TotalTransactions,

    SUM(TotalUnits) AS TotalUnitsSold,

    CAST(
        AVG(CAST(NetRevenueCAD AS DECIMAL(18,2)))
        AS DECIMAL(18,2)
    ) AS AverageTransactionRevenueCAD,

    CAST(
        AVG(CAST(GrossProfitCAD AS DECIMAL(18,2)))
        AS DECIMAL(18,2)
    ) AS AverageTransactionGrossProfitCAD,

    CAST(
        AVG(CAST(TotalUnits AS DECIMAL(18,2)))
        AS DECIMAL(18,2)
    ) AS AverageUnitsPerTransaction,

    CAST(
        SUM(GrossProfitCAD) /
        NULLIF(SUM(NetRevenueCAD), 0) * 100
        AS DECIMAL(10,2)
    ) AS OverallGrossMarginPct

FROM TransactionSummary;
