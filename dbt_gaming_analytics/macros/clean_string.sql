{% macro clean_string(column) %}
LOWER(
    TRIM(
        REGEXP_REPLACE({{ column }}, '[^a-zA-Z0-9 ]', '')
    )
)
{% endmacro %}
