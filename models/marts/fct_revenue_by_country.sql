WITH payments AS (

    SELECT *
    FROM stg_payments

),

users AS (

    SELECT *
    FROM stg_users

)

SELECT
    u.country,
    COUNT(DISTINCT p.user_id) AS paying_users,
    COUNT(*) AS payment_count,
    SUM(p.amount) AS total_revenue,
    AVG(p.amount) AS avg_payment_amount

FROM payments p
LEFT JOIN users u
    ON p.user_id = u.user_id

GROUP BY u.country
