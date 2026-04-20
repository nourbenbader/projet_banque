{{ config(materialized='table') }}

select
    row_number() over () as sk_utilisateur,

    cuti as code_utilisateur,
    lib as libelle_utilisateur,
    ges as code_gestionnaire_lie,
    cge as code_portefeuille,
    age as agence,
    email

from {{ ref('stg_evuti') }}