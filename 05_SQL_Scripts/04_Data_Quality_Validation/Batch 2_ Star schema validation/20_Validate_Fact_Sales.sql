SELECT
    COUNT(*) AS Total_Fact_Rows,

    COUNT(DISTINCT Row_ID)
        AS Unique_Row_IDs,

    COUNT(DISTINCT Order_ID)
        AS Total_Orders,

    COUNT(*) - COUNT(DISTINCT Row_ID)
        AS Duplicate_Row_IDs,

    SUM(CASE WHEN Customer_Key IS NULL
        THEN 1 ELSE 0 END)
        AS Missing_Customer_Keys,

    SUM(CASE WHEN Product_Key IS NULL
        THEN 1 ELSE 0 END)
        AS Missing_Product_Keys,

    SUM(CASE WHEN Location_Key IS NULL
        THEN 1 ELSE 0 END)
        AS Missing_Location_Keys,

    SUM(CASE WHEN Order_Date_Key IS NULL
        THEN 1 ELSE 0 END)
        AS Missing_Order_Date_Keys,

    SUM(CASE WHEN Ship_Date_Key IS NULL
        THEN 1 ELSE 0 END)
        AS Missing_Ship_Date_Keys,

    SUM(Sales) AS Total_Sales,

    SUM(Profit) AS Total_Profit

FROM dbo.Fact_Sales;