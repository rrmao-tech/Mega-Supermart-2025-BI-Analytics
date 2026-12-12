
-- =====================================================
-- QUERY 17A: Discount Data Quality Validation
-- =====================================================

SELECT
    COUNT(*) AS TotalSalesLines,

    SUM(CASE
        WHEN Quantity * UnitPriceCAD <= 0 THEN 1
        ELSE 0
    END) AS NonPositiveGrossSalesLines,

    SUM(CASE
        WHEN DiscountAmountCAD < 0 THEN 1
        ELSE 0
    END) AS NegativeDiscountLines,

    SUM(CASE
        WHEN DiscountAmountCAD >
             Quantity * UnitPriceCAD THEN 1
        ELSE 0
    END) AS DiscountExceedsGrossSalesLines,

    MIN(DiscountAmountCAD) AS MinDiscountCAD,
    MAX(DiscountAmountCAD) AS MaxDiscountCAD,

    MIN(
        DiscountAmountCAD /
        NULLIF(Quantity * UnitPriceCAD, 0)
    ) AS MinDiscountRate,

    MAX(
        DiscountAmountCAD /
        NULLIF(Quantity * UnitPriceCAD, 0)
    ) AS MaxDiscountRate

FROM dbo.SalesLineItems_Fixed;


-- =====================================================
-- QUERY 17B: Discount Effectiveness Analysis
-- =====================================================

WITH SalesWithDiscountRate AS
(
    SELECT
        SalesLineID,
        TransactionID,
        Quantity,

        Quantity * UnitPriceCAD
            AS GrossSalesCAD,

        DiscountAmountCAD,

        Quantity * UnitPriceCAD
            - DiscountAmountCAD
            AS NetRevenueCAD,

        Quantity * UnitCostAtSaleCAD
            AS COGSCAD,

        DiscountAmountCAD /
            NULLIF(Quantity * UnitPriceCAD, 0)
            AS DiscountRate

    FROM dbo.SalesLineItems_Fixed
),

SalesWithDiscountBand AS
(
    SELECT
        *,

        CASE
            WHEN DiscountRate = 0
                THEN '1. No Discount (0%)'

            WHEN DiscountRate <= 0.05
                THEN '2. Low Discount (0%-5%)'

            WHEN DiscountRate <= 0.10
                THEN '3. Moderate Discount (5%-10%)'

            WHEN DiscountRate <= 0.15
                THEN '4. High Discount (10%-15%)'

            ELSE '5. Above 15%'
        END AS DiscountBand

    FROM SalesWithDiscountRate
)

SELECT
    DiscountBand,

    COUNT(*) AS TotalSalesLines,

    COUNT(DISTINCT TransactionID)
        AS UniqueTransactions,

    SUM(Quantity) AS TotalUnitsSold,

    ROUND(SUM(GrossSalesCAD), 2)
        AS GrossSalesCAD,

    ROUND(SUM(DiscountAmountCAD), 2)
        AS TotalDiscountsCAD,

    ROUND(SUM(NetRevenueCAD), 2)
        AS NetRevenueCAD,

    ROUND(SUM(COGSCAD), 2)
        AS COGSCAD,

    ROUND(
        SUM(NetRevenueCAD) - SUM(COGSCAD), 2
    ) AS GrossProfitCAD,

    ROUND(
        100.0 * SUM(DiscountAmountCAD) /
        NULLIF(SUM(GrossSalesCAD), 0), 2
    ) AS WeightedDiscountRatePct,

    ROUND(
        100.0 *
        (SUM(NetRevenueCAD) - SUM(COGSCAD)) /
        NULLIF(SUM(NetRevenueCAD), 0), 2
    ) AS GrossMarginPct

FROM SalesWithDiscountBand

GROUP BY DiscountBand

ORDER BY DiscountBand;
