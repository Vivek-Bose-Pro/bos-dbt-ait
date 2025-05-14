{{config(enabled=false)}}

WITH source AS (
    SELECT 
        "Classification Internal ID"
        ,"Classification External ID"
        ,"Include Children"
        ,"Is Inactive"
        ,"Name"
        ,LEFT("NSPB Alias", 2) AS "NSPB Alias Level"
        ,"NSPB Alias"
        ,"Parent Internal ID"
        ,"Parent Name"
    FROM {{ ref('stg_ns_classification') }}
)

SELECT *
    ,CASE
        WHEN "NSPB Alias Level" = 'L1' THEN 'Company'
        WHEN "NSPB Alias Level" = 'L2' THEN 'Product Business'
        WHEN "NSPB Alias Level" = 'L3' THEN 'Product Category'
        WHEN "NSPB Alias Level" = 'L4' THEN 'Product Group'
        WHEN "NSPB Alias Level" = 'L5' THEN 'Product Line'
        WHEN "NSPB Alias Level" = 'L6' THEN 'Model Grouping'
    END AS "Reporting Level Name"
FROM source