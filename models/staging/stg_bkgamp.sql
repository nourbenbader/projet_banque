{{ config(materialized='view') }}

select
    trim(replace("CGAM", '"', '')) as cgam,
    trim(replace("LIB", '"', '')) as lib_gamme


from {{ source('tap_csv', 'stg_bkgamp') }}

