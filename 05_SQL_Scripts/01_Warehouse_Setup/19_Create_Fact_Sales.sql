CREATE TABLE dbo.Fact_Sales
AS
SELECT
    s.Row_ID,
    s.Order_ID,

    c.Customer_Key,
    p.Product_Key,
    l.Location_Key,

    od.Date_Key AS Order_Date_Key,
    sd.Date_Key AS Ship_Date_Key,

    s.Ship_Mode,

    CAST(s.Sales AS DECIMAL(18,4))
        AS Sales,

    CAST(s.Quantity AS INT)
        AS Quantity,

    CAST(s.Discount AS DECIMAL(10,4))
        AS Discount,

    CAST(s.Profit AS DECIMAL(18,4))
        AS Profit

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