select 
    column00 AS utr,
    column01::INTEGER AS price,
    column02::DATE AS date_of_transfer,
    column03 AS postcode,
    column04 AS property_type,
    column05 AS old_new,
    column06 AS duration,
    column07 AS paon,
    column08 AS saon,
    column09 AS street,
    column10 AS locality,
    column11 AS town_city,
    column12 AS district,
    column13 AS county,
    column14 AS ppd_category_type,
    column15 AS record_status
from read_csv('pp_complete.csv', header=false) -- ref does't work here because FROM = function