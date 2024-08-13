{{config(enabled=true)}}

WITH source AS (
    SELECT 
        "Classification Precog Key"
        ,LEFT("NSPB Alias", 2) AS "NSPB Alias Level"
        ,"NSPB Alias"
        ,"External ID"
        ,"Full Name"
        ,"ID"
        ,"Include Children"
        ,"Is Inactive"
        ,"Last Modified Date"
        ,"Name"
        ,"Parent"
        ,"Precog Delta Key"
        ,"Precog Delta Version"
        ,"Subsidiary"
    FROM {{ ref('stg_ns_ad_classification') }}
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