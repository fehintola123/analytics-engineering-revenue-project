SELECT
    event_id,
    user_id,
    event_type
FROM {{ source('raw', 'events') }}
