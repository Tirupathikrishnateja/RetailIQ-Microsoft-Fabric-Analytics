SELECT
    COUNT(DISTINCT f.Order_ID) AS Total_Orders,
    SUM(f.Quantity) AS Total_Quantity,
    ROUND(SUM(f.Sales), 2) AS Total_Sales,
    ROUND(SUM(f.Profit), 2) AS Total_Profit,
    ROUND(
        AVG(CAST(DATEDIFF(
            DAY, od.Full_Date, sd.Full_Date
        ) AS DECIMAL(10,2))), 2
    ) AS Average_Shipping_Days,
    ROUND(
        SUM(f.Sales) /
        NULLIF(COUNT(DISTINCT f.Order_ID), 0), 2
    ) AS Average_Order_Value
FROM dbo.Fact_Sales f
JOIN dbo.Dim_Date od
    ON f.Order_Date_Key = od.Date_Key
JOIN dbo.Dim_Date sd
    ON f.Ship_Date_Key = sd.Date_Key
WHERE od.Year = 2017;