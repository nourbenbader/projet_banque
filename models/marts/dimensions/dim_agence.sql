{{ config(materialized='table') }}

select
    row_number() over () as sk_agence,   -- ✅ PK technique

    age as agence_id,                   -- clé métier
    lib as agence_nom

from {{ ref('stg_bkage') }}