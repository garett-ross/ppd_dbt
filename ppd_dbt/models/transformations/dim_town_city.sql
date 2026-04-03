select distinct
{{create_id(['town_city','district','county'])}} AS town_city_id,
{{clean_field('town_city')}} AS town_city,
{{create_id(['district','county'])}} AS district_id,
{{create_id(['county'])}} AS county_id
from {{ref('stg_ppd')}}