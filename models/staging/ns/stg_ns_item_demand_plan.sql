{{config(schema='STAGING',enabled=true)}}

WITH source AS (
    SELECT
        "InternalId" AS "Item Demand Plan Internal ID"
        --,"CustomForm_InternalId" AS "Custom Form Internal ID"
        --,"CustomForm_Name" AS "Custom Form Name"
        ,"DemandPlanCalendarType" AS "Demand Plan Calendar Type"
        ,"EndDate" AS "End Date"
        ,"ExternalId" AS "Item Demand Plan External ID"
        ,"Item_InternalId" AS "Item Internal ID"
        ,"Item_Name" AS "Item Name"
        ,"Location_InternalId" AS "Location Internal ID"
        ,"Location_Name" AS "Location Name"
        --,"Memo" AS "Memo"
        --,"Month" AS "Month"
        ,"StartDate" AS "Start Date"
        ,"Subsidiary_InternalId" AS "Subsidiary Internal ID"
        ,"Subsidiary_Name" AS "Subsidiary Name"
        ,"Units_InternalId" AS "Units Internal ID"
        ,"Units_Name" AS "Units Name"
        ,"Year" AS "Year"
    FROM BOS_DB.RAW."ns_ItemDemandPlan"
)

SELECT *
FROM source