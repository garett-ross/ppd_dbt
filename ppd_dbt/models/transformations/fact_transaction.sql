select 
utr as transaction_id,
price,
date_of_transfer,
{{create_id(['property_type'])}} AS property_type_id,
old_new,
duration,
{{create_id(['paon','saon','postcode','street','locality','town_city','district','county'])}} AS address_id,
{{create_id(['locality','town_city','district','county'])}} AS locality_id,
{{create_id(['town_city','district','county'])}} AS town_city_id,
{{create_id(['district','county'])}} AS district_id,
{{create_id(['county'])}} AS county_id
from {{ref('stg_ppd')}}