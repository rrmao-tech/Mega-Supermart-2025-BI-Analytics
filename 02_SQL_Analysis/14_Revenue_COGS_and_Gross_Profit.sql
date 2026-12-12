-- =====================================================
-- QUERY 14: Revenue, COGS and Gross Profit Analysis
-- =====================================================

SELECT
    COUNT(*) AS TotalSalesLines,

    SUM(Quantity * UnitPriceCAD)
        AS TotalGrossSalesCAD,

    SUM(DiscountAmountCAD)
        AS TotalDiscountsCAD,

    SUM(
        Quantity * UnitPriceCAD
        - DiscountAmountCAD
    ) AS TotalNetRevenueCAD,

    SUM(
        Quantity * UnitCostAtSaleCAD
    ) AS TotalCOGSCAD,

    SUM(
        Quantity * UnitPriceCAD
        - DiscountAmountCAD
        - Quantity * UnitCostAtSaleCAD
    ) AS TotalGrossProfitCAD,

    CAST(
        100.0 *
        SUM(
            Quantity * UnitPriceCAD
            - DiscountAmountCAD
            - Quantity * UnitCostAtSaleCAD
        )
        /
        NULLIF(
            SUM(
                Quantity * UnitPriceCAD
                - DiscountAmountCAD
            ), 0
        )
        AS DECIMAL(10,2)
    ) AS GrossMarginPercentage

FROM dbo.SalesLineItems_Fixed;
