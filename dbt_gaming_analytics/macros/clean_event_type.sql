{% macro clean_event_type(column) %}
-- Only possible event_type considered for this project are purchase, add_to_cart, page_view, sign_up, login, logout, pageview and search
CASE
    WHEN {{ column }} LIKE '%pur%'   THEN 'purchase'
    WHEN {{ column }} LIKE '%video%' THEN 'view_video'
    WHEN {{ column }} LIKE '%cart%'  THEN 'add_to_cart'
    WHEN {{ column }} LIKE '%log%in%' THEN 'login'
    WHEN {{ column }} LIKE '%log%out%' THEN 'logout'
    WHEN {{ column }} LIKE '%up%' then 'sign_up'
    WHEN {{ column }} LIKE '%vw%' or {{ column }} LIKE '%p%view%' then 'page_view'
    WHEN {{ column }} LIKE '%search%' or {{ column }} LIKE '%src%' then 'page_view'
    ELSE 'invalid_event_type'
END
{% endmacro %}
