{{ config(materialized='view') }}

WITH

stg_bkcli AS (
    SELECT
        'stg_bkcli' AS table_name,
        COUNT(*) AS total_rows,
        CURRENT_TIMESTAMP AS audit_timestamp
    FROM {{ ref('stg_bkcli') }}
),

stg_bkcom AS (
    SELECT
        'stg_bkcom',
        COUNT(*),
        CURRENT_TIMESTAMP
    FROM {{ ref('stg_bkcom') }}
),

stg_bkprdcli AS (
    SELECT
        'stg_bkprdcli',
        COUNT(*),
        CURRENT_TIMESTAMP
    FROM {{ ref('stg_bkprdcli') }}
),

stg_bkprod AS (
    SELECT
        'stg_bkprod',
        COUNT(*),
        CURRENT_TIMESTAMP
    FROM {{ ref('stg_bkprod') }}
),

stg_bkpack AS (
    SELECT
        'stg_bkpack',
        COUNT(*),
        CURRENT_TIMESTAMP
    FROM {{ ref('stg_bkpack') }}
),

stg_bkage AS (
    SELECT
        'stg_bkage',
        COUNT(*),
        CURRENT_TIMESTAMP
    FROM {{ ref('stg_bkage') }}
),

stg_bkgamp AS (
    SELECT
        'stg_bkgamp',
        COUNT(*),
        CURRENT_TIMESTAMP
    FROM {{ ref('stg_bkgamp') }}
),

stg_bknom AS (
    SELECT
        'stg_bknom',
        COUNT(*),
        CURRENT_TIMESTAMP
    FROM {{ ref('stg_bknom') }}
),

stg_bkicli AS (
    SELECT
        'stg_bkicli',
        COUNT(*),
        CURRENT_TIMESTAMP
    FROM {{ ref('stg_bkicli') }}
),

stg_evuti AS (
    SELECT
        'stg_evuti',
        COUNT(*),
        CURRENT_TIMESTAMP
    FROM {{ ref('stg_evuti') }}
)

SELECT * FROM stg_bkcli
UNION ALL SELECT * FROM stg_bkcom
UNION ALL SELECT * FROM stg_bkprdcli
UNION ALL SELECT * FROM stg_bkprod
UNION ALL SELECT * FROM stg_bkpack
UNION ALL SELECT * FROM stg_bkage
UNION ALL SELECT * FROM stg_bkgamp
UNION ALL SELECT * FROM stg_bknom
UNION ALL SELECT * FROM stg_bkicli
UNION ALL SELECT * FROM stg_evuti