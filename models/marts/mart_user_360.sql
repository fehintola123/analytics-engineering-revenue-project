WITH users AS (
    SELECT *
    FROM {{ ref('stg_users') }}
),

payments AS (
    SELECT
        user_id,
        COUNT(*) AS payment_count,
        SUM(amount) AS total_revenue
    FROM {{ ref('stg_payments') }}
    GROUP BY user_id
),

events AS (
    SELECT
        user_id,
        COUNT(*) AS total_events
    FROM {{ ref('fct_user_events') }}
    GROUP BY user_id
)

SELECT
    u.user_id,
    u.signup_date,
    u.country,
    u.acquisition_channel,

    COALESCE(p.payment_count, 0) AS payment_count,
    COALESCE(p.total_revenue, 0) AS total_revenue,
    COALESCE(e.total_events, 0) AS total_events,

    CASE 
        WHEN COALESCE(p.total_revenue, 0) = 0 THEN 'non_paying'
        WHEN p.total_revenue < 200 THEN 'low_value'
        ELSE 'high_value'
    END AS user_segment

FROM users u
LEFT JOIN payments p
    ON u.user_id = p.user_id
LEFT JOIN events e
    ON u.user_id = e.user_id
