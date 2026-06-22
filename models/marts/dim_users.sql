WITH users AS (
    SELECT *
    FROM stg_users
),

payments AS (
    SELECT
        user_id,
        COUNT(*) AS payment_count,
        SUM(amount) AS total_revenue
    FROM stg_payments
    GROUP BY user_id
)

SELECT
    u.user_id,
    u.signup_date,
    u.country,
    u.acquisition_channel,

    COALESCE(p.payment_count, 0) AS payment_count,
    COALESCE(p.total_revenue, 0) AS total_revenue,

    CASE 
        WHEN COALESCE(p.total_revenue, 0) = 0 THEN 'non_paying_user'
        WHEN p.total_revenue < 100 THEN 'low_value_user'
        ELSE 'high_value_user'
    END AS user_segment

FROM users u
LEFT JOIN payments p
    ON u.user_id = p.user_id
