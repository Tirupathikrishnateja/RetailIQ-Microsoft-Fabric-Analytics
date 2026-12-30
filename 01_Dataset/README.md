# Retail Sales Dataset

## Dataset Overview

The RetailIQ project uses a historical retail sales dataset to analyze business performance, profitability, customer behavior, and shipping efficiency.

| Attribute | Details |
|---|---|
| Source format | CSV |
| Transaction records | 9,994 |
| Source columns | 21 |
| Unique orders | 5,009 |
| Unique customers | 793 |
| Order period | 2014–2017 |
| Currency | USD |
| Market | United States |

## Dataset Structure

- Order and shipping information
- Customer details and segmentation
- Geographical information
- Product categories and subcategories
- Sales, quantity, discount and profit

## Data Processing

The dataset was processed using Microsoft Fabric through a Bronze, Silver and Gold Medallion Architecture, with Dataflow Gen2 for transformations and T-SQL for dimensional modeling and data validation.

## Data Availability

The original CSV file is not included in this public repository. The repository provides transformation logic, SQL scripts, DAX measures, architecture documentation and dashboard screenshots to demonstrate the analytical implementation.