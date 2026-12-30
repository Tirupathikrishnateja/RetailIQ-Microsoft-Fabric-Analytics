SELECT
    COUNT(*) AS Total_Joined_Rows,

    COUNT(DISTINCT s.Row_ID)
        AS Unique_Row_IDs,

    SUM(CASE WHEN c.Customer_Key IS NULL
        THEN 1 ELSE 0 END)
        AS Missing_Customer_Keys,

    SUM(CASE WHEN p.Product_Key IS NULL
        THEN 1 ELSE 0 END)
        AS Missing_Product_Keys,

    SUM(CASE WHEN l.Location_Key IS NULL
        THEN 1 ELSE 0 END)
        AS Missing_Location_Keys,

    SUM(CASE WHEN od.Date_Key IS NULL
        THEN 1 ELSE 0 END)
        AS Missing_Order_Date_Keys,

    SUM(CASE WHEN sd.Date_Key IS NULL
        THEN 1 ELSE 0 END)
        AS Missing_Ship_Date_Keys,

    SUM(s.Sales) AS Total_Sales,
    SUM(s.Profit) AS Total_Profit

FROM [LH_Retail_Silver].[dbo].[silver_retail_sales] s

LEFT JOIN dbo.Dim_Customer c
    ON s.Customer_ID = c.Customer_ID

LEFT JOIN dbo.Dim_Product p
    ON s.Product_ID = p.Product_ID
    AND s.Product_Name = p.Product_Name
    AND s.Category = p.Category
    AND s.Sub_Category = p.Sub_Category

LEFT JOIN dbo.Dim_Location l
    ON s.Postal_Code = l.Postal_Code
    AND s.City = l.City
    AND s.State = l.State
    AND s.Region = l.Region
    AND s.Country = l.Country

LEFT JOIN dbo.Dim_Date od
    ON s.Order_Date = od.Full_Date

LEFT JOIN dbo.Dim_Date sd
    ON s.Ship_Date = sd.Full_Date;