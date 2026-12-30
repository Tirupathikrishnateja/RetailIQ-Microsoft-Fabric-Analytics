SELECT
    'Silver' AS Data_Layer,
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Row_ID) AS Unique_Row_IDs,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(CAST(Sales AS DECIMAL(18,4))) AS Total_Sales,
    SUM(CAST(Profit AS DECIMAL(18,4))) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]

UNION ALL

SELECT
    'Gold' AS Data_Layer,
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT Row_ID) AS Unique_Row_IDs,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(CAST(Quantity AS BIGINT)) AS Total_Quantity
FROM dbo.Fact_Sales;