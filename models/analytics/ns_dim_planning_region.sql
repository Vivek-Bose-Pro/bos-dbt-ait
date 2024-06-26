{{config(enabled=true)}}

WITH source AS (
    SELECT 
         r."Internal ID"
        ,r."Custom Form Internal ID"
        ,r."Custom Form Name"
        ,r."External ID"
        ,r."Is Inactive"
        ,r."Name"
        ,r."Owner Internal ID"
        ,r."Owner Name"
        ,CASE 
        WHEN r."Parent Level 1" IS NULL THEN r."Name"
        ELSE r."Parent Level 1"
        END AS "Parent Level 1"
        ,CASE 
        WHEN r."Parent Level 1 Internal ID" IS NULL THEN r."Internal ID"
        ELSE r."Parent Level 1 Internal ID"
        END AS "Parent Level 1 Internal ID"
        ,CASE 
        WHEN r."Parent Level 2" IS NULL AND r."Parent Level 1" IS NULL THEN r."Name"
        WHEN r."Parent Level 2" IS NULL THEN r."Parent Level 1" 
        ELSE r."Parent Level 2"
        END AS "Parent Level 2"
        ,CASE 
        WHEN r."Parent Level 2 Internal ID" IS NULL AND r."Parent Level 1 Internal ID" IS NULL THEN r."Internal ID"
        WHEN r."Parent Level 2 Internal ID" IS NULL THEN r."Parent Level 1 Internal ID" 
        ELSE r."Parent Level 2 Internal ID"
        END AS "Parent Level 2 Internal ID"
        ,r."Parent Internal ID"
        ,r."Parent Name"
    FROM {{ ref('stg_ns_planning_region') }} r
)

SELECT *
FROM source