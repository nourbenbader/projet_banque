{{ config(materialized='view') }}

select
    trim(replace("CUTI", '"', '')) as cuti,
    trim(replace("LIB", '"', '')) as lib,
    trim(replace("GES", '"', '')) as ges,
    trim(replace("CGE", '"', '')) as cge,
    trim(replace("AGE", '"', '')) as age,
    trim(replace("EMAIL", '"', '')) as email

from {{ source('tap_csv', 'stg_evuti') }}

