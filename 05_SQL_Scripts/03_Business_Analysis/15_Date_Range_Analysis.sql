SELECT
    MIN(Order_Date) AS Min_Order_Date,
    MAX(Order_Date) AS Max_Order_Date,
    MIN(Ship_Date) AS Min_Ship_Date,
    MAX(Ship_Date) AS Max_Ship_Date
FROM [LH_Retail_Silver].[dbo].[silver_retail_sales];