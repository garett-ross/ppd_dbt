{% macro clean_field(column) %}

    regexp_replace(upper(trim(coalesce({{ column }}, ''))), '[^a-zA-Z0-9 ]', '')

{% endmacro %}