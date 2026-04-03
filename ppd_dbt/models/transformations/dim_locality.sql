select distinct
{{create_id(['locality','town_city','district','county'])}} AS locality_id,
{{clean_field('locality')}} AS locality,
{{create_id(['town_city','district','county'])}} AS town_city_id,
{{create_id(['district','county'])}} AS district_id,
{{create_id(['county'])}} AS county_id
from {{ref('stg_ppd')}}