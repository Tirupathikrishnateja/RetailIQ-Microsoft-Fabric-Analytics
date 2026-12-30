SELECT
    Postal_Code,
    City,
    State,
    Region,
    Country,
    COUNT(*) AS Transaction_Rows,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]
WHERE Postal_Code = '92024'
GROUP BY
    Postal_Code,
    City,
    State,
    Region,
    Country
ORDER BY City;