SELECT
    COUNT(*) AS Total_Product_Records,
    COUNT(DISTINCT Product_Key) AS Unique_Product_Keys,
    COUNT(DISTINCT Product_ID) AS Unique_Product_IDs,

    SUM(CASE WHEN Product_Key IS NULL
        THEN 1 ELSE 0 END) AS Missing_Product_Keys,

    COUNT(*) - COUNT(DISTINCT Product_Key)
        AS Duplicate_Product_Keys

FROM dbo.Dim_Product;