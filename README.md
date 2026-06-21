# Procurement Spend - dbt Project

A learning project applying dbt to the same procurement spend dataset used
in [procurement-spend-analysis](https://github.com/MiteshPatole/procurement-spend-analysis),
this time as a proper dbt transformation pipeline instead of plain Python scripts -
built to learn dbt's modeling, testing, and documentation workflow.

## Why this project

Built specifically to get hands-on with dbt - seeds, staging views, mart tables,
`ref()`-based dependency graphs, and schema-based data tests - the core dbt
skills behind modern analytics engineering. Uses DuckDB as the local warehouse
so it runs with no external database or cloud account required.

## Structure

- **`seeds/spend_orders.csv`** - the raw purchase-order dataset (3,000 rows).
- **`models/staging/stg_spend_orders.sql`** - cleaned, type-cast staging view.
- **`models/marts/mart_spend_by_category.sql`** - the Spend Cube: total spend
  per country x category.
- **`models/marts/mart_savings_tracker.sql`** - Savings Tracker KPIs per
  category (active projects, spend under management, realised savings,
  savings rate).
- **`models/staging/schema.yml`** - data tests (`not_null`, `unique`) on key
  columns across staging and mart models.

## Usage

```bash
pip install dbt-core dbt-duckdb
dbt seed
dbt run
dbt test
```

## Status

Verified working: seed loads 3,000 rows, all 3 models build successfully
(1 staging view, 2 mart tables), and all 7 data tests pass.
