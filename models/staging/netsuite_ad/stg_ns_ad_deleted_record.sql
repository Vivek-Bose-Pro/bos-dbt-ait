{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "DELETEDDATE" AS "Deleted Date"
        ,"ISCUSTOMLIST" AS "Is Custom List"
        ,"ISCUSTOMRECORD" AS "Is Custom Record"
        ,"ISCUSTOMTRANSACTION" AS "Is Custom Transaction"
        ,"NAME" AS "Name"
        ,"RECORDID" AS "Record ID"
        ,"RECORDTYPEID" AS "Record Type ID"
        ,"SCRIPTID" AS "Script ID"
        ,"TYPE" AS "Type"

        -- New Columns
        ,"CONTEXT" AS "Context"
        ,"DELETEDBY" AS "Deleted By"

        /*
        "DELETEDDATE_DELETEDRECORD" AS "Deleted Date"
        , "DELETEDRECORD_PRECOG_KEY" AS "Deleted Record Precog Key"
        , "ISCUSTOMLIST_DELETEDRECORD" AS "Is Custom List"
        , "ISCUSTOMRECORD_DELETEDRECORD" AS "Is Custom Record"
        , "ISCUSTOMTRANSACTION_DELETEDRECORD" AS "Is Custom Transaction"
        , "NAME_DELETEDRECORD" AS "Name"
        , "PRECOG_DELTA_KEY_DELETEDRECORD" AS "Precog Delta Key"
        , "PRECOG_DELTA_VERSION_DELETEDRECORD" AS "Precog Delta Version"
        , "RECORDID_DELETEDRECORD" AS "Record ID"
        , "RECORDTYPEID_DELETEDRECORD" AS "Record Type ID"
        , "SCRIPTID_DELETEDRECORD" AS "Script ID"
        , "TYPE_DELETEDRECORD" AS "Type"
        */
    FROM BOS_DB.RAW.RIVERY_NS_DELETEDRECORD
)

SELECT *
FROM source
