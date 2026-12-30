CREATE TABLE dbo.Dim_Product
AS
SELECT
    CAST(
        ROW_NUMBER() OVER (
            ORDER BY Product_ID,
                     Product_Name,
                     Category,
                     Sub_Category
        ) AS INT
    ) AS Product_Key,
    Product_ID,
    Product_Name,
    Category,
    Sub_Category
FROM
(
    SELECT DISTINCT
        Product_ID,
        Product_Name,
        Category,
        Sub_Category
    FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]
) AS Products;