{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "ALTNAME" AS "Alt Name"
        ,"COMMENTS" AS "Comments"
        ,"CONTACT" AS "Contact"
        ,"CUSTOMER" AS "Customer"
        ,"DATECREATED" AS "Date Created"
        ,"EMAIL" AS "Email"
        ,"EMPLOYEE" AS "Employee"
        ,"ENTITYID" AS "Entity ID"
        ,"ENTITYNUMBER" AS "Entity Number"
        ,"ENTITYTITLE" AS "Entity Title"
        ,"EXTERNALID" AS "External Id"
        ,"FIRSTNAME" AS "First Name"
        ,"ID" AS "ID Entity"
        ,"ISINACTIVE" AS "Is Inactive"
        ,"ISPERSON" AS "Is Person"
        ,"LASTMODIFIEDDATE" AS "Last Modified Date"
        ,"LASTNAME" AS "Last Name"
        ,"MIDDLENAME" AS "Middle Name"
        ,"PARENT" AS "Parent"
        ,"PHONE" AS "Phone"
        ,"SALUTATION" AS "Salutation"
        ,"TITLE" AS "Title"
        ,"TOPLEVELPARENT" AS "Top Level Parent"
        ,"TYPE" AS "Type"
        ,"VENDOR" AS "Vendor"

        -- New Columns
        ,"ALTEMAIL" AS "Alt Email"
        ,"ALTPHONE" AS "Alt Phone"
        ,"FAX" AS "Fax"
        ,"GLOBALSUBSCRIPTIONSTATUS" AS "Global Subscription Status"
        ,"HOMEPHONE" AS "Home Phone"
        ,"ISUNAVAILABLE" AS "Is Unavailable"
        ,"MOBILEPHONE" AS "Mobile Phone"
        ,"PARTNER" AS "Partner"
        ,"PHONETICNAME" AS "Phonetic Name"
        ,"SOURCE" AS "Source"
        ,"UNSUBSCRIBE" AS "Unsubscribe"

        /*
        "ALTNAME_ENTITY" AS "Alt Name"
        ,"COMMENTS_ENTITY" AS "Comments"
        ,"CONTACT_ENTITY" AS "Contact"
        ,"CUSTOMER_ENTITY" AS "Customer"
        ,"DATECREATED_ENTITY" AS "Date Created"
        ,"EMAIL_ENTITY" AS "Email"
        ,"EMPLOYEE_ENTITY" AS "Employee"
        ,"ENTITY_PRECOG_KEY" AS "Entity Precog Key"
        ,"ENTITYID_ENTITY" AS "Entity ID"
        ,"ENTITYNUMBER_ENTITY" AS "Entity Number"
        ,"ENTITYTITLE_ENTITY" AS "Entity Title"
        ,"EXTERNALID_ENTITY" AS "External Id"
        ,"FIRSTNAME_ENTITY" AS "First Name"
        ,"ID_ENTITY" AS "ID Entity"
        ,"ISINACTIVE_ENTITY" AS "Is Inactive"
        ,"ISPERSON_ENTITY" AS "Is Person"
        ,"LASTMODIFIEDDATE_ENTITY" AS "Last Modified Date"
        ,"LASTNAME_ENTITY" AS "Last Name"
        ,"MIDDLENAME_ENTITY" AS "Middle Name"
        ,"PARENT_ENTITY" AS "Parent"
        ,"PHONE_ENTITY" AS "Phone"
        ,"PRECOG_DELTA_KEY_ENTITY" AS "Precog Delta Key"
        ,"PRECOG_DELTA_VERSION_ENTITY" AS "Precog Delta Version"
        ,"SALUTATION_ENTITY" AS "Salutation"
        ,"TITLE_ENTITY" AS "Title"
        ,"TOPLEVELPARENT_ENTITY" AS "Top Level Parent"
        ,"TYPE_ENTITY" AS "Type"
        ,"VENDOR_ENTITY" AS "Vendor"
        */

    FROM BOS_DB.RAW.RIVERY_NS_ENTITY
)

SELECT *
FROM source
