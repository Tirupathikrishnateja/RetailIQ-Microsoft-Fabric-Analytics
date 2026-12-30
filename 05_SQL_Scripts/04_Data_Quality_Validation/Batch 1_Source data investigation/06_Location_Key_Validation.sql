SELECT
    Postal_Code,
    COUNT(DISTINCT City) AS City_Count,
    COUNT(DISTINCT State) AS State_Count,
    COUNT(DISTINCT Region) AS Region_Count,
    COUNT(DISTINCT Country) AS Country_Count
FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]
GROUP BY Postal_Code
HAVING COUNT(DISTINCT City) > 1
    OR COUNT(DISTINCT State) > 1
    OR COUNT(DISTINCT Region) > 1
    OR COUNT(DISTINCT Country) > 1;