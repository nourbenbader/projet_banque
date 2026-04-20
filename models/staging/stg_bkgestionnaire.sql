with source as (

    select
        "AGE" as age,
        "GES" as ges,
        "NOM" as nom,
        "AGE_UTI" as age_uti,
        "EMAIL" as email
    from {{ source('tap_csv', 'stg_bkgestionnaire') }}

),

cleaned as (

    select
        -- 🔗 agence
        trim(replace(age, '"', '')) as agence_id,

        -- 🔑 gestionnaire
        trim(replace(ges, '"', '')) as gestionnaire_id,

        -- 👤 nom (masqué)
        trim(replace(nom, '"', '')) as nom_gestionnaire,

        -- 🏢 agence utilisateur
        trim(replace(age_uti, '"', '')) as agence_utilisateur,

        -- 📧 email (masqué)
        trim(replace(email, '"', '')) as email

    from source

)

select * from cleaned