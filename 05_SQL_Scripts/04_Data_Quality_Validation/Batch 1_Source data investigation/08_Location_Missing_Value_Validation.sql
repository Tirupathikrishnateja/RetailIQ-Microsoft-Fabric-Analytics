SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE WHEN Postal_Code IS NULL
        OR TRIM(Postal_Code) = ''
        THEN 1 ELSE 0 END) AS Missing_Postal_Code,

    SUM(CASE WHEN City IS NULL
        OR TRIM(City) = ''
        THEN 1 ELSE 0 END) AS Missing_City,

    SUM(CASE WHEN State IS NULL
        OR TRIM(State) = ''
        THEN 1 ELSE 0 END) AS Missing_State,

    SUM(CASE WHEN Region IS NULL
        OR TRIM(Region) = ''
        THEN 1 ELSE 0 END) AS Missing_Region,

    SUM(CASE WHEN Country IS NULL
        OR TRIM(Country) = ''
        THEN 1 ELSE 0 END) AS Missing_Country

FROM [LH_Retail_Silver].[dbo].[silver_retail_sales];