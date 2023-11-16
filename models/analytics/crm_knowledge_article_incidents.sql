{{config(enabled=true)}}

WITH source AS (
    SELECT *
    FROM {{ref('stg_crm_knowledge_article_incidents')}}
)

SELECT *
FROM source