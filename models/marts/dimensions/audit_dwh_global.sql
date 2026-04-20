{{ config(materialized='table') }}

WITH

-- 🔹 FACT
fact_souscription AS (
    SELECT
        'fact_souscription' AS table_name,

        COUNT(*) AS total_rows,

        COUNT(*) FILTER (WHERE client_id IS NULL) AS null_pk,
        COUNT(*) FILTER (WHERE compte_id IS NULL) AS null_fk,

        0 AS duplicates,

        COUNT(*) FILTER (
            WHERE date_fin_souscription < date_debut_souscription
        ) AS invalid_values,

        CURRENT_TIMESTAMP AS audit_timestamp

    FROM {{ ref('fact_souscription') }}
),

-- 🔹 DIM CLIENT
dim_client AS (
    SELECT
        'dim_client',

        COUNT(*),

        COUNT(*) FILTER (WHERE client_id IS NULL),
        0,

        COUNT(*) - COUNT(DISTINCT client_id),

        0,

        CURRENT_TIMESTAMP

    FROM {{ ref('dim_client') }}
),

-- 🔹 DIM COMPTE
dim_compte AS (
    SELECT
        'dim_compte',
        COUNT(*),
        COUNT(*) FILTER (WHERE compte_id IS NULL),
        0,
        COUNT(*) - COUNT(DISTINCT compte_id),
        0,
        CURRENT_TIMESTAMP
    FROM {{ ref('dim_compte') }}
),

-- 🔹 DIM AGENCE
dim_agence AS (
    SELECT
        'dim_agence',
        COUNT(*),
        COUNT(*) FILTER (WHERE agence_id IS NULL),
        0,
        COUNT(*) - COUNT(DISTINCT agence_id),
        0,
        CURRENT_TIMESTAMP
    FROM {{ ref('dim_agence') }}
),

-- 🔹 DIM PRODUIT
dim_produit AS (
    SELECT
        'dim_produit',
        COUNT(*),
        COUNT(*) FILTER (WHERE sk_produit IS NULL),
        0,
        COUNT(*) - COUNT(DISTINCT sk_produit),
        0,
        CURRENT_TIMESTAMP
    FROM {{ ref('dim_produit') }}
),

-- 🔹 DIM PACK
dim_pack AS (
    SELECT
        'dim_pack',
        COUNT(*),
        COUNT(*) FILTER (WHERE sk_pack IS NULL),
        0,
        COUNT(*) - COUNT(DISTINCT sk_pack),
        0,
        CURRENT_TIMESTAMP
    FROM {{ ref('dim_pack') }}
),

-- 🔹 DIM DATE
dim_date AS (
    SELECT
        'dim_date',
        COUNT(*),
        COUNT(*) FILTER (WHERE sk_date IS NULL),
        0,
        COUNT(*) - COUNT(DISTINCT sk_date),
        0,
        CURRENT_TIMESTAMP
    FROM {{ ref('dim_date') }}
)

-- 🔥 UNION FINAL
SELECT * FROM fact_souscription
UNION ALL SELECT * FROM dim_client
UNION ALL SELECT * FROM dim_compte
UNION ALL SELECT * FROM dim_agence
UNION ALL SELECT * FROM dim_produit
UNION ALL SELECT * FROM dim_pack
UNION ALL SELECT * FROM dim_date