SELECT
    TABLE_NAME,
    STRING_AGG(
        CAST(
            COLUMN_NAME + ' (' + DATA_TYPE + ')'
            AS VARCHAR(MAX)
        ),
        ', '
    ) WITHIN GROUP (
        ORDER BY ORDINAL_POSITION
    ) AS Table_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
AND TABLE_NAME IN (
    'Dim_Customer',
    'Dim_Product',
    'Dim_Location',
    'Dim_Date',
    'Fact_Sales'
)
GROUP BY TABLE_NAME
ORDER BY TABLE_NAME;