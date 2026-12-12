SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'SalesLineItems_Fixed'
ORDER BY ORDINAL_POSITION;

SELECT
    TABLE_SCHEMA,
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE COLUMN_NAME IN (
    'TransactionID',
    'StoreID',
    'EmployeeID'
)
ORDER BY
    TABLE_NAME,
    COLUMN_NAME;

    SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

SELECT TOP 10 *
FROM dbo.Products;

-- =====================================================
-- QUERY 15: Revenue, COGS and Gross Profit by Product Category
-- =====================================================

SELECT
    COALESCE(
        P.Category,
        'Unmatched / Missing Product'
    ) AS ProductCategory,

    COUNT(*) AS TotalSalesLines,

    COUNT(DISTINCT S.ProductID)
        AS UniqueProducts,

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
    COALESCE(
        P.Category,
        'Unmatched / Missing Product'
    )

ORDER BY
    SUM(
        S.Quantity * S.UnitPriceCAD
        - S.DiscountAmountCAD
        - S.Quantity * S.UnitCostAtSaleCAD
    ) DESC;
