{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
            "DEPARTMENT_PRECOG_KEY" AS "Department Precog Key"
            ,"EXTERNALID_DEPARTMENT" AS "External ID"
            ,"FULLNAME_DEPARTMENT" AS "Full Name"
            ,"ID_DEPARTMENT" AS "ID Department"
            ,"INCLUDECHILDREN_DEPARTMENT" AS "Include Children"
            ,"ISINACTIVE_DEPARTMENT" AS "Is Inactive"
            ,"LASTMODIFIEDDATE_DEPARTMENT" AS "Last Modified Date"
            ,"NAME_DEPARTMENT" AS "Name"
            ,"PRECOG_DELTA_KEY_DEPARTMENT" AS "Precog Delta Key"
            ,"PRECOG_DELTA_VERSION_DEPARTMENT" AS "Precog Delta Version"
            ,"SUBSIDIARY_DEPARTMENT" AS "Subsidiary"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.DEPARTMENT
)

SELECT *
FROM source
