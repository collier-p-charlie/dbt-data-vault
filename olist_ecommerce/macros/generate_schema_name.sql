{% macro generate_schema_name(custom_schema_name, node) -%}
    {# if not used, default will set schema as {{ target.schema }} ~ '_' ~ {{ customer_schema_name }} #}

    {%- if custom_schema_name is none -%}
        {{ target.schema }}
    {%- else -%}
        {{ custom_schema_name | trim }}
    {%- endif -%}
{%- endmacro %}
