{{ config(materialized='table') }}

select
    row_number() over () as sk_produit,

    p.cpro as code_produit,
    p.lib_produit as libelle_produit,

    p.cgam as code_gamme,
    g.lib_gamme as libelle_gamme,

    p.att as attribut_produit,
    p.tcli as type_client_cible,

 
    p.modu as module

from {{ ref('stg_bkprod') }} p

left join {{ ref('stg_bkgamp') }} g
    on p.cgam = g.cgam