SELECT
    COUNT(DISTINCT Product_ID) AS Unique_Product_IDs,

    (
        SELECT COUNT(*)
        FROM
        (
            SELECT DISTINCT
                Product_ID,
                Product_Name,
                Category,
                Sub_Category
            FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]
        ) AS Products
    ) AS Unique_Product_Combinations

FROM [LH_Retail_Silver].[dbo].[silver_retail_sales];