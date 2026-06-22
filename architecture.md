Seeds (users, payments, events)
        ↓
Sources Layer (dbt sources)
        ↓
Staging Layer (cleaned data)
        ↓
Intermediate Logic (joins & aggregations)
        ↓
Marts Layer
   ├── dim_users
   ├── fct_revenue_by_country
   ├── fct_user_events
   └── mart_user_360
