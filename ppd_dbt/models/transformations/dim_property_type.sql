select distinct
{{create_id(['property_type'])}} AS property_type_id,
{{clean_field('property_type')}} AS property_type
from {{ref('stg_ppd')}}