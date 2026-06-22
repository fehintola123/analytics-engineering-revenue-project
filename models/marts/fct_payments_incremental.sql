{{
    config(
        materialized='incremental',
        unique_key='payment_id'
    )
}}

SELECT
    payment_id,
    user_id,
    amount

FROM {{ ref('stg_payments') }}

