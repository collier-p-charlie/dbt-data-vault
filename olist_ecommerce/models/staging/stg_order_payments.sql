SELECT
    order_id::VARCHAR              AS order_id,
    payment_sequential::SMALLINT   AS payment_sequential,
    payment_type::VARCHAR          AS payment_type,
    payment_installments::SMALLINT AS payment_installments,
    payment_value::DECIMAL(10, 2)  AS payment_value
FROM
    {{ source('olist', 'order_payments') }}
