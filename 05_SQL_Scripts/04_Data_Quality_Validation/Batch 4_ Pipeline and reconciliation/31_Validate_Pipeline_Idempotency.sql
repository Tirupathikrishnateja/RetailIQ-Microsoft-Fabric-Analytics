SELECT
    COUNT(*) AS Total_Rows,

    COUNT(DISTINCT Row_ID) AS Unique_Row_IDs,

    COUNT(*) - COUNT(DISTINCT Row_ID)
        AS Duplicate_Row_IDs,

    COUNT(DISTINCT Order_ID) AS Total_Orders,

    SUM(Sales) AS Total_Sales,

    SUM(Profit) AS Total_Profit,

    SUM(Quantity) AS Total_Quantity,

    CASE
        WHEN COUNT(*) = 9994
        AND COUNT(DISTINCT Row_ID) = 9994
        AND COUNT(DISTINCT Order_ID) = 5009
        AND SUM(Sales) = 2297200.8603
        AND SUM(Profit) = 286397.0217
        AND SUM(Quantity) = 37873
        THEN 'PASS'
        ELSE 'FAIL'
    END AS Idempotency_Status

FROM dbo.Fact_Sales;