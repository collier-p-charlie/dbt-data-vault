SELECT
    geolocation_zip_code_prefix::VARCHAR AS zip_code_prefix,
    geolocation_lat::DOUBLE              AS lat,
    geolocation_lng::DOUBLE              AS lng,
    geolocation_city::VARCHAR            AS city,
    geolocation_state::VARCHAR           AS state
FROM
    {{ source('olist', 'geolocation') }}
