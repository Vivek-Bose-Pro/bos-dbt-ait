{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
            "CUSTRECORD_AVA_ISPOS_LOCATION" AS "Ava Ispos"
            ,"CUSTRECORD_MFGMOB_WO_DEFAULTLOCATION_LOCATION" AS "Default Location"
            ,"CUSTRECORD_MHI_PLANPREFERLOC_LOCATION" AS "Plan Prefer Locaction"
            ,"EXTERNALID_LOCATION" AS "External ID"
            ,"FULLNAME_LOCATION" AS "Full Name"
            ,"ID_LOCATION" AS "ID Location"
            ,"INCLUDEINCONTROLTOWER_LOCATION" AS "Include In Control Tower"
            ,"INCLUDEINSUPPLYPLANNING_LOCATION" AS "Include In Supply Planning"
            ,"ISINACTIVE_LOCATION" AS "Is Inactive"
            ,"LASTMODIFIEDDATE_LOCATION" AS "Last Modified Date"
            ,"LOCATION_PRECOG_KEY" AS "Location Precog Key"
            ,"LOCATIONTYPE_LOCATION" AS "Location Type"
            ,"MAINADDRESS_LOCATION" AS "Main Address"
            ,"MAKEINVENTORYAVAILABLE_LOCATION" AS "Make Inventory Available"
            ,"MAKEINVENTORYAVAILABLESTORE_LOCATION" AS "Make Inventory Available Store"
            ,"NAME_LOCATION" AS "Name"
            ,"PRECOG_DELTA_KEY_LOCATION" AS "Precog Delta Key"
            ,"PRECOG_DELTA_VERSION_LOCATION" AS "Precog Delta Version"
            ,"RETURNADDRESS_LOCATION" AS "Return Address"
            ,"SOPREDCONFIDENCE_LOCATION" AS "SO Predicted Confidence"
            ,"SOPREDICTEDDAYS_LOCATION" AS "SO Predicted Days"
            ,"SUBSIDIARY_LOCATION" AS "Subsidiary"
            ,"TOPREDCONFIDENCE_LOCATION" AS "To Predicted Confidence"
            ,"TOPREDICTEDDAYS_LOCATION" AS "To Predicted Days"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.LOCATION
)

SELECT *
FROM source
