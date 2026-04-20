with source as (

    select
        "CLI" as cli,
        "CPRO" as cpro,
        "CPACK" as cpack,
        "RSOU" as rsou,
        "MODU" as modu,
        "TDOS" as tdos,
        "NDOS" as ndos,
        "AGE" as age,
        "DEV" as dev,
        "NCP" as ncp,
        "DDSOU" as ddsou,
        "DFSOU" as dfsou,
        "UTSOU" as utsou,
        "UTI" as uti,
        "DOU" as dou,
        "DMO" as dmo
    from {{ source('tap_csv', 'stg_bkprdcli') }}

),

cleaned as (

    select
        -- 🔑 IDs
        trim(replace(cli, '"', '')) as client_id,
        trim(replace(cpro, '"', '')) as produit_id,
        trim(replace(cpack, '"', '')) as pack_id,
        trim(replace(rsou, '"', '')) as souscription_id,

        -- ⚙️ module
        case 
            when modu = 'EBK' then 'E-Banking'
            when modu = 'MON' then 'Monétique'
            when modu = 'ASS' then 'Assurance'
            when modu = 'SMS' then 'SMS Banking'
            when modu = 'CDT' then 'Crédit'
            when modu = 'VRT' then 'Virement'
            else 'Autre'
        end as module,

        -- 📂 type dossier
        case 
            when tdos = '001' then 'Crédit'
            when tdos = '004' then 'Épargne'
            when tdos = '005' then 'Compte courant'
            else 'Autre'
        end as type_dossier,

        trim(replace(ndos, '"', '')) as numero_dossier,

        -- 🏦 agence
        trim(replace(age, '"', '')) as agence_id,

        -- 💱 devise
        case 
            when dev = '788' then 'TND'
            when dev = '978' then 'EUR'
            when dev = '840' then 'USD'
            else 'Autre'
        end as devise,

        -- 💳 compte
        trim(replace(ncp, '"', '')) as compte_id,

        -- 📅 dates
        to_date(ddsou, 'DD/MM/YYYY') as date_debut_souscription,
        to_date(dfsou, 'DD/MM/YYYY') as date_fin_souscription,

        -- 👤 utilisateurs
        trim(replace(utsou, '"', '')) as user_creation,
        trim(replace(uti, '"', '')) as user_modification,

        -- 📅 audit
        to_date(dou, 'DD/MM/YYYY') as date_creation,
        to_date(dmo, 'DD/MM/YYYY') as date_modification

    from source

)

select * from cleaned