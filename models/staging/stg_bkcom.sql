{{ config(materialized='view') }}

select
    trim(replace("NCP", '"', '')) as ncp,
    trim(replace("CLI", '"', '')) as cli,
    trim(replace("DEV", '"', '')) as dev,
    trim(replace("CHA", '"', '')) as cha,
    trim(replace("DOU", '"', '')) as dou,
    trim(replace("DFE", '"', '')) as dfe,
    trim(replace("SDE", '"', '')) as sde,
    trim(replace("CPRO", '"', '')) as cpro

from {{ source('tap_csv', 'stg_bkcom') }}