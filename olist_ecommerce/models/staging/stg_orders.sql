SELECT
    order_id::VARCHAR                        AS id,
    customer_id::VARCHAR                     AS customer_id,
    order_status::VARCHAR                    AS status,
    order_purchase_timestamp::TIMESTAMP      AS purchase_ts,
    order_approved_at::TIMESTAMP             AS approved_ts,
    order_delivered_carrier_date::TIMESTAMP  AS delivered_carrier_ts,
    order_delivered_customer_date::TIMESTAMP AS delivered_customer_ts,
    order_estimated_delivery_date::DATE      AS estimated_delivery_date
FROM
    {{ source('olist', 'orders') }}
