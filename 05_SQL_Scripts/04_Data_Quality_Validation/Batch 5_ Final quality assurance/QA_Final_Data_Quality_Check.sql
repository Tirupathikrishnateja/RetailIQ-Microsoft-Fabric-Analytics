SELECT
    COUNT(*) AS Total_Rows,

    COUNT(DISTINCT Row_ID) AS Unique_Row_IDs,

    COUNT(*) - COUNT(DISTINCT Row_ID)
        AS Duplicate_Row_IDs,

    SUM(CASE WHEN Order_ID IS NULL
        THEN 1 ELSE 0 END) AS Null_Order_IDs,

    SUM(CASE WHEN Customer_Key IS NULL
        THEN 1 ELSE 0 END) AS Null_Customer_Keys,

    SUM(CASE WHEN Product_Key IS NULL
        THEN 1 ELSE 0 END) AS Null_Product_Keys,

    SUM(CASE WHEN Location_Key IS NULL
        THEN 1 ELSE 0 END) AS Null_Location_Keys,

    SUM(CASE WHEN Order_Date_Key IS NULL
        THEN 1 ELSE 0 END) AS Null_Order_Date_Keys,

    SUM(CASE WHEN Ship_Date_Key IS NULL
        THEN 1 ELSE 0 END) AS Null_Ship_Date_Keys,

    SUM(CASE WHEN Sales IS NULL OR Sales <= 0
        THEN 1 ELSE 0 END) AS Invalid_Sales,

    SUM(CASE WHEN Quantity IS NULL OR Quantity <= 0
        THEN 1 ELSE 0 END) AS Invalid_Quantity,

    SUM(CASE WHEN Discount IS NULL
        OR Discount < 0 OR Discount > 1
        THEN 1 ELSE 0 END) AS Invalid_Discount,

    SUM(CASE WHEN Ship_Date_Key < Order_Date_Key
        THEN 1 ELSE 0 END) AS Invalid_Shipping_Dates

FROM dbo.Fact_Sales;