{% macro clean_event_device(column) %}
CASE
    WHEN {{ column }} LIKE '%tablet%' OR {{ column }} LIKE '%pad%' THEN 'tablet'
    WHEN {{ column }} LIKE '%phone%' OR {{ column }} LIKE '%mob%' then 'mobile'
    WHEN {{ column }} LIKE '%web%' OR {{ column }} LIKE '%desk%' then 'desktop'
    WHEN {{ column }} LIKE '%tv%' OR {{ column }} LIKE '%telev%' then 'TV'
    ELSE 'invalid_device'
END
{% endmacro %}
