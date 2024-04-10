{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
            "DEPARTMENT_PRECOG_KEY" AS "Department Precog Key"
            ,"EXTERNALID_DEPARTMENT" AS "External ID Department"
            ,"FULLNAME_DEPARTMENT" AS "Full Name Department"
            ,"ID_DEPARTMENT" AS "ID Department"
            ,"INCLUDECHILDREN_DEPARTMENT" AS "Include Children Department"
            ,"ISINACTIVE_DEPARTMENT" AS "Is Inactive Department"
            ,"LASTMODIFIEDDATE_DEPARTMENT" AS "Last Modified Date Department"
            ,"NAME_DEPARTMENT" AS "Name Department"
            ,"PRECOG_DELTA_KEY_DEPARTMENT" AS "Precog Delta Key Department"
            ,"PRECOG_DELTA_VERSION_DEPARTMENT" AS "Precog Delta Version Department"
            ,"SUBSIDIARY_DEPARTMENT" AS "Subsidiary Department"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.DEPARTMENT
)

SELECT *
FROM source
