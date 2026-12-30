# RetailIQ — Executive Summary

RetailIQ is an end-to-end retail analytics portfolio project built with Microsoft Fabric, SQL, Dataflow Gen2 and Power BI. It uses Bronze and Silver lakehouses, a Gold warehouse and a star-schema semantic model to analyze retail orders from 2014–2017.

## Business objectives

Monitor revenue and profitability, identify underperforming categories and regions, understand customer demand, and evaluate shipping performance.

## Validated performance

| KPI | Value |
|---|---:|
| Total sales | $2,297,200.86 |
| Total profit | $286,397.02 |
| Distinct orders | 5,009 |
| Distinct customers | 793 |
| Units sold | 37,873 |
| Profit margin | 12.47% |
| Average order value | $458.61 |
| Average line-level discount | 15.62% |

The fact table contains 9,994 order lines. Project validation found no duplicate row identifiers or unmatched dimension keys, and SQL and DAX headline metrics reconciled.

## Conclusion

Revenue increased strongly in 2017, but profit grew more slowly. Furniture profitability, regional differences and shipping performance warrant further investigation. The five-page Power BI report supports these analyses through interactive filters and navigation.

This is a portfolio analysis of historical data, not a claim of implemented business improvements.
