{{ config(materialized='table') }}

with comptes as (

    select
    row_number() over () as sk_compte,
        trim(ncp) as ncp,
        trim(cli) as cli,
        trim(dev) as dev,
        trim(cha) as cha,
        trim(dou) as dou,
        trim(dfe) as dfe,
        trim(sde) as sde,
        trim(cpro) as cpro
    from {{ ref('stg_bkcom') }}

),

chapitre as (

    select
        trim(cha) as cha,
        trim(lib) as chapitre_libelle
    from {{ ref('stg_bkchap') }}

)

select

    -- 🔑 PK
    c.ncp as compte_id,

    -- 🔗 FK
    c.cli as client_id,

    -- 📂 chapitre
    ch.chapitre_libelle,

    -- 💰 devise (ISO mapping correct)
    case 
        when c.dev = '788' then 'Dinar Tunisien'
        when c.dev = '840' then 'Dollar'
        when c.dev = '978' then 'Euro'
        else 'Autre'
    end as devise,

    -- produit
    c.cpro as produit_code,

    -- 📅 date ouverture
    case 
        when c.dou is not null and c.dou <> '' 
        then to_date(c.dou, 'DD/MM/YYYY')
    end as date_ouverture,

    -- 📅 date fermeture (✅ CORRECT MÉTIER)
    case 
        when c.dfe is not null and c.dfe <> '' 
        then to_date(c.dfe, 'DD/MM/YYYY')
        else null
    end as date_fermeture,

    -- 📊 statut compte
    case 
        when c.dfe is null or c.dfe = '' then 'Actif'
        else 'Clôturé'
    end as statut_compte,

    -- 💰 solde (corrigé format européen)
    replace(c.sde, ',', '.')::numeric as solde,

    -- 📈 type solde
    case 
        when replace(c.sde, ',', '.')::numeric > 0 then 'Créditeur'
        when replace(c.sde, ',', '.')::numeric < 0 then 'Débiteur'
        else 'Nul'
    end as type_solde

from comptes c

left join chapitre ch
    on c.cha = ch.cha