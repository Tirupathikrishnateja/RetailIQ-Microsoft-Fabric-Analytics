SELECT
    STRING_AGG(
        CAST(
            COLUMN_NAME + ' (' + DATA_TYPE +
            CASE
                WHEN DATA_TYPE IN ('decimal', 'numeric')
                THEN '(' +
                    CAST(NUMERIC_PRECISION AS VARCHAR(10))
                    + ',' +
                    CAST(NUMERIC_SCALE AS VARCHAR(10))
                    + ')'
                ELSE ''
            END + ')'
            AS VARCHAR(MAX)
        ),
        ', '
    ) WITHIN GROUP (
        ORDER BY ORDINAL_POSITION
    ) AS Silver_Columns
FROM [LH_Retail_Silver].INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
AND TABLE_NAME = 'silver_retail_sales';