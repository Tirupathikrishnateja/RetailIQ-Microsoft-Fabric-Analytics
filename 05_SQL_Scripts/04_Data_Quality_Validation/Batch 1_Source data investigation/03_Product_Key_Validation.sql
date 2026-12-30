SELECT
    Product_ID,
    COUNT(DISTINCT Product_Name) AS Name_Count,
    COUNT(DISTINCT Category) AS Category_Count,
    COUNT(DISTINCT Sub_Category) AS Sub_Category_Count
FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]
GROUP BY Product_ID
HAVING COUNT(DISTINCT Product_Name) > 1
    OR COUNT(DISTINCT Category) > 1
    OR COUNT(DISTINCT Sub_Category) > 1;