SELECT
    payment_id,
    user_id,
    amount
FROM {{ source('raw', 'payments') }}
