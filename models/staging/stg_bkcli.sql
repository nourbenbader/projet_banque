{{ config(materialized='view') }}

select
    trim(replace("CLI", '"', '')) as cli,
    trim(replace("NOM", '"', '')) as nom,
    trim(replace("PRE", '"', '')) as prenom,
    trim(replace("TCLI", '"', '')) as type_client,
    trim(replace("SEXT", '"', '')) as sexe,
    trim(replace("DNA", '"', '')) as date_naissance,
    trim(replace("VILN", '"', '')) as viln,
    trim(replace("SIT", '"', '')) as situation_familiale,
    trim(replace("AGE", '"', '')) as age,
    trim(replace("GES", '"', '')) as ges,
    trim(replace("SEG", '"', '')) as seg,
    trim(replace("SEC", '"', '')) as sec,
    trim(replace("NAT", '"', '')) as nationalite,
    trim(replace("RES", '"', '')) as res,
    trim(replace("UTIC", '"', '')) as utic,
    trim(replace("UTI", '"', '')) as uti,
    trim(replace("DOU", '"', '')) as date_ouverture_fiche,
    trim(replace("DMO", '"', '')) as dmo

from {{ source('tap_csv', 'stg_bkcli') }}


