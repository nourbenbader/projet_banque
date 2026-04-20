{{ config(materialized='view') }} 
select 
trim("CLI") as cli,
trim("CPRO") as cpro,
 trim("CPACK") as cpack, 
 trim("NCP") as ncp,
trim("DEV") as dev,
   trim("DDSOU") as ddsou,
    trim("DFSOU") as dfsou, 
    trim("DOU") as dou,
     trim("DMO") as dmo 
from {{ source('tap_csv', 'stg_bkdosprt') }}