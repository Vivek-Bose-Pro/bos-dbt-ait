{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "LanguageLocaleId" AS "Language Locale ID"
        ,"Code" AS "Code"
        ,"Language" AS "Language"
        ,"Language Status Code" AS "Language Status Code"
        ,"Locale ID" AS "Locale ID"
        ,"Name" AS "Name"
        ,"Organization_Id" AS "Organization ID"
        ,"Organization_LogicalName" AS "Organization Logical Name"
        ,"Organization_Name" AS "Organization Name"
        ,"Region" AS "Region"
        ,"State Code" AS "State Code"
        ,"VersionNumber" AS "Version Number"
    FROM BOS_DB.CRM_RAW."crm_LanguageLocale"
)

SELECT *
FROM source