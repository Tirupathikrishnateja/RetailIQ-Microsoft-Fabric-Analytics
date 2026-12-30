SELECT
    COUNT(*) AS Total_Location_Records,
    COUNT(DISTINCT Location_Key) AS Unique_Location_Keys,
    COUNT(DISTINCT Postal_Code) AS Unique_Postal_Codes,

    SUM(CASE WHEN Location_Key IS NULL
        THEN 1 ELSE 0 END) AS Missing_Location_Keys,

    COUNT(*) - COUNT(DISTINCT Location_Key)
        AS Duplicate_Location_Keys

FROM dbo.Dim_Location;