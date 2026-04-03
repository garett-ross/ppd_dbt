select distinct
{{create_id(['county'])}} AS county_id,
{{clean_field('county')}} AS county
from {{ref('stg_ppd')}}