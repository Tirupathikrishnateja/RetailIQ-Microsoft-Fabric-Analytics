SELECT
    'Customer' AS Dimension_Name,
    COUNT(*) AS Orphan_Records
FROM dbo.Fact_Sales AS f
LEFT JOIN dbo.Dim_Customer AS c
    ON f.Customer_Key = c.Customer_Key
WHERE c.Customer_Key IS NULL

UNION ALL

SELECT
    'Product',
    COUNT(*)
FROM dbo.Fact_Sales AS f
LEFT JOIN dbo.Dim_Product AS p
    ON f.Product_Key = p.Product_Key
WHERE p.Product_Key IS NULL

UNION ALL

SELECT
    'Location',
    COUNT(*)
FROM dbo.Fact_Sales AS f
LEFT JOIN dbo.Dim_Location AS l
    ON f.Location_Key = l.Location_Key
WHERE l.Location_Key IS NULL

UNION ALL

SELECT
    'Order Date',
    COUNT(*)
FROM dbo.Fact_Sales AS f
LEFT JOIN dbo.Dim_Date AS d
    ON f.Order_Date_Key = d.Date_Key
WHERE d.Date_Key IS NULL

UNION ALL

SELECT
    'Ship Date',
    COUNT(*)
FROM dbo.Fact_Sales AS f
LEFT JOIN dbo.Dim_Date AS d
    ON f.Ship_Date_Key = d.Date_Key
WHERE d.Date_Key IS NULL;