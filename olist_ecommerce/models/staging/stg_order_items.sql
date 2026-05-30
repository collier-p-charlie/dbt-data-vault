SELECT
    order_id::VARCHAR              AS order_id,
    order_item_id::SMALLINT        AS order_item_id,
    product_id::VARCHAR            AS product_id,
    seller_id::VARCHAR             AS seller_id,
    shipping_limit_date::TIMESTAMP AS shipping_limit_ts,
    price::DECIMAL(10, 2)          AS price,
    freight_value::DECIMAL(10, 2)  AS freight_value
FROM
    {{ source('olist', 'order_items') }}
