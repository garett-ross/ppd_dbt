select distinct
{{create_id(['district','county'])}} AS district_id,
{{clean_field('district')}} AS district,
{{create_id(['county'])}} AS county_id
from {{ref('stg_ppd')}}