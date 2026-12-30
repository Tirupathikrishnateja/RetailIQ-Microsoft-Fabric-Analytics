SELECT
    COUNT(*) AS Total_Customers,
    COUNT(DISTINCT Customer_Key) AS Unique_Customer_Keys,
    COUNT(DISTINCT Customer_ID) AS Unique_Customer_IDs,
    SUM(CASE WHEN Customer_Key IS NULL
        THEN 1 ELSE 0 END) AS Missing_Customer_Keys
FROM dbo.Dim_Customer;