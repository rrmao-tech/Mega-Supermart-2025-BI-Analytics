
-- =====================================================
-- TASK 2 | QUERY 20
-- Transaction Value Distribution & Revenue Concentration
-- =====================================================

WITH TransactionSummary AS
(
    SELECT
        TransactionID,

        SUM(
            CAST(
                Quantity * UnitPriceCAD
                - DiscountAmountCAD
                AS DECIMAL(18,2)
            )
        ) AS NetRevenueCAD

    FROM dbo.SalesLineItems_Fixed

    GROUP BY TransactionID
),

TransactionBands AS
(
    SELECT
        TransactionID,
        NetRevenueCAD,

        CASE
            WHEN NetRevenueCAD < 100
                THEN '1. Under CAD 100'
            WHEN NetRevenueCAD < 250
                THEN '2. CAD 100 - 249.99'
            WHEN NetRevenueCAD < 500
                THEN '3. CAD 250 - 499.99'
            WHEN NetRevenueCAD < 1000
                THEN '4. CAD 500 - 999.99'
            ELSE '5. CAD 1,000 and above'
        END AS TransactionValueBand,

        CASE
            WHEN NetRevenueCAD < 100 THEN 1
            WHEN NetRevenueCAD < 250 THEN 2
            WHEN NetRevenueCAD < 500 THEN 3
            WHEN NetRevenueCAD < 1000 THEN 4
            ELSE 5
        END AS BandSort

    FROM TransactionSummary
),

BandSummary AS
(
    SELECT
        TransactionValueBand,
        BandSort,
        COUNT(*) AS TotalTransactions,
        SUM(NetRevenueCAD) AS NetRevenueCAD,
        AVG(NetRevenueCAD) AS AverageTransactionValueCAD

    FROM TransactionBands

    GROUP BY
        TransactionValueBand,
        BandSort
)

SELECT
    TransactionValueBand,

    TotalTransactions,

    CAST(
        TotalTransactions * 100.0
        / SUM(TotalTransactions) OVER ()
        AS DECIMAL(10,2)
    ) AS TransactionSharePct,

    CAST(
        NetRevenueCAD
        AS DECIMAL(18,2)
    ) AS NetRevenueCAD,

    CAST(
        NetRevenueCAD * 100.0
        / SUM(NetRevenueCAD) OVER ()
        AS DECIMAL(10,2)
    ) AS RevenueContributionPct,

    CAST(
        AverageTransactionValueCAD
        AS DECIMAL(18,2)
    ) AS AverageTransactionValueCAD

FROM BandSummary

ORDER BY BandSort;
