{{ config(materialized='table') }}
{{ config(materialized='table') }}

select
    row_number() over () as sk_pack,

    cpack as code_pack,
    lib as libelle_pack,
    tcli as type_pack,

    case 
        when ven = 'O' then 1
        when ven = 'N' then 0
        else null
    end as est_actif

from {{ ref('stg_bkpack') }}