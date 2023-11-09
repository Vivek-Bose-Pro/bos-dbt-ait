{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "KnowledgeArticleCategoryId" AS "Knowledge Article Category ID"
        ,"CategoryId" AS "Category ID"
        ,"KnowledgeArticleId" AS "Knowledge Article ID"
        ,"VersionNumber" AS "Version Number"
    FROM BOS_DB.CRM_RAW."crm_KnowledgeArticlesCategories"
)

SELECT *
FROM source