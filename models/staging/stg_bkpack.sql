

select
    trim(replace("CPACK", '"', '')) as cpack,
    trim(replace("LIB", '"', '')) as lib,
    trim(replace("VEN", '"', '')) as ven,
    trim(replace("TCLI", '"', '')) as tcli

from {{source('tap_csv', 'stg_bkpack') }}

