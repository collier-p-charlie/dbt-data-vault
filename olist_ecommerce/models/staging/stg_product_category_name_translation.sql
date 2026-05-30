SELECT
    product_category_name::VARCHAR         AS category_name,
    product_category_name_english::VARCHAR AS category_name_eng
FROM
    {{ source('olist', 'product_category_name_translation') }}
