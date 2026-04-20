{% macro audit_table(model_name, pk_column) %}

SELECT
    '{{ model_name }}' AS table_name,
    COUNT(*) AS total_rows,

    COUNT(*) FILTER (WHERE {{ pk_column }} IS NULL) AS null_pk,

    COUNT(*) - COUNT(DISTINCT {{ pk_column }}) AS duplicates,

    CURRENT_TIMESTAMP AS audit_timestamp

FROM {{ ref(model_name) }}

{% endmacro %}