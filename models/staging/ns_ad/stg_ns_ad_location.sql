{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
            "CUSTRECORD_AVA_ISPOS_LOCATION" AS "Custrecord Ava Ispos Location"
            ,"CUSTRECORD_MFGMOB_WO_DEFAULTLOCATION_LOCATION" AS "Custrecord Mfgmob Wo Defaultlocation Location"
            ,"CUSTRECORD_MHI_PLANPREFERLOC_LOCATION" AS "Custrecord Mhi Planpreferloc Location"
            ,"EXTERNALID_LOCATION" AS "Externalid Location"
            ,"FULLNAME_LOCATION" AS "Fullname Location"
            ,"ID_LOCATION" AS "Id Location"
            ,"INCLUDEINCONTROLTOWER_LOCATION" AS "Includeincontroltower Location"
            ,"INCLUDEINSUPPLYPLANNING_LOCATION" AS "Includeinsupplyplanning Location"
            ,"ISINACTIVE_LOCATION" AS "Isinactive Location"
            ,"LASTMODIFIEDDATE_LOCATION" AS "Lastmodifieddate Location"
            ,"LOCATION_PRECOG_KEY" AS "Location Precog Key"
            ,"LOCATIONTYPE_LOCATION" AS "Locationtype Location"
            ,"MAINADDRESS_LOCATION" AS "Mainaddress Location"
            ,"MAKEINVENTORYAVAILABLE_LOCATION" AS "Makeinventoryavailable Location"
            ,"MAKEINVENTORYAVAILABLESTORE_LOCATION" AS "Makeinventoryavailablestore Location"
            ,"NAME_LOCATION" AS "Name Location"
            ,"PRECOG_DELTA_KEY_LOCATION" AS "Precog Delta Key Location"
            ,"PRECOG_DELTA_VERSION_LOCATION" AS "Precog Delta Version Location"
            ,"RETURNADDRESS_LOCATION" AS "Returnaddress Location"
            ,"SOPREDCONFIDENCE_LOCATION" AS "Sopredconfidence Location"
            ,"SOPREDICTEDDAYS_LOCATION" AS "Sopredicteddays Location"
            ,"SUBSIDIARY_LOCATION" AS "Subsidiary Location"
            ,"TOPREDCONFIDENCE_LOCATION" AS "Topredconfidence Location"
            ,"TOPREDICTEDDAYS_LOCATION" AS "Topredicteddays Location"
    FROM BOS_DB.BOS_NET_SUITE_SUITE_ANALYTICS_CONNECT_9101344.LOCATION
)

SELECT *
FROM source
