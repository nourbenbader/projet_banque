{{ config(materialized='view') }}

select
    trim(replace("CHA", '"', '')) as cha,
    trim(replace("LIB", '"', '')) as lib

from {{ source('tap_csv', 'stg_bkchap') }}