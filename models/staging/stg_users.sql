SELECT
    user_id,
    signup_date,
    country,
    acquisition_channel
FROM {{ source('raw', 'users') }}
