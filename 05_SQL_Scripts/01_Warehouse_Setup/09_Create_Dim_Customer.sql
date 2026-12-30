CREATE TABLE dbo.Dim_Customer
AS
SELECT
    CAST(
        ROW_NUMBER() OVER (ORDER BY Customer_ID)
        AS INT
    ) AS Customer_Key,
    Customer_ID,
    Customer_Name,
    Segment
FROM
(
    SELECT DISTINCT
        Customer_ID,
        Customer_Name,
        Segment
    FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]
) AS Customers;