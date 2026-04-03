select distinct
{{create_id(['paon','saon','postcode','street','locality','town_city','district','county'])}} AS address_id,
{{clean_field('paon')}} AS paon,
{{clean_field('saon')}} AS saon,
{{clean_field('postcode')}} AS postcode,
{{clean_field('street')}} AS street,
{{clean_field('locality')}} AS locality,
{{clean_field('town_city')}} AS town_city,
{{clean_field('district')}} AS district,
{{clean_field('county')}} AS county
from {{ref('stg_ppd')}}