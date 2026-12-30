SELECT
    'Bronze' AS Data_Layer,
    COUNT(*) AS Total_Records
FROM [LH_Retail_Bronze].[dbo].[bronze_retail_sales]

UNION ALL

SELECT
    'Silver' AS Data_Layer,
    COUNT(*) AS Total_Records
FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]

UNION ALL

SELECT
    'Gold' AS Data_Layer,
    COUNT(*) AS Total_Records
FROM dbo.Fact_Sales;