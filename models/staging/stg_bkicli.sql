{{ config(materialized='view') }}

select
    trim(replace("CLI", '"', '')) as cli,
    trim(replace("IDEN", '"', '')) as iden,
    trim(replace("VALA", '"', '')) as vala

from {{ source('tap_csv', 'stg_bkicli') }}