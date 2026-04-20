{{ config(materialized='view') }}
SELECT
    TRIM(REPLACE("AGE", '"', '')) AS age,
    TRIM(REPLACE("LIB", '"', '')) AS lib

from {{ source('tap_csv', 'stg_bkage') }}