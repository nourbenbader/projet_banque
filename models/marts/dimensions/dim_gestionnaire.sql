{{ config(materialized='table') }}

select
    row_number() over () as sk_gestionnaire,   -- PK

    gestionnaire_id,
    nom_gestionnaire,
    agence_id,
    agence_utilisateur,
    email

from {{ ref('stg_bkgestionnaire') }}