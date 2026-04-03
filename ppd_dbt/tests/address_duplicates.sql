select *
from {{ref('dim_address')}}
where address_id in (
    select address_id
    from {{ref('dim_address')}}
    group by address_id
    having count(*) > 1
)