{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
            "ALTNAME_ENTITY" AS "Altname Entity"
            ,"COMMENTS_ENTITY" AS "Comments Entity"
            ,"CONTACT_ENTITY" AS "Contact Entity"
            ,"CUSTOMER_ENTITY" AS "Customer Entity"
            ,"DATECREATED_ENTITY" AS "Date Created Entity"
            ,"EMAIL_ENTITY" AS "Email Entity"
            ,"EMPLOYEE_ENTITY" AS "Employee Entity"
            ,"ENTITY_PRECOG_KEY" AS "Entity Precog Key"
            ,"ENTITYID_ENTITY" AS "Entityid Entity"
            ,"ENTITYNUMBER_ENTITY" AS "Entitynumber Entity"
            ,"ENTITYTITLE_ENTITY" AS "Entitytitle Entity"
            ,"EXTERNALID_ENTITY" AS "Externalid Entity"
            ,"FIRSTNAME_ENTITY" AS "Firstname Entity"
            ,"ID_ENTITY" AS "Id Entity"
            ,"ISINACTIVE_ENTITY" AS "Is Inactive Entity"
            ,"ISPERSON_ENTITY" AS "Is Person Entity"
            ,"LASTMODIFIEDDATE_ENTITY" AS "Last Modified Date Entity"
            ,"LASTNAME_ENTITY" AS "Lastname Entity"
            ,"MIDDLENAME_ENTITY" AS "Middlename Entity"
            ,"PARENT_ENTITY" AS "Parent Entity"
            ,"PHONE_ENTITY" AS "Phone Entity"
            ,"PRECOG_DELTA_KEY_ENTITY" AS "Precog Delta Key Entity"
            ,"PRECOG_DELTA_VERSION_ENTITY" AS "Precog Delta Version Entity"
            ,"SALUTATION_ENTITY" AS "Salutation Entity"
            ,"TITLE_ENTITY" AS "Title Entity"
            ,"TOPLEVELPARENT_ENTITY" AS "Toplevelparent Entity"
            ,"TYPE_ENTITY" AS "Type Entity"
            ,"VENDOR_ENTITY" AS "Vendor Entity"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.ENTITY
)

SELECT *
FROM source
