{{ config(materialized='table') }}

with dates as (

    select 
        generate_series(
            '2010-01-01'::date,
            '2026-04-30'::date,
            interval '1 day'
        )::date as date_complete

)

select

    to_char(date_complete, 'YYYYMMDD')::int as sk_date,

    date_complete,

    extract(year from date_complete) as annee,

    extract(quarter from date_complete) as trimestre,

    extract(month from date_complete) as mois,

    trim(to_char(date_complete, 'Month')) as nom_mois,

    extract(week from date_complete) as semaine,

    extract(day from date_complete) as jour,

    extract(isodow from date_complete) as jour_semaine,

    trim(to_char(date_complete, 'Day')) as nom_jour,

    case 
        when extract(isodow from date_complete) in (6,7) then 0
        else 1
    end as est_jour_ouvre

from dates