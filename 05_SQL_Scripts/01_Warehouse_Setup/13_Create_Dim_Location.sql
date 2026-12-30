CREATE TABLE dbo.Dim_Location
AS
SELECT
    CAST(
        ROW_NUMBER() OVER (
            ORDER BY Country,
                     Region,
                     State,
                     City,
                     Postal_Code
        ) AS INT
    ) AS Location_Key,
    Postal_Code,
    City,
    State,
    Region,
    Country
FROM
(
    SELECT DISTINCT
        Postal_Code,
        City,
        State,
        Region,
        Country
    FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]
) AS Locations;