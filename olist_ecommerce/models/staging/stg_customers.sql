SELECT
    customer_id::VARCHAR              AS id,
    customer_unique_id::VARCHAR       AS unique_id,
    customer_zip_code_prefix::VARCHAR AS zip_code_prefix,
    customer_city::VARCHAR            AS city,
    customer_state::VARCHAR           AS state
FROM
    {{ source('olist', 'customers') }}
