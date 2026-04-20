{{ config(materialized='table') }}

select
    -- 🔑 Primary Key (surrogate key)
    {{ dbt_utils.generate_surrogate_key([
        'p.client_id',
        'p.compte_id',
        'p.agence_id',
        'p.date_debut_souscription'
    ]) }} as fact_id,

    -- clés
    c.client_id,
    co.compte_id,
    a.agence_id,
    pr.sk_produit,
    pa.sk_pack,
    d.sk_date,

    -- mesures
    p.date_debut_souscription,
    p.date_fin_souscription,
    p.module

from {{ ref('stg_bkprdcli') }} p

left join {{ ref('dim_client') }} c
    on p.client_id = c.client_id

left join {{ ref('dim_compte') }} co
    on p.compte_id = co.compte_id

left join {{ ref('dim_agence') }} a
    on p.agence_id = a.agence_id

left join {{ ref('dim_produit') }} pr
    on co.produit_code = pr.code_produit

left join {{ ref('dim_pack') }} pa
    on p.pack_id = pa.code_pack

left join {{ ref('dim_date') }} d
    on p.date_debut_souscription = d.date_complete