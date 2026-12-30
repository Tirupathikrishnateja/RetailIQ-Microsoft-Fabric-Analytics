BEGIN TRY

    BEGIN TRANSACTION;

    -- Prevent refreshing Gold from an empty source

    IF NOT EXISTS (
        SELECT 1
        FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]
    )
        THROW 50001, 'Silver source is empty.', 1;


    -- ==========================================
    -- 1. CLEAR EXISTING GOLD RECORDS
    -- ==========================================

    DELETE FROM dbo.Fact_Sales;
    DELETE FROM dbo.Dim_Customer;
    DELETE FROM dbo.Dim_Product;
    DELETE FROM dbo.Dim_Location;
    DELETE FROM dbo.Dim_Date;


    -- ==========================================
    -- 2. LOAD CUSTOMER DIMENSION
    -- ==========================================

    INSERT INTO dbo.Dim_Customer
    (
        Customer_Key,
        Customer_ID,
        Customer_Name,
        Segment
    )
    SELECT
        CAST(
            ROW_NUMBER() OVER (
                ORDER BY Customer_ID,
                         Customer_Name,
                         Segment
            ) AS INT
        ),
        Customer_ID,
        Customer_Name,
        Segment
    FROM
    (
        SELECT DISTINCT
            Customer_ID,
            Customer_Name,
            Segment
        FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]
    ) AS Customers;


    -- ==========================================
    -- 3. LOAD PRODUCT DIMENSION
    -- ==========================================

    INSERT INTO dbo.Dim_Product
    (
        Product_Key,
        Product_ID,
        Product_Name,
        Category,
        Sub_Category
    )
    SELECT
        CAST(
            ROW_NUMBER() OVER (
                ORDER BY Product_ID,
                         Product_Name,
                         Category,
                         Sub_Category
            ) AS INT
        ),
        Product_ID,
        Product_Name,
        Category,
        Sub_Category
    FROM
    (
        SELECT DISTINCT
            Product_ID,
            Product_Name,
            Category,
            Sub_Category
        FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]
    ) AS Products;


    -- ==========================================
    -- 4. LOAD LOCATION DIMENSION
    -- ==========================================

    INSERT INTO dbo.Dim_Location
    (
        Location_Key,
        Postal_Code,
        City,
        State,
        Region,
        Country
    )
    SELECT
        CAST(
            ROW_NUMBER() OVER (
                ORDER BY Country,
                         Region,
                         State,
                         City,
                         Postal_Code
            ) AS INT
        ),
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


    -- ==========================================
    -- 5. LOAD DATE DIMENSION
    -- ==========================================

    INSERT INTO dbo.Dim_Date
    (
        Date_Key,
        Full_Date,
        [Year],
        Quarter_Number,
        Quarter_Name,
        Month_Number,
        Month_Name,
        Month_Short_Name,
        Day_Number,
        Day_Name,
        Day_Of_Year,
        Year_Month_Key,
        Year_Month,
        Is_Weekend
    )
    SELECT
        CAST(CONVERT(CHAR(8), Full_Date, 112) AS INT),

        Full_Date,

        YEAR(Full_Date),

        DATEPART(QUARTER, Full_Date),

        CAST(
            CONCAT('Q', DATEPART(QUARTER, Full_Date))
            AS VARCHAR(2)
        ),

        MONTH(Full_Date),

        CAST(
            DATENAME(MONTH, Full_Date)
            AS VARCHAR(20)
        ),

        CAST(
            LEFT(DATENAME(MONTH, Full_Date), 3)
            AS VARCHAR(3)
        ),

        DAY(Full_Date),

        CAST(
            DATENAME(WEEKDAY, Full_Date)
            AS VARCHAR(20)
        ),

        DATEPART(DAYOFYEAR, Full_Date),

        YEAR(Full_Date) * 100 + MONTH(Full_Date),

        CAST(
            CONVERT(CHAR(7), Full_Date, 120)
            AS VARCHAR(7)
        ),

        CASE
            WHEN DATEDIFF(
                DAY,
                CAST('1900-01-01' AS DATE),
                Full_Date
            ) % 7 IN (5, 6)
            THEN 1
            ELSE 0
        END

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


    -- ==========================================
    -- 6. LOAD FACT SALES
    -- ==========================================

    INSERT INTO dbo.Fact_Sales
    (
        Row_ID,
        Order_ID,
        Customer_Key,
        Product_Key,
        Location_Key,
        Order_Date_Key,
        Ship_Date_Key,
        Ship_Mode,
        Sales,
        Quantity,
        Discount,
        Profit
    )
    SELECT
        s.Row_ID,
        s.Order_ID,

        c.Customer_Key,
        p.Product_Key,
        l.Location_Key,

        od.Date_Key,
        sd.Date_Key,

        s.Ship_Mode,

        CAST(s.Sales AS DECIMAL(18,4)),
        CAST(s.Quantity AS INT),
        CAST(s.Discount AS DECIMAL(10,4)),
        CAST(s.Profit AS DECIMAL(18,4))

    FROM [LH_Retail_Silver].[dbo].[silver_retail_sales] AS s

    LEFT JOIN dbo.Dim_Customer AS c
        ON s.Customer_ID = c.Customer_ID
        AND s.Customer_Name = c.Customer_Name
        AND s.Segment = c.Segment

    LEFT JOIN dbo.Dim_Product AS p
        ON s.Product_ID = p.Product_ID
        AND s.Product_Name = p.Product_Name
        AND s.Category = p.Category
        AND s.Sub_Category = p.Sub_Category

    LEFT JOIN dbo.Dim_Location AS l
        ON (
            s.Postal_Code = l.Postal_Code
            OR (
                s.Postal_Code IS NULL
                AND l.Postal_Code IS NULL
            )
        )
        AND s.City = l.City
        AND s.State = l.State
        AND s.Region = l.Region
        AND s.Country = l.Country

    LEFT JOIN dbo.Dim_Date AS od
        ON s.Order_Date = od.Full_Date

    LEFT JOIN dbo.Dim_Date AS sd
        ON s.Ship_Date = sd.Full_Date;


    -- ==========================================
    -- 7. DATA QUALITY VALIDATION
    -- ==========================================

    IF (
        SELECT COUNT_BIG(*)
        FROM dbo.Fact_Sales
    ) <> (
        SELECT COUNT_BIG(*)
        FROM [LH_Retail_Silver].[dbo].[silver_retail_sales]
    )
        THROW 50002, 'Fact row count mismatch.', 1;


    IF EXISTS
    (
        SELECT Row_ID
        FROM dbo.Fact_Sales
        GROUP BY Row_ID
        HAVING COUNT(*) > 1
    )
        THROW 50003, 'Duplicate fact rows detected.', 1;


    IF EXISTS
    (
        SELECT 1
        FROM dbo.Fact_Sales
        WHERE Row_ID IS NULL
           OR Customer_Key IS NULL
           OR Product_Key IS NULL
           OR Location_Key IS NULL
           OR Order_Date_Key IS NULL
           OR Ship_Date_Key IS NULL
    )
        THROW 50004, 'Missing fact keys detected.', 1;


    -- ==========================================
    -- 8. COMMIT TRANSACTION
    -- ==========================================

    COMMIT TRANSACTION;

END TRY

BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;