{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "EXTERNALID" AS "External ID"
        ,"FULLNAME" AS "Full Name"
        ,"ID" AS "ID Department"
        ,"INCLUDECHILDREN" AS "Include Children"
        ,"ISINACTIVE" AS "Is Inactive"
        ,"LASTMODIFIEDDATE" AS "Last Modified Date"
        ,"NAME" AS "Name"
        ,"SUBSIDIARY" AS "Subsidiary"

        -- New Columns
        ,"CUSTRECORD_LMRY_DEPARTMENT_CODE" AS "Custrecord Lmry Department Code"
        ,"CUSTRECORD_LMRY_DEPARTMENT_DATE" AS "Custrecord Lmry Department Date"
        ,"CUSTRECORD_NSPBCS_DEPT_PLANNING_CAT" AS "Custrecord NSPBCS Dept Planning Category"
        ,"PARENT" AS "Parent"

        /*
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
        */
    FROM BOS_DB.RAW.RIVERY_NS_DEPARTMENT
)

SELECT *
FROM source
