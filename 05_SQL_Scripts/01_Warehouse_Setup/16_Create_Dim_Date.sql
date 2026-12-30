CREATE TABLE dbo.Dim_Date
AS
SELECT
    CAST(CONVERT(CHAR(8), Full_Date, 112)
        AS INT) AS Date_Key,

    Full_Date,

    YEAR(Full_Date) AS [Year],

    DATEPART(QUARTER, Full_Date)
        AS Quarter_Number,

    CAST(
        CONCAT('Q', DATEPART(QUARTER, Full_Date))
        AS VARCHAR(2)
    ) AS Quarter_Name,

    MONTH(Full_Date) AS Month_Number,

    CAST(DATENAME(MONTH, Full_Date)
        AS VARCHAR(15)) AS Month_Name,

    CAST(LEFT(DATENAME(MONTH, Full_Date), 3)
        AS VARCHAR(3)) AS Month_Short_Name,

    DAY(Full_Date) AS Day_Number,

    CAST(DATENAME(WEEKDAY, Full_Date)
        AS VARCHAR(15)) AS Day_Name,

    DATEPART(DAYOFYEAR, Full_Date)
        AS Day_Of_Year,

    YEAR(Full_Date) * 100 + MONTH(Full_Date)
        AS Year_Month_Key,

    CAST(
        CONCAT(
            LEFT(DATENAME(MONTH, Full_Date), 3),
            ' ',
            YEAR(Full_Date)
        ) AS VARCHAR(10)
    ) AS Year_Month,

    CASE
        WHEN DATEDIFF(
            DAY,
            CAST('2014-01-06' AS DATE),
            Full_Date
        ) % 7 IN (5, 6, -1, -2)
        THEN 1
        ELSE 0
    END AS Is_Weekend

FROM
(
    SELECT
        CAST(
            DATEADD(
                DAY,
                value,
                CAST('2014-01-01' AS DATE)
            ) AS DATE
        ) AS Full_Date

    FROM GENERATE_SERIES(0, 1825, 1)

) AS Calendar_Dates;