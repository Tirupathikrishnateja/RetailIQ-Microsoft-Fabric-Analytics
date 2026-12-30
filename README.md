# RetailIQ | End-to-End Retail Analytics with Microsoft Fabric

**Data engineering · Business intelligence · Retail performance analytics**

![Microsoft Fabric](https://img.shields.io/badge/Microsoft-Fabric-117865) ![SQL](https://img.shields.io/badge/SQL-T--SQL-2563EB) ![Power BI](https://img.shields.io/badge/Power-BI-F2C811) ![DAX](https://img.shields.io/badge/Measures-DAX-64748B)

## Executive overview

RetailIQ is an end-to-end portfolio project that transforms retail transaction data into a governed analytical model and five interactive Power BI report pages. It uses Microsoft Fabric, a Bronze–Silver–Gold medallion architecture, Power Query, T-SQL and Direct Lake, without PySpark.

The business objective is to understand revenue growth, profitability, customer behavior, regional performance and shipping efficiency using 9,994 order-line records covering 2014–2017 order dates.

| KPI | Overall result |
|---|---:|
| Total sales | $2,297,200.86 |
| Total profit | $286,397.02 |
| Profit margin | 12.47% |
| Distinct orders | 5,009 |
| Distinct customers | 793 |
| Units sold | 37,873 |
| Average order value | $458.61 |
| Average line discount | 15.62% |

## Architecture

```mermaid
flowchart TD
    A[Retail CSV] --> B[Fabric Data Pipeline]
    B --> C[Bronze Lakehouse]
    C --> D[Dataflow Gen2 / Power Query]
    D --> E[Silver Lakehouse]
    E --> F[Gold Warehouse / T-SQL]
    F --> G[Direct Lake Semantic Model]
    G --> H[Power BI / Five Report Pages]
```

| Layer | Implementation |
|---|---|
| Ingestion | PL_Retail_ETL; CSV copy activity |
| Bronze | LH_Retail_Bronze; raw data |
| Silver | DF_Retail_Bronze_To_Silver; LH_Retail_Silver; type conversion, US date locale, trimming and cleaning |
| Gold | WH_Retail_Gold; dimensional modeling, refresh and reconciliation |
| Semantic | SM_Retail_Sales; Direct Lake, relationships and 31 DAX measures |
| Reporting | RP_Retail_Sales_Analytics; five interactive pages |

## Dimensional model

```mermaid
flowchart TD
    C[Dim_Customer] --> F[Fact_Sales]
    P[Dim_Product] --> F
    L[Dim_Location] --> F
    D[Dim_Date] -->|Order date: active| F
    D -.->|Ship date: inactive| F
```

Fact_Sales is at order-line grain, identified by Row_ID. Order_ID is used for distinct order counts. Dimensions use surrogate keys. Date relationships support order-date analysis by default and ship-date analysis through USERELATIONSHIP. The date dimension includes 2018 to accommodate orders shipped after the end of 2017.

## Dashboard previews

The executive page displays all order years; the other previews focus on 2017. The report includes slicers, reset bookmarks and custom page navigation.

### 1. Executive Command Center
Overall sales, profit, orders, margin, annual trends, categories and regions.

![Executive Command Center](07_PowerBI_Dashboard/01_Dashboard_Screenshots/01_Executive_Command_Center.jpg)

### 2. Sales & Growth Intelligence
Monthly and quarterly trends, month-over-month and year-over-year growth.

![Sales and Growth](07_PowerBI_Dashboard/01_Dashboard_Screenshots/02_Sales_Growth_Intelligence.jpg)

### 3. Product & Profitability
Category performance, subcategory profitability, top products and discount versus profit.

![Product and Profitability](07_PowerBI_Dashboard/01_Dashboard_Screenshots/03_Product_Profitability.jpg)

### 4. Customer & Market Intelligence
Customer counts, average order value, revenue per customer, segments and regions.

![Customer and Market](07_PowerBI_Dashboard/01_Dashboard_Screenshots/04_Customer_Market_Intelligence.jpg)

### 5. Order & Logistics Intelligence
Order volume, quantity, shipping modes and average order-to-ship duration.

![Order and Logistics](07_PowerBI_Dashboard/01_Dashboard_Screenshots/05_Order_Logistics_Intelligence.jpg)

## Business findings and recommendations

| Finding | Evidence | Proposed action |
|---|---|---|
| Profit growth lagged sales growth | 2017 sales +20.36%; profit +14.24% YoY | Investigate pricing, discounts and product mix |
| Furniture profitability was weak | 2017 sales approximately $215K; profit approximately $3K | Review low-margin products and discount policies |
| Regional revenue imbalance | West $725.46K versus South $391.72K, all years | Investigate regional demand and customer acquisition |
| Standard Class dominates shipping | 990 of 1,687 orders in 2017; 5.04 average shipping days | Evaluate fulfillment efficiency and cost trade-offs |
| Year-end demand peak | November 2017: 261 orders; February: 53 | Plan inventory and staffing ahead of peak demand |

These are descriptive findings and proposed actions, not causal conclusions or realized business improvements. Rounded dashboard figures are approximate. Shipping days measure order-to-ship time, not delivery time.

## Data quality and validation

- 9,994 fact rows and 9,994 unique Row_ID values; zero duplicate row identifiers.
- Zero unmatched customer, product, location, order-date or ship-date keys in final referential integrity checks.
- Final checks for missing keys, invalid sales, quantity, discounts and shipping dates passed.
- SQL and DAX reconciliation matched final sales, profit, orders, quantity, customers and derived KPIs.
- Pipeline refresh and idempotency checks were performed.

## Repository documentation

- [Dataset overview](01_Dataset/README.md) — source structure and availability.
- [Architecture screenshots](02_Architecture/) — workspace lineage and semantic model.
- [Pipeline screenshots](03_Data_Pipeline/) — ingestion and execution evidence.
- [Transformation screenshots](04_Data_Transformation/) — Power Query and refresh evidence.

Selected screenshots have privacy masks over raw data, customer labels or account details; underlying metrics have not been recalculated.

- [SQL scripts](05_SQL_Scripts/) — warehouse creation, transformation, validation and reconciliation.
- [DAX measures](06_DAX_Measures/) — core KPIs, time intelligence, growth, customer profitability and logistics.
- [Dashboard documentation](07_PowerBI_Dashboard/) — report previews and supporting material.
- [Business insights](08_Documentation/) — executive summary, findings and recommendations.

## Reproduction and limitations

A Fabric-enabled workspace is required to reproduce the live solution. Create the Bronze and Silver lakehouses, ingest the permitted source CSV, configure Dataflow Gen2, create the Gold warehouse and execute the relevant SQL setup scripts in dependency order. Configure the semantic model and measures, then build or reconnect the report. Review validation scripts separately before running refresh or destructive statements.

The exported PBIX uses a live connection rather than embedding the dataset and is not included in this public package. It is not a standalone offline report. Workspace-specific connection details should remain private. Dataset redistribution depends on the original source terms; this project does not claim ownership of the source data. Screenshots and documentation provide a reviewable alternative to live workspace access.

## Author

**Krishna Teja** — Data Analyst portfolio project | Microsoft Fabric · SQL · Power BI · DAX
