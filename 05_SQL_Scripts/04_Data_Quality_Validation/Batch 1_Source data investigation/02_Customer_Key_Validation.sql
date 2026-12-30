SELECT
    Customer_ID,
    COUNT(DISTINCT Customer_Name) AS Name_Count,
    COUNT(DISTINCT Segment) AS Segment_Count
FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]
GROUP BY Customer_ID
HAVING COUNT(DISTINCT Customer_Name) > 1
    OR COUNT(DISTINCT Segment) > 1;