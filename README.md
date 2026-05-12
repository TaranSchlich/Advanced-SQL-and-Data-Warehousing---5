# Advanced SQL and Data Warehousing — Week 5

Snowflake SQL analytics on food truck sales data using window functions, running totals, and year-over-year customer registration growth, with a Looker Studio dashboard.

## Assignment Overview

All queries are written against the production `analytics` schema in Snowflake using the Tasty Bytes food truck dataset. The assignment covers fleet analysis, order analytics, window functions, and connecting Snowflake to a BI visualization tool.

## Questions Answered

| # | Question | Answer |
|---|----------|--------|
| 1 | Top 3 truck models by vehicle count | Window functions on `truck` |
| 2 | Company-owned vs. franchise trucks | 40 company / 410 franchise |
| 3 | 3 oldest company-owned trucks | Filtered and sorted by year |
| 4 | Date range of orders data | 2022-09-17 → 2022-10-31 |
| 5 | Total sales during the period | $9,864,022.50 |
| 6 | Daily sales and running total (10/15/2022) | $6,322,690 |
| 7 | Customers in loyalty program | 199,353 |
| 8 | YoY customer registration growth (2020→2021) | 24% |
| 9 | Looker Studio dashboard | [View Dashboard](https://lookerstudio.google.com/reporting/7fbb0a3d-aa1a-45e4-9688-bb191f6f1992) |

## Key Concepts

- Aggregation and `GROUP BY` for fleet summaries
- `SUM() OVER (ORDER BY ...)` window function for running totals
- `LAG()` window function for year-over-year growth calculation
- Connecting Snowflake to Google Looker Studio via a dedicated warehouse (`tacos_looker_wh`)

## Tools

- **Snowflake** — query execution and data warehouse
- **Google Looker Studio** — dashboard and visualization

## Files

| File | Description |
|------|-------------|
| `GB746_Homework_5_Snowflake_SQL_Schlichtmann_T.sql` | All SQL queries for the assignment |
