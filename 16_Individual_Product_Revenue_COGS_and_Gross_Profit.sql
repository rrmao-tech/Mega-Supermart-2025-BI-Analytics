-- =====================================================
-- QUERY 16: Individual Product Profitability Analysis
-- =====================================================

SELECT
    S.ProductID,

    COALESCE(
        P.ProductName,
        'Unmatched Product'
    ) AS ProductName,

    COALESCE(
        UPPER(LTRIM(RTRIM(P.Category))),
        'UNMATCHED / MISSING PRODUCT'
    ) AS ProductCategory,

    COUNT(*) AS TotalSalesLines,

    SUM(S.Quantity) AS TotalUnitsSold,

    CAST(
        SUM(S.Quantity * S.UnitPriceCAD)
        AS DECIMAL(18,2)
    ) AS GrossSalesCAD,

    CAST(
        SUM(S.DiscountAmountCAD)
        AS DECIMAL(18,2)
    ) AS DiscountsCAD,

    CAST(
        SUM(
            S.Quantity * S.UnitPriceCAD
            - S.DiscountAmountCAD
        )
        AS DECIMAL(18,2)
    ) AS NetRevenueCAD,

    CAST(
        SUM(
            S.Quantity * S.UnitCostAtSaleCAD
        )
        AS DECIMAL(18,2)
    ) AS COGSCAD,

    CAST(
        SUM(
            S.Quantity * S.UnitPriceCAD
            - S.DiscountAmountCAD
            - S.Quantity * S.UnitCostAtSaleCAD
        )
        AS DECIMAL(18,2)
    ) AS GrossProfitCAD,

    CAST(
        100.0 *
        SUM(
            S.Quantity * S.UnitPriceCAD
            - S.DiscountAmountCAD
            - S.Quantity * S.UnitCostAtSaleCAD
        )
        /
        NULLIF(
            SUM(
                S.Quantity * S.UnitPriceCAD
                - S.DiscountAmountCAD
            ), 0
        )
        AS DECIMAL(10,2)
    ) AS GrossMarginPercentage

FROM dbo.SalesLineItems_Fixed S

LEFT JOIN dbo.Products P
    ON S.ProductID = P.ProductID

GROUP BY
    S.ProductID,
    P.ProductName,
    UPPER(LTRIM(RTRIM(P.Category)))

ORDER BY
    GrossProfitCAD DESC;
