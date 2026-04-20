select
    trim(replace("CTAB", '"', '')) as ctab,
    trim(replace("CACC", '"', '')) as code,
    trim(replace("LIB1", '"', '')) as libelle
from {{ source('tap_csv', 'stg_bknom') }}