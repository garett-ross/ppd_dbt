{% macro create_id(columns) %}
    md5(
     {%- for col in columns -%}
        lower(trim(coalesce({{ col }}, '-')))
        {%- if not loop.last %} || '|' || {% endif -%}
    {%- endfor -%}
    )
{% endmacro %}