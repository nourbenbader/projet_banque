
{{ config(materialized='view') }}

select
    trim(replace("CPRO", '"', '')) as cpro,
    trim(replace("LIB", '"', '')) as lib_produit,
    trim(replace("CGAM", '"', '')) as cgam,
    trim(replace("ATT", '"', '')) as att,
    trim(replace("TCLI", '"', '')) as tcli,
    trim(replace("DVD", '"', '')) as dvd,
    trim(replace("DVF", '"', '')) as dvf,
    trim(replace("MODU", '"', '')) as modu

from {{  source('tap_csv', 'stg_bkprod') }}