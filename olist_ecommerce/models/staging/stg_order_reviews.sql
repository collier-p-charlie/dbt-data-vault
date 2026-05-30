SELECT
    review_id::VARCHAR                 AS review_id,
    order_id::VARCHAR                  AS order_id,
    review_score::SMALLINT             AS review_score,
    review_comment_title::VARCHAR      AS review_comment_title,
    review_comment_message::VARCHAR    AS review_comment_message,
    review_creation_date::DATE         AS review_creation_date,
    review_answer_timestamp::TIMESTAMP AS review_answer_timestamp
FROM
    {{ source('olist', 'order_reviews') }}
