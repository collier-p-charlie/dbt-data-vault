SELECT
    seller_id::VARCHAR              AS id,
    seller_zip_code_prefix::VARCHAR AS zip_code_prefix,
    seller_city::VARCHAR            AS city,
    seller_state::VARCHAR           AS state
FROM
    {{ source('olist', 'sellers') }}
