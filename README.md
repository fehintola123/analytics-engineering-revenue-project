# Analytics Engineering dbt Project (User Behavior + Revenue Analytics)

## Overview
This project simulates a modern analytics engineering pipeline using dbt and DuckDB. It models user behavior, payments, and events to generate business-ready datasets for analysis.

## Tech Stack
- dbt
- DuckDB
- SQL
- Python (data generation)
- dbt tests & documentation

## Data Model Architecture

The project follows a layered architecture:

- **Seeds (Raw Layer):** users, payments, events
- **Sources Layer:** formalized raw tables in dbt
- **Staging Layer:** cleaned and standardized data
- **Marts Layer:** business-ready models

## Key Models

### Dimensional Model
- `dim_users`: user-level attributes and revenue segmentation

### Fact Models
- `fct_revenue_by_country`: revenue aggregation by geography
- `fct_user_events`: event-level engagement metrics
- `fct_payments_incremental`: incremental processing example

### Mart Model
- `mart_user_360`: unified user analytics view combining revenue and engagement

## Data Quality
Implemented dbt tests:
- unique constraints on primary keys
- not_null checks on critical fields
- referential integrity between users, payments, and events

## Business Questions Answered
- Which countries generate the most revenue?
- Which users are high value vs low value?
- How do user behaviors differ by acquisition channel?
- What is the relationship between engagement and revenue?

## How to Run
```bash
dbt seed
dbt run
dbt test
dbt docs generate
dbt docs serve

