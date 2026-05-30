SELECT
    product_id::VARCHAR                  AS id,
    product_category_name::VARCHAR       AS category_name,
    product_name_lenght::SMALLINT        AS name_length,
    product_description_lenght::SMALLINT AS description_length,
    product_photos_qty::SMALLINT         AS photos_qty,
    product_weight_g::INTEGER            AS weight_g,
    product_length_cm::SMALLINT          AS length_cm,
    product_height_cm::SMALLINT          AS height_cm,
    product_width_cm::SMALLINT           AS width_cm
FROM
    {{ source('olist', 'products') }}
