
-- =====================================================
-- QUERY 13: Sales Quantity and Financial Validation
-- =====================================================

SELECT
    SUM(CASE
        WHEN Quantity <= 0 THEN 1
        ELSE 0
    END) AS InvalidQuantities,

    SUM(CASE
        WHEN UnitPriceCAD < 0 THEN 1
        ELSE 0
    END) AS NegativeUnitPrices,

    SUM(CASE
        WHEN UnitCostAtSaleCAD < 0 THEN 1
        ELSE 0
    END) AS NegativeUnitCosts,

    SUM(CASE
        WHEN DiscountAmountCAD < 0 THEN 1
        ELSE 0
    END) AS NegativeDiscounts,

    SUM(CASE
        WHEN DiscountAmountCAD > Quantity * UnitPriceCAD
        THEN 1 ELSE 0
    END) AS ExcessiveDiscounts

FROM dbo.SalesLineItems_Fixed;
