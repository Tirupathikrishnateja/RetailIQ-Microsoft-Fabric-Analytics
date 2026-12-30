SELECT
    Product_ID,
    Product_Name,
    Category,
    Sub_Category,
    COUNT(*) AS Transaction_Rows,
    SUM(Sales) AS Total_Sales
FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]
WHERE Product_ID IN
(
    SELECT Product_ID
    FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]
    GROUP BY Product_ID
    HAVING COUNT(DISTINCT Product_Name) > 1
        OR COUNT(DISTINCT Category) > 1
        OR COUNT(DISTINCT Sub_Category) > 1
)
GROUP BY
    Product_ID,
    Product_Name,
    Category,
    Sub_Category
ORDER BY
    Product_ID,
    Product_Name;