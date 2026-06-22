SELECT
    user_id,
    event_type,
    COUNT(*) AS event_count
FROM {{ source('raw', 'events') }}
GROUP BY user_id, event_type
