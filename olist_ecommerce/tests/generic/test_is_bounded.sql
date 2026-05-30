{% test is_bounded(model, column_name, min=none, max=none) %}
    {%- if min is none and max is none -%}
        {{ exceptions.raise_compiler_error(
            "is_bounded test on column '" ~ column_name ~ "' requires at least one of min or max to be provided."
        ) }}
    {%- endif -%}

    {{ config(
        severity       = 'error',
        store_failures = true,
        limit          = 1000,
        enabled        = true
    )}}

    SELECT
        {{ column_name }} AS error_column,
        t.*
    FROM
        {{ model }} AS t
    WHERE
        1 = 0
        {% if min is not none -%}
            OR LENGTH(CAST({{ column_name }} AS VARCHAR)) < {{ min }}
        {%- endif %}
        {% if max is not none -%}
            OR LENGTH(CAST({{ column_name }} AS VARCHAR)) > {{ max }}
        {%- endif %}
{% endtest %}
