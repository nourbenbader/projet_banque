{{ config(materialized='table') }}

with

clients as (

    
    
    select
    
    CLI as cli,   -- ✅ on garde

    {{ dbt_utils.generate_surrogate_key(['CLI']) }} as sk_client,

    nom,
    prenom,
    type_client,
    sexe,
    date_naissance,
    viln,
    situation_familiale,
    seg,
    sec,
    utic,
    uti,
    date_ouverture_fiche,
    dmo
from {{ ref('stg_bkcli') }}
),

bkicli_pivot as (

    select
        cli,
        max(case when iden = 'SEGMENCLTP' then vala end) as seg_code_p,
        max(case when iden = 'SEGMECLITS' then vala end) as seg_code_s,
        max(case when iden = 'SOUSEGCLIP' then vala end) as sousseg_code_p,
        max(case when iden = 'SOUSEGCLIS' then vala end) as sousseg_code_s
    from {{ ref('stg_bkicli') }}
    where vala is not null
    group by cli

),

nomenclature as (

    select
        cast(ctab as varchar)        as ctab,
        trim(cast(code as varchar))  as code,
        libelle
    from {{ ref('stg_bknom') }}

),

seg_libelle as (
    select code, libelle from nomenclature where ctab = '771'
),

seg_libelle_long as (
    select code, libelle from nomenclature where ctab = '772'
),

sousseg_libelle as (
    select code, libelle from nomenclature where ctab = '774'
),

sousseg_libelle_long as (
    select code, libelle from nomenclature where ctab = '775'
)

select

    -- CLI
    lpad(cast(c.cli as varchar), 7, '0')          as client_id,

    -- NOM
    nullif(trim(c.nom), '')                       as nom,

    -- PRE
    nullif(trim(c.prenom), '')                    as prenom,

    -- TCLI
    case c.type_client::text
        when '1' then 'Particulier'
        when '2' then 'Entreprise'
        when '3' then 'Association'
        else 'Autre'
    end                                           as type_client,

    -- SEXT
    case c.sexe
        when 'M' then 'Homme'
        when 'F' then 'Femme'
        else 'Non renseigné'
    end                                           as sexe,

    -- DNA
    to_date(c.date_naissance, 'DD/MM/YYYY')       as date_naissance,

    -- VILN
    nullif(trim(c.viln), '')                      as ville_naissance,

    -- SIT
    case c.situation_familiale
        when 'C' then 'Célibataire'
        when 'M' then 'Marié(e)'
        when 'D' then 'Divorcé(e)'
        when 'V' then 'Veuf/Veuve'
        else 'Non renseigné'
    end                                           as situation_familiale,

    -- SEG
    coalesce(
        sl_p.libelle,
        sl_s.libelle,
        case c.seg::text
            when '1' then 'Particulier'
            when '2' then 'Professionnel'
            when '3' then 'Association / PME'
            when '4' then 'Entreprise'
            else cast(c.seg as varchar)
        end
    )                                             as segment_client,

    -- SOUS-SEG
    coalesce(
        ssl_p.libelle,
        ssl_s.libelle,
        bi.sousseg_code_p,
        bi.sousseg_code_s
    )                                             as sous_segment,

    -- SEC
    coalesce(
        sec_nom.libelle,
        cast(c.sec as varchar)
    )                                             as secteur_activite,

    -- UTIC
    cast(c.utic as varchar)                       as agence_code,

    -- DOU
    to_date(c.date_ouverture_fiche, 'DD/MM/YYYY') as date_ouverture,

    -- DMO
    to_date(c.dmo, 'DD/MM/YYYY')                 as date_derniere_modif

from clients c

left join bkicli_pivot bi
    on bi.cli = c.cli

left join seg_libelle           sl_p   on sl_p.code  = bi.seg_code_p
left join seg_libelle_long      sl_s   on sl_s.code  = bi.seg_code_s

left join sousseg_libelle       ssl_p  on ssl_p.code = bi.sousseg_code_p
left join sousseg_libelle_long  ssl_s  on ssl_s.code = bi.sousseg_code_s

left join nomenclature          sec_nom
    on  sec_nom.ctab = '94'
    and sec_nom.code = cast(c.sec as varchar)