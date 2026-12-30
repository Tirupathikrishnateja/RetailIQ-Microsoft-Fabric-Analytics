SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    COUNT(DISTINCT Customer_Key) AS Total_Customers,

    ROUND(
        SUM(Profit) * 100.0 /
        NULLIF(SUM(Sales), 0), 2
    ) AS Profit_Margin_Percentage,

    ROUND(
        SUM(Sales) /
        NULLIF(COUNT(DISTINCT Order_ID), 0), 2
    ) AS Average_Order_Value,

    ROUND(
        AVG(Discount) * 100.0, 2
    ) AS Average_Discount_Percentage

FROM dbo.Fact_Sales;