{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        ID AS "ID"
        ,LOCATION AS "Location"
        ,PLANNING_LOCATION AS "Planning Location"
        ,LOCATION_TYPE AS "Location Type"
        ,INCLUDE_IN_SUPPLY_PLANNING AS "Include In Supply Planning"
        ,SUBSIDIARY_ID AS "Subsidiary ID"
        ,SUBSIDIARY AS "Subsidiary"
        ,STATUS AS "Status"
        ,"Name (SAP)" AS "Name (SAP)"
        ,"City (SAP)" AS "City (SAP)"
        ,"Country (SAP)" AS "Country (SAP)"
        ,"Sales Organization (SAP)" AS "Sales Organization (SAP)"
    FROM BOS_DB.SAP.SAP_LOCATIONS_20240730_CSV
)

SELECT *
FROM source