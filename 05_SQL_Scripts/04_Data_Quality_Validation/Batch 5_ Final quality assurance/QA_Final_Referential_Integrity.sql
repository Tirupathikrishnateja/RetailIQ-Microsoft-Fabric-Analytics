SELECT
    COUNT(*) AS Total_Fact_Rows,

    SUM(CASE WHEN c.Customer_Key IS NULL
        THEN 1 ELSE 0 END) AS Unmatched_Customers,

    SUM(CASE WHEN p.Product_Key IS NULL
        THEN 1 ELSE 0 END) AS Unmatched_Products,

    SUM(CASE WHEN l.Location_Key IS NULL
        THEN 1 ELSE 0 END) AS Unmatched_Locations,

    SUM(CASE WHEN od.Date_Key IS NULL
        THEN 1 ELSE 0 END) AS Unmatched_Order_Dates,

    SUM(CASE WHEN sd.Date_Key IS NULL
        THEN 1 ELSE 0 END) AS Unmatched_Ship_Dates

FROM dbo.Fact_Sales f

LEFT JOIN dbo.Dim_Customer c
    ON f.Customer_Key = c.Customer_Key

LEFT JOIN dbo.Dim_Product p
    ON f.Product_Key = p.Product_Key

LEFT JOIN dbo.Dim_Location l
    ON f.Location_Key = l.Location_Key

LEFT JOIN dbo.Dim_Date od
    ON f.Order_Date_Key = od.Date_Key

LEFT JOIN dbo.Dim_Date sd
    ON f.Ship_Date_Key = sd.Date_Key;