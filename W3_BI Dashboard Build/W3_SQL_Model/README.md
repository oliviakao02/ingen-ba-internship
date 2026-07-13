# Week 3 SQL-Backed BI Data Model

## Package contents

- `W3_dashboard.db` — SQLite database containing the seven normalized Week 3 tables.
- `sql/00_schema.sql` — table definitions, keys, constraints, and indexes.
- `sql/00_views.sql` — reusable analytical views.
- `sql/01_...sql` through `10_...sql` — dashboard queries.
- `tableau_extracts/` — UTF-8 CSV outputs for Tableau Public.
- `query_to_dashboard_map.csv` — maps each query to its dashboard page and visual.
- `validation_report.json` — integrity, foreign-key, row-count, and query-output checks.

## Database tables

| Table | Rows | Role |
|---|---:|---|
| dim_product | 2 | Product definitions and model confidence |
| dim_source | 31 | Source register and citation metadata |
| fact_market_topdown | 7 | Source-level TAM/SAM/SOM proxies |
| fact_market_scenario | 6 | Conservative, base, and upside bottom-up scenarios |
| fact_assumption | 11 | Assumptions, confidence, and validation needs |
| dim_competitor | 19 | Competitor profiles |
| fact_competitor_score | 152 | Long-format 1–5 capability scores |

## Recommended Tableau Public workflow

1. Open Tableau Public.
2. Connect to **Text file**.
3. Start with `tableau_extracts/02_portfolio_product_comparison.csv`.
4. Add the remaining CSVs as separate data sources as each dashboard page is built.
5. Use `product_id` or `product_name` as the shared filter field.
6. Keep `revenue_basis` visible whenever ARR and first-year revenue appear together.
7. Add source text in tooltips from `10_visual_source_register.csv`.

## Refresh logic

1. Update `W3_dashboard_source.xlsx`.
2. Reload the seven tables into SQLite.
3. Rerun the ten SQL queries.
4. Replace the CSV files in `tableau_extracts/`.
5. Open Tableau Public and refresh each text-file data source.

## Validation

- SQLite integrity check: `ok`
- Foreign-key issues: `0`
- Query files executed successfully: `10`
