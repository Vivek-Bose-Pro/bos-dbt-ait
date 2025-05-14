{{config(enabled=true)}}

WITH source AS (
    SELECT 
        *
        ,CONCAT("Previous Document",'_',"Previous Line") AS "Previous Transaction Line Key"
        ,CONCAT("Next Document",'_',"Next Line") AS "Next Transaction Line Key"
    FROM {{ ref('stg_ns_ad_previous_transaction_line_link') }}
)

SELECT *
FROM source
ORDER BY "Previous Document" ASC
