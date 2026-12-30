SELECT
    COUNT(*) AS Total_Date_Records,

    COUNT(DISTINCT Date_Key) AS Unique_Date_Keys,

    COUNT(DISTINCT Full_Date) AS Unique_Dates,

    MIN(Full_Date) AS Start_Date,

    MAX(Full_Date) AS End_Date,

    SUM(CASE WHEN Date_Key IS NULL
        THEN 1 ELSE 0 END) AS Missing_Date_Keys,

    COUNT(*) - COUNT(DISTINCT Date_Key)
        AS Duplicate_Date_Keys,

    DATEDIFF(DAY, MIN(Full_Date), MAX(Full_Date))
        + 1 - COUNT(DISTINCT Full_Date)
        AS Missing_Calendar_Days

FROM dbo.Dim_Date;