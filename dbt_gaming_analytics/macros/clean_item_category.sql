{% macro clean_item_category(column) %}
CASE
    WHEN {{ column }} LIKE '%arm%' then 'armor'
    WHEN {{ column }} LIKE '%bund%' then 'bundle'
    WHEN {{ column }} LIKE '%metic%' then 'cosmetic'
    WHEN {{ column }} LIKE '%emote%' then 'emote'
    WHEN {{ column }} LIKE '%w%pon' then 'weapon'
    WHEN {{ column }} LIKE '%m%nt' then 'mount'
    WHEN {{ column }} LIKE '%c%sumable%' then 'consumable'
    ELSE 'invalid_item_category'
END
{% endmacro %}
